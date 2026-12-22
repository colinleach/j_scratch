# Design

## Goal

Teach the `outer-product` concept: combining every item of one list with every item of another.

## Learning objectives

- Make a table with `/` and two arguments, for arithmetic (tasks 1 and 5) and comparisons (tasks 2 and 6).
- Know which argument gives the rows, and which the columns (every task).
- Total a whole table (task 3), or each column (task 6).
- Use a table of `0` and `1` to choose from another table (task 4).
- Calculate one of the lists before making the table (task 5).

## Out of scope

- `/~`, and verbs that work on whole lists, which `about.md` covers.
- `"0`, which belongs to the `rank` concept.

## Concepts

- `outer-product`: `/` with two arguments, and working with the result.

## Prerequisites

- `tables`: shape, rows and columns, and `+/` on a table.
- `filtering`, `comparison`, `booleans` and `strings`, through `tables`.

## Notes for maintainers

- The Julia version stores each piece of clothing in a dictionary.
  Here there are separate lists for prices and colors, and an outfit is a place in a table.
- `clothingitem` and `get_combinations` have no place in this version.
- `count_clashes`, `sale_prices` and `affordable_outfits` are new.
