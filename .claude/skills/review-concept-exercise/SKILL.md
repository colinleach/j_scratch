---
name: review-concept-exercise
description: Review a J track concept exercise (exercises/concept/<slug>/) in four areas - instructions, hints and metadata; the stub; the tests; and the exemplar. Read-only; runs the exercise's tests and configlet lint, and reports findings tagged Must Fix, Suggestion or Nit, each with a suggested edit. Use when asked to review, audit or critique a concept exercise, given an exercise or concept slug, or after add-concept-exercise has written one.
---

# Review Concept Exercise

Review a concept exercise in `exercises/concept/<slug>/` for documentation, stub, tests and exemplar.

**This skill is read-only.**
Do not create, edit or delete repository files.
You may run the read-only checks listed below, with trial solutions in the scratchpad (never in the repository).
Report findings; apply them only if the user then asks.

## Workflow

### 1. Find the exercise and its context

1. Take the exercise slug from the user.
   If they give a concept slug instead, find the exercise in `exercises.concept[]` of `config.json` whose `concepts` lists it.
   If they say something like "review this", use the exercise most recently created or discussed.
   Ask only if none of these gives a slug.
2. Read its entry in `config.json`: `concepts`, `prerequisites` and `status`.
3. Read the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
4. Read the concept's `introduction.md` and its prerequisites' introductions, to establish what the learner knows.
5. Read the Markdown rules, **J**, **The test runner** and **Stubs** in `CLAUDE.md`, the conventions and decisions in `docs/learning-path-development/STATUS.md`, and **The learner** section of the `review-concept-docs` skill: review the docs as that learner.

### 2. Read every file

In `exercises/concept/<slug>/`:

1. `.docs/instructions.md`
2. `.docs/hints.md`
3. `.docs/introduction.md.tpl`, which should contain only `# Introduction` and `%{concept:<concept>}`, and the generated `.docs/introduction.md`
4. `.meta/config.json` and `.meta/design.md`
5. `<slug>.ijs` (the stub) and `test.ijs`
6. `.meta/exemplar.ijs` (the exemplar)

### 3. Run the checks

Record the exact result of each:

- Follow the **Verify** section of the `add-concept-exercise` skill for the exemplar (passes), the stub (loads, and every test is listed as `fail`, none without a name), the accretive check (for one or two values of K), wrong solutions (two or three), and the examples in the instructions.
- From the repository root, run the commands below.
  Without `-u`, `generate` and `fmt` only report; they should find nothing outdated or unformatted.

  ```sh
  bin/configlet lint
  bin/configlet generate
  bin/configlet fmt -e <slug>
  bin/check-prerequisites
  ```

If a check cannot run, say so; never report it as passed.

### 4. Review four areas

#### A. Instructions, hints and metadata

- **Readable for the learner**: no abrupt jumps, dense sentences, jargon without context, or overload.
- **Complete tasks**: a short story, then numbered `## N. Title` tasks.
  Each names the verb, says whether it is a monad or a dyad, what `y` and `x` are, what it returns, with the shape and kind of value of each, and any edge cases or errors, with an example laid out as a J session.
- **Prerequisites only**: nothing in the instructions needs J the learner has not been taught.
- **Hints**: a `## General` section, then one section per task with the same headings as the instructions.
  Hints point towards the right idea or primitive and link to documentation; they never give a line that can be copied into the solution, or name every primitive it needs.
- **Common slips**: check the instructions and hints for the slips listed under **Common slips** in the `review-concept-docs` skill.
  In particular, a mention of another concept in `hints.md`, such as "as in the Numbers concept", needs a `concept-` link, and the exercise's data may use only kinds of value up its prerequisite chain.
- **Markdown and wording**: follow `CLAUDE.md` (ventilated prose, blank lines around headings and lists, heading levels, reference-style links with the right label prefixes, no contractions).
- **`.meta/config.json`**: `authors`, `files` (`solution`, `test` and `exemplar`) and a one-sentence `blurb`, consistent with `config.json`.
- **`.meta/design.md`**: each learning objective is taught (in the introduction, instructions or hints) and practised (in a task and its tests).
  Nothing listed under Out of scope is needed by any task.

#### B. Stub

- It defines every name the tests use and the instructions describe, with matching names, and `monad define` or `dyad define` to match.
- Each verb raises an error only when it is called, with its name in the message and an error number that J knows (see **Stubs** in `CLAUDE.md`); each noun has a wrong placeholder, and a comment.
- It contains no part of the solution, and gives nothing away that the tasks are meant to teach.

#### C. Tests

- Each test is named `test_<name>_test_<NN>`, numbered through the file, and the student's code is used only inside one.
- `Description=:` comes first, is unique, and says what is checked.
  `Task=: N` follows it, with the right N: check it by eye, since the runner does not report it.
- `assert expected -: actual`, with `-:` rather than `=`.
  Every test has an `assert`; without one it cannot fail.
- A test for an expected error has an `_expect` noun and ends with `assert 0`.
- `before_each` and `after_each` are not defined, and no test is skipped with an `_ignore` noun.
- No test of an early task uses a verb of a later task.
- Every task, and every example in the instructions, is covered, as are edge cases (zero, negative numbers, empty strings and lists, lists of one item) and documented errors.
- A correct solution written differently from the exemplar passes.
  A test that depends on the shape of the result, such as an atom rather than a list of one item, is fair only if the instructions say so.

#### D. Exemplar

- Idiomatic J, using only the concept and its prerequisites: whole-array operations rather than loops, and tacit code only where it has been taught.
- `snake_case` names, `=.` inside explicit verbs, 2-space indentation, and no dead code or debugging output.
- Readable by a learner: a long train is better split into named parts.
- Models the style the learner should copy.

### 5. Report

Organize the report as:

1. **Summary**: whether the exercise is ready, and the number of findings at each severity.
2. **Checks**: each command run and its result.
3. **Instructions, hints and metadata**
4. **Stub**
5. **Tests**
6. **Exemplar**

Tag each finding with a severity:

- **Must Fix**: a failing check, a wrong or missing test, a mismatch between instructions, stub and tests, solution code in the stub, or something the learner has not been taught that blocks them.
- **Suggestion**: clearer wording, better hints, more idiomatic code, or stronger edge-case tests.
- **Nit**: minor style or Markdown issues.

Give each finding its file and line number, what is wrong, and a concrete suggested edit.
If an area has no findings, write `No issues found.`
