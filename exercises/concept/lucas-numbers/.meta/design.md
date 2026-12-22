# Design

## Goal

Teach the `power` concept: using a verb several times, each time on the result of the time before.

## Learning objectives

- Use a list as the state (tasks 1 to 3).
- Repeat a verb a given number of times (tasks 2 and 3).
- Keep every step, with a list of numbers (task 5).
- Repeat a verb until nothing changes (tasks 6 and 8).
- Use a test as the number of times (task 7).
- Use a left argument that stays the same (task 8).

## Out of scope

- `^:a:`, and a verb on the right of `^:`, which `about.md` covers.
- `^:_1`, which belongs to the `under` concept.
- Steps with a list as the state in task 5, since the result would be a table, and `tables` is not a prerequisite.
- Checking for arguments that make no sense, which belongs to the `errors` concept.

## Concepts

- `power`: `^:` with a number, a list, a test and `_`.

## Prerequisites

- `composition`: naming verbs, and `&` with a noun.
- `lists`, `ranges` and `comparison`: `i.` is explained again in the introduction, since `ranges` is not up the chain.

## Notes for maintainers

- The Elixir version has only one function, `generate`.
  The other tasks are new, and the check for bad arguments is left out.
- A wrong `next_ratio` can make `final_ratio` run for ever, and then the test runner reports no results at all.
  The hints mention this.
- The ratios of the Lucas numbers start with 0.5, but the rule leads to the same final ratio from every positive number.
