# Design

## Goal

Teach the `rational-numbers` concept: exact fractions and exact whole numbers.

## Learning objectives

- Make numbers exact before a division, with `x:` (task 1), and know what happens without it (task 2).
- Calculate with fractions, with `+/` and `*/` (tasks 3 and 4).
- Use exact whole numbers for large results (task 5).
- Go back to ordinary numbers with `_1 x:` (task 6).

## Out of scope

- `2 x:`, and comparing without tolerance, which `about.md` covers.
- Fractions that are found from floating numbers.

## Concepts

- `rational-numbers`: fractions such as `1r3`, numbers such as `3x`, and `x:` with one argument and with `_1`.

## Prerequisites

- `insert-and-scan`: `+/` and `*/`.
- `numbers` and `lists`, through `insert-and-scan`.

## Notes for maintainers

- In Julia, `checkmean` and `checkprob` compare the two ways, and return either `true` or a fraction.
  In J, `=` allows for small differences, so nearly all of these comparisons would be true.
  Here, tasks 3 and 4 return only the exact results.
- `-:` does not see a difference between `1r4` and `0.25`, so each task also has a test with `datatype`.
- Tasks 5 and 6 are new.
