# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism J track, used for experimentation, mainly to develop a concept syllabus: the track has practice exercises only, and upstream has no concepts or concept exercises.
Work goes directly on `master`; there is no PR workflow here, and no `.github/` (so no CI runs on push).
At the end of a `concept-cycle`, commit and push without asking (the user's decision, 2026-12-22).
Leave any other changes uncommitted unless asked, and push them only when asked.

Related directories:

| Path | What it is |
| ---- | ---------- |
| `../ocaml_scratch/` | the same kind of fork for OCaml, with a finished syllabus; the skills here are adapted from it |
| `../d_scratch/`, `../free-pascal_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../fortran_scratch/` | the same kind of fork for other languages, with syllabi finished or under way |
| `../../exclones/` | read-only clones of every Exercism track, with indexes of their concept exercises; `j/` is upstream |

The test runner is `exercism/j-test-runner` on GitHub; there is no local clone, but the scripts below use the Docker image of the same name.
Edit only this repository unless asked to work on another.

## Commands

J 9.7 is installed in `~/j9.7`, so start it as `~/j9.7/bin/jconsole`: **the `jconsole` on the `PATH` is Java's**.
It is the same version as the test runner's (9.7.1), but it has every addon, and the runner has only a few (see **J** below).
Use it for quick trials.
The scripts below use the J in the runner's Docker image, so code that needs a missing addon fails there as it would on the website: use them for every check that counts.

```sh
# Run J sentences from standard input or a file, as if typed at the console
bin/run-j [FILE]

# Run an exercise's tests in the real test runner, on its example (practice) or exemplar (concept),
# on another solution, or on the stub; works in a temporary directory
bin/test-exercise exercises/concept/<slug> [SOLUTION.ijs | --stub]

# The same, on the reference solution of every exercise (N at once; the default is 4)
bin/test-all-exercises [-j N]

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet sync
bin/configlet uuid
bin/configlet fmt -e <slug>
bin/configlet generate

# After changing prerequisites: check config.json against the roadmap, the concept- link rules,
# and (heuristically) that each exemplar uses only concepts up its chain
bin/check-prerequisites [--strict] [--quiet]

# Regenerate the Mermaid concept tree from the syllabus roadmap (the `flowchart` skill)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]
```

`docker pull exercism/j-test-runner` updates the image; `bin/verify-exercises-in-docker` does this itself, then tests the exercises one after another.

The upstream scripts need J's `jconsole` rather than Java's, so put it first on the `PATH` for the command:

```sh
# Test the example solution of one practice exercise, or of all, with the local J
PATH=~/j9.7/bin:$PATH bin/verify-exercise.sh <slug>
PATH=~/j9.7/bin:$PATH bin/verify-exercises.sh

# Regenerate a practice exercise's test.ijs from its template
~/j9.7/bin/jconsole bin/test_generator.ijs <slug>
```

The test generator, `tools/generator/`, uses the `.meta/template.ijs.tmpl` of the practice exercise.
The `problem-specifications` submodule is not checked out, so it reads the canonical data from GitHub: look at `git diff` afterwards, since that data may have changed.

## J

The test runner has J 9.7 and no network.
A solution or test may use the standard library (`require 'strings'`, `require 'regex'` and so on) and the addons `convert/json` and `general/unittest`.
No other library addon is installed in the image: no `stats`, `math` or `tables`, for example.

Write idiomatic J: 2-space indentation, `snake_case` names, and whole-array operations rather than loops.

- Assign with `=:` (global) at the top level of a script, and `=.` (local) inside a verb.
  A `=.` at the top level of a script is gone once the script has loaded, so the tests cannot see it.
- Write an explicit verb as `{{ ... }}`, or over several lines with `monad define` or `dyad define`, ended by a line with only `)`.
- Use no more tacit code than the concept and its prerequisites have taught.
- Define constants in `UPPER_CASE` or `snake_case` as the exercise's story suggests, and be consistent.

### Traps

All of these were checked on J 9.7. They matter in docs, exemplars and tests alike.

- Evaluation goes from right to left, with no precedence among verbs: `2 * 3 + 4` is `14`, and `10 - 3 - 2` is `9`.
- Negative numbers are written `_3`; `- 3` applies the verb `-`. `_` is infinity.
- `%` is division (`7 % 2` is `3.5`, `1 % 0` is `_`, `0 % 0` is `0`), and `|` is the remainder, with the divisor on the left: `3 | 7` is `1`.
  The result takes the sign of the divisor: `2 | _7` is `1`, and `_3 | 7` is `_2`.
- `=` compares item by item, and gives a list for a list; `-:` compares whole values, including their shape.
  So `5 -: , 5` is `0`: an atom does not match a list of one item.
- `'a'` is an atom, but `'ab'` is a list. Strings are bytes: `# 'é'` is `2`.
- `*.` and `+.` do not short-circuit.
- `if.` looks only at the first atom of its test, and an empty test counts as true: `if. 0 1 do.` is false, and `if. '' do.` is true.
- Integer overflow gives a floating-point number, not an error.
- Numbers are shown with 6 significant digits, so `2 ^ 0.5` shows `1.41421`.
- A verb takes at most two arguments, `x` and `y`; more have to be packed into a list or boxes.
- An undefined name is taken to be a verb, and `x` and `y` mean nothing outside a definition, so `area=: 2 * y`, without `{{ }}`, is accepted and fails only when it is used.

## Exercise layout

Each exercise is a directory. File names use the slug as it is, with hyphens:

- `<slug>.ijs`: the student's solution (`files.solution`).
- `test.ijs`: the tests (`files.test`), which use the `general/unittest` addon. It starts with `load '<slug>.ijs'`.
- `.meta/example.ijs` (practice) or `.meta/exemplar.ijs` (concept): the reference solution.
- `.meta/config.json` (files and authors), `.meta/tests.toml` and `.meta/template.ijs.tmpl` (practice only), `.meta/design.md` (concept only) and `.docs/`.

There is no build file and no interface file: the stub is the only place that shows the student which names to define.

### The test runner

It writes `results.json` **version 3**, with a result for each test case.
A test in a concept exercise looks like this:

```j
test_preparation_time_test_02=: monad define
  Description=: 'one layer takes two minutes'
  Task=: 2

  expected=. 2
  assert expected -: preparation_time 1
)
```

- The verb's name must be `test_<name>_test_<NN>`, such as `test_preparation_time_test_02`.
  One test named differently makes the whole run an `error`, with no results.
- `Description=:` gives the name shown on the website, and must be the first line of every test: without it, too, the whole run is an `error`.
- `Task=: N` is **not reported yet**: the runner has no `task_id` support, only a TODO for it.
  It already removes the `Task=:` line from the `test_code` it shows, so write the line in every test, ready for when it is supported.
- Results keep the order of the tests in the file.
  The runner finds the order by searching for `test_..._test_NN`, so do not write such a name in a comment.
- A test passes if it raises no error, so only `assert` makes it check anything.
- A failed test reports J's error message, and `test_code` shows the test. The message for a failed `assert` does not show the actual value.
- **An error while loading the solution discards every result**, as does an `exit` or a missing `)`.
- What the solution prints with `echo` is not shown.
- The runner defines `before_each` and `after_each` itself, so a test file must not. `before_all` is fine.

For an expected error, put a noun with J's name for the error before the test, and end the test with `assert 0`:

```j
steps_test_05_expect=: 'domain error'
test_steps_test_05=: monad define
  Description=: 'zero is an error'
  Task=: 1

  steps 0
  assert 0
)
```

Without the `assert 0`, the test passes even if no error is raised.
A solution raises such an error with `'message' 13!:8 (3)`, where `3` is the number of `domain error`; only the number is compared, not the message.

### Stubs

The practice stubs raise an error when they are loaded, such as `leap_year=: 'You need to implement this verb.'13!:8 (55)`, so an unfinished stub shows no per-test results.
They are no model for concept exercises, where each verb of the stub raises an error only when it is called:

```j
NB. Task 1: replace 0 with the expected number of minutes.
expected_minutes_in_oven=: 0

preparation_time=: monad define
  'preparation_time is not implemented' 13!:8 (21)
)

total_time=: dyad define
  'total_time is not implemented' 13!:8 (21)
)
```

The error number has to be one that J knows, such as `21` (`value error`).
With `55`, as in the practice stubs, the `unittest` addon itself fails, and the test's result has no name.

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown in the track. Exercism's guide is at <https://exercism.org/docs/building/markdown>.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- No trailing spaces.
- Put a blank line before and after every heading and every list.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time.
- Mark code blocks as `j`, and lay them out as a J session: input after three spaces, and results at the left margin, exactly as `bin/run-j` prints them.
  Comments start with `NB.`; do not show results in comments.

  ```j
     mean=: +/ % #
     mean 1 2 3 4
  2.5
  ```

  Code that belongs in a script, such as a definition over several lines, goes in a block of its own, without the three spaces.
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `nuvoc-` for NuVoc, the reference for each primitive, <https://code.jsoftware.com/wiki/NuVoc>;
  - `ref-jwiki-` for other pages of the J wiki, <https://code.jsoftware.com/wiki/>;
  - `ref-dict-` for the *J Dictionary*, <https://www.jsoftware.com/help/dictionary/contents.htm>;
  - `ref-learning-` for *Learning J*, <https://www.jsoftware.com/help/learning/contents.htm>;
  - `ref-jforc-` for *J for C Programmers*, <https://www.jsoftware.com/help/jforc/contents.htm>;
  - `ref-primer-` for the *J Primer*, <https://www.jsoftware.com/help/primer/contents.htm>;
  - `ref-phrases-` for *J Phrases*, <https://www.jsoftware.com/help/phrases/contents.htm>;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.

The books and the Dictionary are older than J 9.7: they do not cover `{{ }}`, for example. Check what they say against `bin/run-j`.

### Words for J

Use J's own terms, and explain each one where it is first taught: *noun*, *verb*, *adverb*, *conjunction*, *monad* and *dyad*, *atom*, *list*, *table*, *item*, *rank*, *shape*, *box*, *fork* and *hook*.
Say "verb" rather than "function" once `basics` has introduced it.
A monad here is a verb with one argument, and has nothing to do with Haskell's monads: `basics` should say so.
Name a primitive in words as well as in symbols, as in "`#` (tally)", since the symbols are hard to search for.

### Wording

Everything students read (concept docs, and exercise instructions and hints) avoids contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
They confuse students with weaker English.
Possessives, such as "the list's length", are fine.

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
A box, from the [Boxes concept][concept-boxes], holds any value as a single atom.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
```

These links stay broken until the track is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
- In `about.md`, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, but only those up the exercise's prerequisite chain.

## Concepts and concept exercises

The plan for the syllabus is `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, written with the `syllabus-design` skill, where a ✅ marks the concepts already written; keep it in step with `concepts/` and `config.json`.
`docs/learning-path-development/STATUS.md` records decisions made outside the roadmap, open questions, what is known about the test runner, and deferred work; keep it up to date.
The syllabus is strictly one concept per concept exercise.
`lasagna` (concept `basics`) is the first, and the model for the rest.

- `concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`.
- `exercises/concept/<slug>/` has the files above, plus `.docs/` (`introduction.md`, `instructions.md` and `hints.md`) and `.meta/design.md`.
- The exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`.
  Never edit it by hand; rerun the command after changing the concept's introduction.

## Finishing a task

Before finishing, look at `git status` and `git diff` (untracked files do not show in `git diff`), and run the checks that fit the change.
Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.
