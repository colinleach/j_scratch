# Design

## Goal

Teach the `each` concept: using a verb on the content of every box.

## Learning objectives

- Use a primitive with `&.>` and one box against many (tasks 1 and 3).
- Use `&>` when the results are numbers (task 2).
- Use a number without a box as the left argument (task 4).
- Write a verb for one word, and use it on all of them (task 4).
- Use `&.>` with a verb of your own and two lists (task 6).

## Out of scope

- `L:0`, and results of different shapes with `&>`, which `about.md` covers.
- `&` (bond), which belongs to the `composition` concept.
- `if.` for the spelling rule in task 4: an index does the same.

## Concepts

- `each`: `&.>` and `each`, `&>` and `every`, with one argument and with two.

## Prerequisites

- `boxes`: `;`, `;:` and `{::`.
- `strings`, `lists` and `comparison`, through `boxes`.

## Notes for maintainers

- In the Python version, tasks 1, 4 and 5 take a single word or sentence.
  Here, tasks 1, 4 and 6 take many.
- Task 5 does not use `&.>` itself, but it is the verb that task 6 needs.
- `count_letters` and `make_verbs` are new.
