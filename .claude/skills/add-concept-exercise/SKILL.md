---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism J track, given a concept slug. Creates exercises/concept/<slug>/ with the stub, unittest tests, exemplar and all docs, adds the entry to config.json, then verifies it. Use when asked to add, write, scaffold or port a concept exercise for a concept, or after add-concept has drafted a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

Once `exercises/concept/lasagna/` (concept `basics`) exists, it is the model for every concept exercise: read it before starting, and copy its structure.
Until then, see `../ocaml_scratch/exercises/concept/lasagna/` for the docs and metadata, and **Exercise layout** in `CLAUDE.md` for the J files.

## Inputs

Collect these, and ask the user for any that are missing:

- **Concept slug**: a concept in `concepts/` and in `concepts[]` of `config.json`.
- **Exercise slug**: kebab-case, named after the story, not the concept (`lasagna` or `bird-count`, not `basics`).
- **Exercise name**: the display name, such as `Lasagna`.
- **Story**: the short narrative that frames the tasks.
- **Author**: the GitHub username for `.meta/config.json`, `colinleach` unless the user says otherwise.

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it does not, run the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before continuing.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Find a source exercise to adapt with the `find-concept-exercises` skill.
  Prefer an existing story (Julia and R first) over inventing one: it comes with an icon and is familiar from other tracks.
  Exercism's list of stories is at <https://exercism.org/docs/building/tracks/stories>.
- Read **J**, **The test runner** and **Stubs** in `CLAUDE.md`, and the conventions and decisions in `docs/learning-path-development/STATUS.md`.
- Treat the concept's files in `concepts/<concept>/` as fixed unless the user asks for changes.
  If the exercise needs something the concept's introduction does not teach, stop and say so.
- Decide which items of the concept's **Teaches** list the tasks will practise, and which are out of scope.
  An exercise need not practise everything in `about.md`.
  If in doubt about an item, ask the user.
- Plan the tasks so that each adds new verbs, rather than changing a verb from an earlier task, as some C# exercises do by adding validation or a default value in a later task.
  A later task's requirement would then make an earlier task's tests fail: merge such a task into the earlier one, and note it in `design.md`.
- A J verb takes at most two arguments.
  Where the source exercise has a function with three or more, redesign the task: fix one value as a noun, split the task, or pass a list.
  Pass boxes only if boxes are up the prerequisite chain.
- For a dyad, choose which argument is `x` with care: the one that acts as a setting or control goes on the left, as in `3 | 7` or `2 {. list`, so that `setting&verb` reads well.
- Where the source loops over a list, think again: the J task is usually one whole-array expression, which may make a separate task pointless.

## Files to create

In `exercises/concept/<slug>/`:

- `<slug>.ijs`: the stub, which defines every name the tests use, as described under **Stubs** in `CLAUDE.md`:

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

  A verb's body is only the error, raised when the verb is called and never when the file is loaded.
  A noun gets a wrong placeholder, and a comment.
  Where the student should write a tacit verb, or an adverb or conjunction, the stub still has to load, and a comment says what is expected.
- `.meta/exemplar.ijs`: the reference solution, idiomatic, using only the concept and its prerequisites.
- `test.ijs`, written by hand, in task order:

  ```j
  load '<slug>.ijs'

  test_expected_minutes_in_oven_test_01=: monad define
    Description=: 'expected minutes in the oven'
    Task=: 1

    assert 40 -: expected_minutes_in_oven
  )

  test_preparation_time_test_02=: monad define
    Description=: 'one layer takes two minutes'
    Task=: 2

    expected=. 2
    assert expected -: preparation_time 1
  )
  ```

  - Each verb is named `test_<name>_test_<NN>`, numbered from `01` through the whole file.
    `<name>` is the noun or verb under test.
  - `Description=:` is the first line, says what is checked, and is unique. `Task=: N` follows it.
  - The student's code is used only inside the test verbs, never at the top level of `test.ijs`.
  - `assert expected -: actual`, with `-:`, which compares the shape as well as the values; never `=`, which gives a list for a list.
  - `-:` allows for tiny rounding errors in floating-point numbers. If the instructions ask for a rounded result, the tests need no other tolerance.
  - For an expected error, an `_expect` noun and a final `assert 0`: see **The test runner** in `CLAUDE.md`.
  - Leave out the `_ignore` nouns of the practice exercises, so that every test runs.
  - Aim for 3 or more tests per task, including the edge cases from the instructions.
  - No test of an early task may use a later task's verb.
- `.docs/introduction.md.tpl`: exactly these lines:

  ```markdown
  # Introduction

  %{concept:<concept>}
  ```

  If the concept's `introduction.md` is still a stub, write it first.
  Then generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit the generated file by hand.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the verb, says whether it is a monad or a dyad, what `y` (and `x`) are, and what it returns.
  Say whether each argument and result is an atom, a list or a table, and what kind of value it holds: J does not declare types, and the tests check the shape.
  Show an example, laid out as a J session.
- `.docs/hints.md`: a `## General` section, then a section per task with the same headings as the instructions.
  Hints point towards the right idea or primitive and link to documentation.
  Where a hint mentions another concept, link it with a `concept-` label (see **Links between concepts** in `CLAUDE.md`).
  They never give a line, or part of a line, that can be copied into the solution.
  J solutions are so short that naming every primitive in order gives the solution away: name at most one, and describe the rest.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
  Each learning objective must be taught and, where practical, practised in a task and its tests.
- `.meta/config.json`: `authors`, `contributors`, `files`, `blurb`, and `forked_from` if adapted from another track.
  `files` has `solution` (`<slug>.ijs`), `test` (`test.ijs`) and `exemplar` (`.meta/exemplar.ijs`).

Then add an entry to `exercises.concept[]` in `config.json` (add the `concept` list if there is not one yet), in syllabus order:

```json
{
  "slug": "<slug>",
  "name": "<Title Case Name>",
  "uuid": "<from bin/configlet uuid>",
  "concepts": ["<concept>"],
  "prerequisites": ["<concept>", ...],
  "status": "wip"
}
```

## Verify

Run each of these from the repository root, and fix anything that fails.
Report which checks ran and their results; if one could not run, say so, and never report it as passed.
Put trial solutions in the scratchpad, never in the exercise directory.

1. For each learning objective in `.meta/design.md`, name the files that teach it and the task that practises it.
   Check that no task needs anything listed under Out of scope.
2. The exemplar passes: `bin/test-exercise exercises/concept/<slug>`.
   Every test is listed, in file order, with its description.
3. The stub loads, and fails test by test: `bin/test-exercise exercises/concept/<slug> --stub`.
   The status must be `fail`, every test must be listed as `fail`, and none as `error  (no name)`.
4. The exercise is accretive: for each task K, a file with the exemplar's code for tasks 1..K and the stub's for the rest passes every test of tasks 1..K, and fails the rest.
   Run `bin/test-exercise exercises/concept/<slug> <file>` for each; they can run in parallel.
5. Wrong solutions fail: try a few plausible mistakes (forgetting that J evaluates from right to left, the arguments of a dyad the wrong way round, a one-item list for an atom, a missing edge case), and check that a test of the right task fails for each.
   Also run one correct solution written differently from the exemplar, explicit if the exemplar is tacit or the reverse, which should pass.
6. Each example in the instructions gives the result shown: run the exemplar followed by the examples through `bin/run-j`.
7. `bin/configlet fmt -e <slug> -u -y`, then `bin/configlet lint` passes, `bin/configlet generate` reports nothing outdated, and `bin/check-prerequisites` has no errors.
   Add a pattern for the new concept to `FEATURES` in `bin/check-prerequisites`, if one can be written.
8. Each test has a `Task=:` line with the right number: the runner does not report it, so nothing else will show a mistake.
9. `git status` shows changes only in `exercises/concept/<slug>/`, `config.json`, `bin/check-prerequisites` and the roadmap.

## Finish

Update the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: mark it ✅, and correct its **Teaches** list or **Concept Exercise** line if the exercise turned out different from the plan.

Summarize the exercise for the user: the tasks, the prerequisites, the source it was adapted from, anything that did not fit J, and the checks that ran.
Leave the changes uncommitted for the user to review, and offer a review with the `review-concept-exercise` skill.

Mention these follow-ups, but do them only if asked:

- If the story is new rather than forked from another track, the exercise needs an icon: the `request-exercise-icon` skill opens an issue in the `exercism/website-icons` repository.
- When the exercise is ready for students, change its `status` from `wip` to `beta`.
  When the first concept exercise reaches `beta`, also set `status.concept_exercises` to `true` at the top of `config.json`.
