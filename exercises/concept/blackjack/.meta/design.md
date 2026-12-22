# Design

## Goal

Teach the `select-case` concept: comparing one value with the values of several cases.

## Learning objectives

- Compare a string with several others (tasks 1 and 2).
- Put several values into one case (tasks 1, 2 and 4).
- Use a last case for everything else (tasks 1, 2 and 4).
- Use `select.` with numbers, and an `if.` inside a case (task 4).

## Out of scope

- `fcase.`, conditions as cases, and tables of values, which `about.md` covers.
- Boxes: the introduction explains only how to write a list with `;`.

## Concepts

- `select-case`: `select.`, `case.` and `end.`, with one value, several values, or none.

## Prerequisites

- `conditionals`: `if.` and the result of a verb.
- `strings`: cards are strings.

## Notes for maintainers

- The function `first_turn` has three cards as parameters in the R version.
  Here the hand is given by its value, which is enough, since only two aces make 22.
- `card_kind` and `hand_value` are new.
- The moves are words rather than single letters, because an atom does not match a list of one character.
