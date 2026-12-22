#!/usr/bin/env python3
"""Helper for the review-syllabus skill.

Run from the root of the J track repository:

    review_tool.py prepare OUT [--batch-size N]
    review_tool.py run OUT EXERCISE [SOLUTION.ijs]
    review_tool.py verify OUT

prepare  fills OUT, a new or empty directory outside the repository, with:
         - snapshot/   the concepts and concept exercises, without design.md;
         - brief.md    the reviewers' brief, with each concept's prerequisite chain;
         - batches.md  the concepts split into batches, in prerequisite order;
         - reports/    an empty directory for the reviewers' reports.
run      runs an exercise's tests in the test runner's Docker image, in a
         temporary directory, against SOLUTION (the student's .ijs file), or
         against the stub if none is given.
verify   runs every exemplar, which must pass, and every stub, which must
         load and then fail every test, each under its own name.
         It also reports tests without a Description or Task line, or with a
         name that the test runner cannot handle.

run and verify read only OUT/snapshot, so they work from any directory.
"""

import argparse
import json
import re
import shutil
import subprocess
import sys
import tempfile
import uuid
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
IMAGE = "exercism/j-test-runner"
TIMEOUT = 60
JOBS = 6


def load_syllabus(config):
    """Return (order, exercises, ancestors); order lists prerequisites first."""
    exercises = {}
    for ex in config["exercises"].get("concept", []):
        if ex.get("status") == "deprecated":
            continue
        for concept in ex["concepts"]:
            exercises[concept] = ex
    listed = [c["slug"] for c in config["concepts"]]
    prereqs = {
        c: exercises[c]["prerequisites"] if c in exercises else [] for c in listed
    }

    ancestors = {}

    def find(c, path=()):
        if c in path:
            sys.exit(
                "error: the prerequisites have a cycle: " + " -> ".join(path + (c,))
            )
        if c not in prereqs:
            sys.exit(f"error: `{path[-1]}` has an unknown prerequisite `{c}`")
        if c not in ancestors:
            ancestors[c] = set(prereqs[c]).union(
                *(find(p, path + (c,)) for p in prereqs[c])
            )
        return ancestors[c]

    for c in listed:
        find(c)

    # config.json's order, except that a concept never comes before a
    # prerequisite; concepts with no exercise go last.
    order, waiting = [], [c for c in listed if c in exercises]
    while waiting:
        c = next(c for c in waiting if ancestors[c] <= set(order))
        order.append(c)
        waiting.remove(c)
    order += [c for c in listed if c not in exercises]
    return order, exercises, ancestors


def split(items, size):
    """Split items into runs of at most size, as even as possible."""
    count = -(-len(items) // size)
    base, extra = divmod(len(items), count)
    result, start = [], 0
    for i in range(count):
        end = start + base + (i < extra)
        result.append(items[start:end])
        start = end
    return result


def prepare(out, size):
    if not Path("config.json").exists() or not Path("exercises/concept").is_dir():
        sys.exit("error: run this from the root of the track repository")
    repo = Path.cwd().resolve()
    out = out.resolve()
    if out == repo or repo in out.parents:
        sys.exit("error: OUT must be outside the repository")
    if out.exists() and any(out.iterdir()):
        sys.exit(f"error: {out} is not empty")

    order, exercises, ancestors = load_syllabus(
        json.loads(Path("config.json").read_text())
    )
    snapshot = out / "snapshot"
    ignore = shutil.ignore_patterns("design.md", "results.json")
    shutil.copytree("concepts", snapshot / "concepts", ignore=ignore)
    shutil.copytree(
        "exercises/concept", snapshot / "exercises/concept", ignore=ignore
    )
    shutil.copy("config.json", snapshot)
    (out / "reports").mkdir()

    table = [
        "| Concept | Exercise | Concepts the learner knows |",
        "| --- | --- | --- |",
    ]
    for c in order:
        if c in exercises:
            known = ", ".join(a for a in order if a in ancestors[c]) or "(none)"
            table.append(f"| {c} | {exercises[c]['slug']} | {known} |")
        else:
            table.append(f"| {c} | (docs only) | (no prerequisites in config.json) |")

    brief = (HERE / "brief.md").read_text()
    for key, value in {
        "{{OUT}}": str(out),
        "{{TOOL}}": str(Path(__file__).resolve()),
        "{{REPO}}": str(repo),
        "{{CHAINS}}": "\n".join(table),
    }.items():
        brief = brief.replace(key, value)
    (out / "brief.md").write_text(brief)

    lines = ["# Batches", ""]
    batches = split(order, size)
    for i, batch in enumerate(batches, 1):
        lines += [f"## batch-{i}", ""]
        first = set.intersection(
            *([ancestors[c] for c in batch if c in exercises] or [set()])
        )
        before = [a for a in order if a in first and a not in batch]
        lines.append(
            "Known to the learner in every concept of this batch: "
            + (", ".join(before) or "nothing")
            + "."
        )
        lines.append("")
        for c in batch:
            lines.append(
                f"- {c} ({exercises[c]['slug'] if c in exercises else 'docs only'})"
            )
            unrelated = [
                d
                for d in batch
                if d != c
                and d in exercises
                and c in exercises
                and d not in ancestors[c]
                and c not in ancestors[d]
            ]
            if unrelated:
                lines.append(f"  - on another branch from: {', '.join(unrelated)}")
        lines.append("")
        (out / f"batch-{i}").mkdir()
    (out / "structure").mkdir()
    (out / "batches.md").write_text("\n".join(lines))

    taught = sum(c in exercises for c in order)
    print(
        f"{taught} concepts with an exercise, {len(order) - taught} docs only, "
        f"{len(batches)} batches"
    )
    print(f"Wrote {out}/: snapshot/, brief.md, batches.md, reports/")


def file_of(source, key):
    """The first file of a kind named in the exercise's .meta/config.json."""
    files = json.loads((source / ".meta/config.json").read_text())["files"]
    return files[key][0]


def run_tests(out, slug, solution_text=None):
    """Return the test runner's results.json, as a dict.

    solution_text is the student's .ijs file; None runs the stub.
    """
    source = out.resolve() / "snapshot/exercises/concept" / slug
    if not source.is_dir():
        sys.exit(f"error: no concept exercise `{slug}` in the snapshot")
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / slug
        shutil.copytree(source, work, ignore=shutil.ignore_patterns(".meta", ".docs"))
        if solution_text is not None:
            (work / file_of(source, "solution")).write_text(solution_text)
        name = f"j-review-{uuid.uuid4()}"
        command = ["docker", "run", "--rm", "--name", name, "--network", "none",
                   "--mount", f"type=bind,src={work},dst=/solution",
                   IMAGE, slug, "/solution", "/solution"]
        try:
            process = subprocess.run(command, capture_output=True, text=True,
                                     errors="replace", timeout=TIMEOUT)
        except subprocess.TimeoutExpired:
            # Killing the docker client would leave the container running.
            subprocess.run(["docker", "kill", name], capture_output=True)
            return {"status": "timeout", "message": f"timed out after {TIMEOUT} seconds"}
        results = work / "results.json"
        if not results.exists():
            sys.exit(f"error: the test runner wrote no results:\n{process.stderr}")
        return json.loads(results.read_text())


def show(results):
    """The results as text, much as the website shows them."""
    lines = []
    tests = results.get("tests", [])
    for test in tests:
        lines.append(f"{test['status']}  {test.get('name', '(no name)')}")
        lines += ["      " + line for line in test.get("message", "").splitlines()]
    if not tests:
        lines.append(results.get("message", ""))
    passed = sum(test["status"] == "pass" for test in tests)
    lines += ["", f"status: {results['status']}, {passed} of {len(tests)} tests passed"]
    return "\n".join(lines)


TEST = re.compile(r"^test_\w+ *=:.*?^\)", re.M | re.S)


def bad_tests(source):
    """The tests in test.ijs that the runner cannot handle, or that lack a Task."""
    bad = []
    tests = TEST.findall((source / file_of(source, "test")).read_text())
    for test in tests:
        name = re.match(r"\w+", test).group()
        if not re.fullmatch(r"test_\w+_test_\d+", name):
            bad.append(f"{name}: the name does not end in _test_NN")
        if not re.search(r"^ *Description=:", test, re.M):
            bad.append(f"{name}: no Description")
        if not re.search(r"^ *Task=: *\d+ *$", test, re.M):
            bad.append(f"{name}: no Task")
        if "assert " not in test:
            bad.append(f"{name}: no assert")
    return bad if tests else ["no tests found"]


def check(out, source):
    """The problems of one exercise."""
    slug = source.name
    problems = bad_tests(source)
    exemplar = (source / file_of(source, "exemplar")).read_text()
    status = run_tests(out, slug, exemplar)["status"]
    if status != "pass":
        problems.append(f"exemplar: {status}")
    results = run_tests(out, slug)
    if results["status"] != "fail":
        problems.append(f"stub: {results['status']}")
    for test in results.get("tests", []):
        if test["status"] != "fail":
            problems.append(f"stub: {test['status']} for {test.get('name', 'a test with no name')}")
    return problems


def verify(out):
    root = out.resolve() / "snapshot/exercises/concept"
    sources = sorted(p for p in root.iterdir() if p.is_dir())
    bad = 0
    with ThreadPoolExecutor(JOBS) as pool:
        for source, problems in zip(sources, pool.map(lambda s: check(out, s), sources)):
            print(f"{source.name}: {'; '.join(problems) or 'ok'}")
            bad += bool(problems)
    print(f"\n{bad} exercises with problems")
    return 1 if bad else 0


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("prepare")
    p.add_argument("out", type=Path)
    p.add_argument("--batch-size", type=int, default=5)
    p = commands.add_parser("run")
    p.add_argument("out", type=Path)
    p.add_argument("exercise")
    p.add_argument("solution", type=Path, nargs="?")
    p = commands.add_parser("verify")
    p.add_argument("out", type=Path)
    args = parser.parse_args()
    if args.command == "prepare":
        if args.batch_size < 1:
            parser.error("--batch-size must be at least 1")
        prepare(args.out, args.batch_size)
        return 0
    if args.command == "run":
        solution = args.solution.read_text() if args.solution else None
        results = run_tests(args.out, args.exercise, solution)
        print(show(results))
        return 0 if results["status"] == "pass" else 1
    return verify(args.out)


if __name__ == "__main__":
    sys.exit(main())
