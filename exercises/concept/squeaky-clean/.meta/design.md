# Design

## Goal

Teach the `characters` concept: the codes of characters, and changing some characters of a string without a loop.

## Learning objectives

- Remove characters with `-.` (tasks 1 and 6).
- Go from characters to codes and back, with `a.` (tasks 2 and 5).
- Change only some characters, by arithmetic with a mask (tasks 2 and 5).
- Make a range of letters, and test for it with `e.` (task 3).
- Move a mask by one place, to look at the character before (task 4).

## Out of scope

- Characters outside ASCII, `u:` and translation tables, which `about.md` covers.
- `=.`, which belongs to the `amend` concept, on another branch.
  The exemplar uses a verb of its own instead.

## Concepts

- `characters`: `a.`, codes, ranges of letters, `e.` for kinds of characters, and `-.` with two arguments.

## Prerequisites

- `ranges`: `i.` with one argument, and ranges as indexes.
- `strings`, `filtering` and `booleans`, through `ranges`.

## Notes for maintainers

- The Julia version works on one character at a time, and changes camelCase to kebab-case.
  That makes the string longer, which is awkward without boxes, so this version goes the other way.
- The task about Greek letters is left out, since each of them takes two bytes.
- `toupper` would also work in task 5, together with a mask.
