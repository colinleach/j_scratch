# Design

## Goal

Teach the `recursion` concept: explicit verbs that call themselves.

## Learning objectives

- Write a base case and a recursive case (tasks 1 and 2).
- Choose a base case that all the calls reach (task 2).
- Use recursion for a sum (task 4).
- Go through a list with `{.` and `}.` (task 5).

## Out of scope

- `$:`, `M.` and a second argument that carries a value, which `about.md` covers.
- `!`, `*/` and `>./`, which would solve some of the tasks, and which the instructions advise against.
- Checking for negative numbers.

## Concepts

- `recursion`: a verb that calls itself by name, the base case, and recursion on a list.

## Prerequisites

- `conditionals`: `if.` and `return.`.
- `ranges`, from the roadmap.
- `numbers` and `lists`, through these.

## Notes for maintainers

- The Elm version is about tail recursion, which J does not optimize.
- The tests cannot see whether a verb calls itself.
- `pie_part` and `largest_pie` are new.
