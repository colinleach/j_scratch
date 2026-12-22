# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-22.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `bin/`, adapted from the OCaml fork.
- `LEARNING_PATH_ROADMAP.md` plans 43 concepts: 41 with an exercise, and 2 that are docs only.
  `flowchart.md` is generated from it.
- All 43 concepts and all 41 concept exercises are written, as of 2026-12-22, and every exercise is still `wip`.
  `syllabus-review.md` is the report of the `review-syllabus` skill, with what was done about each finding.
  What is left before a launch is under **Deferred work**.
- All 51 practice exercises pass in the test runner's image, with `bin/test-all-exercises`, as of 2026-12-22.

## Decisions

- **Explicit first** (2026-12-22): explicit definitions come first, and forks and hooks have their own later concepts.
- **`monad define` and `dyad define`** (2026-12-22): stubs use these, which show the valence and match the practice exercises.
  `basics` also teaches `{{ }}`, as the short form.
- **Arrays early** (2026-12-22): lists come right after `basics`, then `booleans` and `numbers`; `conditionals` comes much later.
- **Syllabus** (2026-12-22): the user agreed to the concepts, their order and the stories in the roadmap.
- **Review findings** (2026-12-22): the user asked for all the findings of the syllabus review to be applied.
  So `basics` now teaches `=.`, `numbers` teaches `-` with one argument, `lists` teaches a list of indexes, and `tables` teaches `,` (ravel).
  New prerequisites: `ranges` for `loops`, `insert-and-scan` instead of `ranges` for `recursion`, and `comparison` instead of `numbers` for `complex-numbers`.
- **Plain `assert`** (2026-12-22): failed tests do not show the actual value, so that the test code stays easy to read.

## Conventions for concept exercises

- **Files**: the same layout as practice exercises (`<slug>.ijs` and `test.ijs`), with `.meta/exemplar.ijs`.
- **Stubs**: every name that the tests use is defined.
  A verb raises an error with `13!:8 (21)` when it is called, not when it is loaded; a noun gets a wrong placeholder value and a comment.
- **Tests**: hand-written, in task order, each with a `Description=:` and a `Task=:` line, and numbered through the file.
- **No skipped tests**: practice exercises skip every test but the first, with an `_ignore` noun.
  Concept exercises leave those out, so that a student who works locally sees every task.
- **Examples in docs** are laid out as a J session, with input after three spaces.

## Open questions

None outside the roadmap.

## The test runner

Checked on 2026-12-22 against the `exercism/j-test-runner` image (J 9.7.1), with trial exercises in the scratchpad.
The rules that follow from this are under **The test runner** and **Stubs** in `CLAUDE.md`.

- `results.json` is version 3, with per-test results, but no `task_id`.
  `bin/run.ijs` in the runner has a TODO for it, and the code for a `Task=:` line is commented out.
- An undefined verb fails only the tests that use it, with a `value error`, so a missing name does not hide the other results.
- Infinite recursion fails only its own test, with a `stack error`.
- A solution that does not load gives `error`, with J's message and no tests.
- An error number outside J's list (as in the practice stubs) gives a result with the status `error`, no name, and an `index error` from `unittest`.
- A test without a `Description=:`, or with a name that does not end in `_test_NN`, makes the runner itself fail: `error`, with no tests.
- A test with an `_expect` noun passes if it raises no error at all.
- A test that expects an `assertion failure` cannot fail, since the `assert 0` at its end raises the same error: use another kind.
- The runner loads the tests in a locale of its own, without `base` in its path.
  After a solution with `cocurrent 'base'`, the tests need `coinsert 'base'` to find names there, as in `jedliks-toys`.
- An invalid regular expression raises an error number that `unittest` does not know, so the whole run is an `error`, with no tests and no mention of the pattern.
  The introduction of `regular-expressions` and the hints of `regular-chatbot` warn about this.
- A solution that never stops gives no results at all, so exercises with `^:_`, `while.` or recursion mention this in their hints.

## Deferred work

- `task_id` needs a change to `exercism/j-test-runner`, before the syllabus is published.
- Before a launch, change the 41 exercises from `wip`, and set `status.concept_exercises` to `true` in `config.json`.
- `README.md` says that the track is not launched, but `config.json` has `active: true`.
- The practice stubs show no per-test results while unfinished, and no practice exercise has `practices` or `prerequisites`.
- *Tide Watch* (`tide-watch`, concept `infixes`) is a new story, so it needs an icon: see the `request-exercise-icon` skill.
- The links to the J wiki were not checked, because `code.jsoftware.com` answers scripts with a 403.
  Click these pages under <https://code.jsoftware.com/wiki/>: `NuVoc`, and in `Vocabulary/`, `Assignment`, `Glossary`, `PartsOfSpeech`, `Valence`, `curlyrtdot`, `curlyrtco`, `fcap` and `zcapco`.
