# Design

## Goal

Teach the `loops` concept: `while.` and `for.`, and when to use them.

## Learning objectives

- Repeat steps until a condition is met, with `while.` (task 4).
- Repeat steps a number of times, with `for.` and `i.` (task 5).
- Go through a list, use the index, and stop early (task 6).
- Change local names in a loop (tasks 4 to 6).

## Out of scope

- `whilst.`, and the ways to replace a loop, which `about.md` covers.
- `continue.`, which is taught, but which no task needs.

## Concepts

- `loops`: `while.`, `for_name.` with its index, `break.` and `continue.`.

## Prerequisites

- `conditionals`: `if.`, `return.` and `=.`.
- `comparison` and `lists`, through `conditionals`.

## Notes for maintainers

- `i.` with one argument belongs to `ranges`, which is on another branch, so the introduction explains it.
- A wrong `next_balance` can make `years_needed` run for ever, and then the test runner reports no results at all.
  The hints mention this.
- Tasks 5 and 6 are new.
- Task 6 can also be solved with `+/\`, which the student may not know yet.
