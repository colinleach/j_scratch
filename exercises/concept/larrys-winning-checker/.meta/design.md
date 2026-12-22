# Design

## Goal

Teach the `rank` concept: using a verb on every row, or on every table, of a larger array.

## Learning objectives

- Use a primitive with an adverb on each row, with `"1` (task 2).
- Know that comparisons work on every atom without help (task 2).
- Use a verb of your own on each row (tasks 4 and 5), and on each table (task 8).
- Combine `"1` with `|:` to work on columns (task 5).

## Out of scope

- Different ranks for the two arguments, `b. 0`, frames and negative ranks, which `about.md` covers.
- `"0` for a verb of your own.

## Concepts

- `rank`: `"` with a verb and a number, and the ranks of common verbs.

## Prerequisites

- `tables`: reshape, transpose, and a table as indexes.
- `insert-and-scan`, `comparison`, `booleans` and `strings`, through `tables`.

## Notes for maintainers

- The Common Lisp version is mostly about making boards, and taking rows and columns from them.
  Tasks 2 and 4 to 8 are new.
- A board has at most a few winning lines, so the tests also use boards that could not occur in a real game.
