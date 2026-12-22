# Design

## Goal

Teach the `numbers` concept: the verbs for arithmetic, and that they work on whole lists.

## Learning objectives

- Divide with `%` (tasks 1, 4 and 6).
- Round down with `<.` (tasks 4 and 7).
- Find a remainder with `|`, with the divisor on the left (task 5).
- Write a longer calculation that is evaluated from right to left (tasks 4 and 6).
- Know that arithmetic, and any verb made from it, works on lists item by item (task 7).

## Out of scope

- `^` and `>.`, which the introduction shows but no task needs.
- Infinity, overflow, and the display of numbers, which `about.md` covers.
- Totals of a list, which belong to the `insert-and-scan` concept.
- Exact fractions and complex numbers.

## Concepts

- `numbers`: integers and floating-point numbers, `%`, `|`, `<.`, `>.`, `^`, and arithmetic on lists.

## Prerequisites

- `basics`: `+`, `-`, `*`, and evaluation from right to left.
- `lists`: lists as arguments and results.

## Notes for maintainers

- `exchangeable_value` has four arguments in the Julia version.
  Here `add_fee` replaces the part with the fee, and `plan_trip` the rest, with a list of countries.
- The rate and the denomination are the left arguments, as the divisor is for `|`.
- `-:` allows for tiny rounding errors, so the tests need no other tolerance.
