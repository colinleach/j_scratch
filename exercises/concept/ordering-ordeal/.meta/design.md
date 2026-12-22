# Design

## Goal

Teach the `sorting` concept: sorting a list, grading it, and sorting one list by another.

## Learning objectives

- Sort a list down with `\:~` (tasks 1 and 2).
- Know the difference between the sorted items and the grade (task 3).
- Sort one list by another, with two arguments for `/:` or `\:` (tasks 4 and 6).
- Use a grade as a list of positions (tasks 5 and 6).
- Know that equal items keep their order (tasks 3 to 5).

## Out of scope

- `/:~`, which is taught, but which no task needs.
- `~` as an adverb for other verbs, which only `about.md` covers.
- Sorting tables and boxes.

## Concepts

- `sorting`: `/:~`, `\:~`, and `/:` and `\:` with one argument and with two.

## Prerequisites

- `strings`: a string as a list of customers.
- `lists` and `numbers`, through `strings`: `{.`, `{` and arithmetic on lists.

## Notes for maintainers

- The customers are single letters, since names of different lengths would need boxes.
- The Julia version sorts in place, and returns two values from one function.
  J has no sorting in place, so there is a verb for each result.
- `largest_orders` and `place_in_queue` are new.
