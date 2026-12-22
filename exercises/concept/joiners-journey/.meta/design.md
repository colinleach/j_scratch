# Design

## Goal

Teach the `trains` concept: forks, hooks, and longer trains.

## Learning objectives

- Write a fork for one argument (tasks 1 and 2), and use `]` in it (tasks 1 and 3).
- Use a train as a part of another one (task 3).
- Write a fork for two arguments, with `[` and `]` (tasks 4 and 5).
- Use `[:` or `@:` for steps that follow each other (task 6).
- Write a hook (task 7).
- Use a noun in a fork (task 8).

## Out of scope

- The mean, which is the example in the introduction.
- `"_` for a noun in other places, which `about.md` covers.

## Concepts

- `trains`: the fork, the hook, `[`, `]`, `[:`, and a noun as the left part.

## Prerequisites

- `composition`: `&` with a noun, and `@:`.
- `formatting` and `insert-and-scan`, through `composition`.

## Notes for maintainers

- The Factor version is about combinators, and leaves several values on the stack.
  Here, they are lists.
- Tasks 6 to 8 are new.
- The tests cannot tell a tacit definition from an explicit one.
