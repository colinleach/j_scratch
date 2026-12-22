# Design

## Goal

Teach the `agenda` concept: choosing one of several verbs by an index.

## Learning objectives

- Calculate an index with `i.`, with a last case for everything else (task 1).
- Make a gerund, and use `@.` with a calculated index (task 2).
- Calculate an index from comparisons (tasks 4 and 5).
- Use verbs that always return the same value (tasks 4 and 6).
- Use a verb on the right of `@.` (task 6).

## Out of scope

- `$:`, other uses of gerunds, and verbs such as `0:`, which `about.md` covers.
- `if.`, which belongs to the `conditionals` concept.
- Raising errors, which belongs to the `errors` concept.

## Concepts

- `agenda`: `` ` ``, `@.`, and `"_` after a noun.

## Prerequisites

- `composition`: tacit definitions.
- `formatting`: `":`, for task 3.
- `filtering` and `comparison`, through `composition`: `i.` with two arguments, and comparisons.

## Notes for maintainers

- The C# version throws exceptions for an unknown operation, for an empty string and for `null`.
  Here, an unknown operation gives a string, and the others are left out.
- Tasks 1, 4 and 5 are new.
- A solution of task 2 that calculates all three results and picks one also passes.
