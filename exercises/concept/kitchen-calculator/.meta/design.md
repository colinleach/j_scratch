# Design

## Goal

Teach the `under` concept: undoing a verb, and working under a conversion.

## Learning objectives

- Write tacit verbs that J can undo (task 1).
- Find an inverse with `^:_1` (task 2), and use it in a chain (task 3).
- Use `&.` (tasks 4, 5 and 7).
- Give a verb an inverse with `:.` (task 6).

## Out of scope

- `&.:` and `b. _1`, which `about.md` covers.
- `&.>`, since the `each` concept is not a prerequisite.

## Concepts

- `under`: `^:_1`, `&.` and `:.`.

## Prerequisites

- `composition`: `&` with a noun, and `@:`.
- `numbers`, through `composition`: `<.` and `|`.

## Notes for maintainers

- The Elixir version matches on the name of the unit, in a tuple.
  Here, every unit has its own verb.
- Tasks 4 to 7 are new.
- The tests of task 6 also use the inverse.
- If a student writes an explicit verb in task 1, `^:_1` gives a domain error in task 2, as the instructions explain.
