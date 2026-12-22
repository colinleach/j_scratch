# Design

## Goal

Teach the `lists` concept: a list as a single value, and the primitives that count, pick, remove and join its items.

## Learning objectives

- Pass a list to a verb as one argument (every task).
- Pick an item by index with `{` (task 1), and the last item with `{:` (task 2).
- Count the items with `#` (task 3).
- Join a list and an atom with `,`, in either order (tasks 4 and 5).
- Remove an item at either end with `}:` and `}.` (tasks 6 and 7).
- Combine take, drop and append, with parentheses where evaluation from right to left needs them (task 8).
- Know that a list of one item is not an atom, and that a list can be empty (the tests of tasks 2 to 8).

## Out of scope

- `{.` as head, which the introduction shows but no task needs.
- Negative indexes, which are taught, but which no task has to accept.
- A list of indexes, and overtaking, which only `about.md` covers.
- Replacing a card, which belongs to the `amend` concept.
- Comparing the size with a number, as in the R version, which belongs to the `comparison` concept.
- Arithmetic on whole lists, strings, tables and boxes.

## Concepts

- `lists`: list literals, atoms and lists, tally, from, head and take, behead and drop, tail, curtail, and append.

## Prerequisites

- `basics`: naming values, defining a monad and a dyad, and evaluation from right to left.

## Notes for maintainers

- The top of the stack is the end of the list, as in `r/elyses-enchantments`.
- Positions start at 0, as J's indexes do; in the R version they start at 1.
- The stack is always `y`, so that the position or the card is the left argument, as with `{` and `{.`.
- `get_top_item` is new, so that `{:` is practised; "check the size" became `stack_size`; and the tasks are in order of difficulty.
- The tests write a stack of one card as `, 7`, and an empty one as `''`, which matches an empty list of numbers.
