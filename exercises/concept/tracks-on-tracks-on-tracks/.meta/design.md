# Design

## Goal

Teach the `boxes` concept: lists of strings, and going back and forth between a value and its box.

## Learning objectives

- Make a list of boxes with `;` (task 1) and with `;:` (task 2).
- Join a string to a list of boxes (task 3).
- Open a box, or fetch its content (task 4).
- Look for a box in a list of boxes, with `e.` or `i.` (tasks 5 and 6).
- Join the contents of all the boxes with `;` (task 7).

## Out of scope

- Boxes in boxes, `a:`, and opening several boxes into a table, which `about.md` covers.
- Using a verb on the content of every box, which belongs to the `each` concept.
- Names with one letter, such as C or R, where an atom and a list look the same.
  `about.md` explains the problem.

## Concepts

- `boxes`: `<`, `>`, `;` with one argument and with two, `;:`, `{::`, and comparing boxes.

## Prerequisites

- `strings`: what is in the boxes.
- `lists`, `filtering`, `comparison` and `booleans`, through `strings`.

## Notes for maintainers

- `newList`, `countLanguages` and `reverseList` from the F# version are left out, since they only repeat `lists`.
- `read_languages`, `next_language`, `has_language` and `count_stickers` are new.
- `;:` cuts `F#` into two words, so that name is never used in task 2.
