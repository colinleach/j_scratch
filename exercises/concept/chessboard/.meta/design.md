# Design

## Goal

Teach the `ranges` concept: making lists of whole numbers with `i.`, and calculating with them.

## Learning objectives

- Make a range with `i.`, and change its start (tasks 1 and 4) and its step (task 6).
- Calculate the number of items in a range (tasks 4 and 6).
- Reverse a list with `|.` (task 3).
- Use a range as indexes into a string (tasks 2 and 5).

## Out of scope

- `i.` with a negative number, which is taught, but which no task needs.
- `i:`, rotate, and `i.` with a list, which `about.md` covers.
- `a.`, the list of all characters, which belongs to the `characters` concept.
  The stub has an `alphabet` instead.

## Concepts

- `ranges`: `i.` with one argument, arithmetic on ranges, `|.`, and ranges as indexes.

## Prerequisites

- `strings`: strings as lists of characters.
- `filtering`, `numbers` and `lists`, through `strings`: `i.` with two arguments, rounding, and `{`.

## Notes for maintainers

- The Julia version has four tasks on a board of a fixed size, about the difference between a range and a vector, which J does not have.
  Here the size is an argument, so that the lists cannot simply be typed, and tasks 3 to 6 are new.
