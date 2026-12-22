# Design

## Goal

Teach the `comparison` concept: comparing numbers and lists, and using the results as numbers.

## Learning objectives

- Compare an atom or a list with a number (task 1).
- Choose between `<` and `<:`, and between `>` and `>:` (tasks 1 to 4).
- Combine several comparisons, with parentheses (tasks 2 and 3).
- Calculate with the results of comparisons (task 4).
- Compare two lists item by item (task 5), and as a whole with `-:` (task 6).

## Out of scope

- Tolerant comparison, which `about.md` covers.
  The limits in tasks 3 and 4 rely on it, but the student does not have to know.
- `<:` and `>:` with one argument.
- Counting the ones in a list, and choosing items with it, which have concepts of their own.
- `if.`: the status code is a sum.

## Concepts

- `comparison`: `=`, `~:`, `<`, `>`, `<:`, `>:` and `-:`, item by item and as a whole.

## Prerequisites

- `booleans`: `1` and `0`, `*.`, `+.` and `-.`.
- `numbers`: arithmetic, also on lists.

## Notes for maintainers

- The Python version returns strings for bands of efficiency and for the status.
  Here the status is a number, and the task about efficiency is left out.
- `is_too_hot`, `changed_readings` and `readings_match` are new.
