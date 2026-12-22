# Design

## Goal

Teach the `tables` concept: making tables, and working on their rows and columns.

## Learning objectives

- Make a table from a list with `$` (task 1), and repeat a list to fill one (task 5).
- Use list verbs on the rows of a table (tasks 2 and 4).
- Use `|:` to work on columns (task 2).
- Join tables with `,.` and `,` (tasks 3, 4 and 6).
- Find the total of each column with `+/` (task 5).
- Compare every number of a table, and use a table as indexes (tasks 1 and 7).

## Out of scope

- `"1`, which would solve tasks 2 and 5 more directly, and belongs to the `rank` concept.
- `i.` with a list, which is taught, but which no task needs.
- `,:`, padding, and arrays with more than two dimensions, which `about.md` covers.

## Concepts

- `tables`: `$` with one argument and with two, rows as items, `|:`, `,.`, and arithmetic on tables.

## Prerequisites

- `ranges`: `|.`.
- `lists`, `comparison`, `insert-and-scan` and `strings`, through `ranges`.

## Notes for maintainers

- In the Julia version, the student types the whole matrix.
  Here the stub has half of it as a string, and `mirror` and `add_mirror_image` are new.
- `render` returns a table of characters rather than one string with line ends.
- Empty places are drawn as `.`, so that the student can see them.
- The two bottom stickers are the same as in the Julia version.
