# Design

## Goal

Teach the `infixes` concept: using a verb on every group of neighbours in a list.

## Learning objectives

- Use `\` with `2` on the left for differences, and get their sign right (task 1), and for comparisons (task 2).
- Use a window whose length is an argument (tasks 3 and 4).
- Use a negative length for blocks that do not overlap (task 5).
- Use a verb of your own with `\` (task 6).

## Out of scope

- `]\`, which is taught for looking at the windows, but which no task needs.
- Outfix, and windows on tables, which `about.md` covers.
- Lists that are shorter than the window.

## Concepts

- `infixes`: `\` with a number on the left, `]\`, and negative lengths.

## Prerequisites

- `tables`: the rows of the result of `]\`.
- `insert-and-scan` and `comparison`, through `tables`.

## Notes for maintainers

- The story is new, so the exercise needs an icon.
- Task 6 can be solved without a verb of your own, by comparing the list with itself moved by one place.
