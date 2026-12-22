# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-22.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `bin/`, adapted from the OCaml fork.
- There is no roadmap yet, and no concept or concept exercise.
  The next step is the `syllabus-design` skill.
- All 51 practice exercises pass in the test runner's image, with `bin/test-all-exercises`, as of 2026-12-22.

## Decisions

None by the user yet.
The conventions below were proposed when the fork was set up, and stand until the user changes them.

## Conventions for concept exercises

- **Files**: the same layout as practice exercises (`<slug>.ijs` and `test.ijs`), with `.meta/exemplar.ijs`.
- **Stubs**: every name that the tests use is defined.
  A verb raises an error with `13!:8 (21)` when it is called, not when it is loaded; a noun gets a wrong placeholder value and a comment.
- **Tests**: hand-written, in task order, each with a `Description=:` and a `Task=:` line, and numbered through the file.
- **No skipped tests**: practice exercises skip every test but the first, with an `_ignore` noun.
  Concept exercises leave those out, so that a student who works locally sees every task.
- **Examples in docs** are laid out as a J session, with input after three spaces.

## Open questions

- **Explicit or tacit first?**
  Provisionally, explicit definitions come first and trains have their own later concepts.
- **Which form of explicit definition do students meet first?**
  `{{ }}` is newer and shorter; `monad define` is what the practice exercises use, and says which valence it is.
  Provisionally, stubs use `monad define` and `dyad define`.
- **How early do arrays come?**
  In other tracks they follow `conditionals`, but almost every J verb works on whole arrays, and `if.` is rare in idiomatic J.
- **Should a failed test show the actual value?**
  A plain `assert` does not.
  `('expected 2, but got ' , ": actual) assert 2 -: actual` does, but makes the test code that students see harder to read.
  Provisionally, tests use a plain `assert`, as in the practice exercises.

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

## Deferred work

- `task_id` needs a change to `exercism/j-test-runner`, before the syllabus is published.
- `exercises/shared/.docs/tests.md` says that only the first test is enabled, which is not true of concept exercises.
- The practice stubs show no per-test results while unfinished, and no practice exercise has `practices` or `prerequisites`.
