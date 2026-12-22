# Design

## Goal

Teach the `randomness` concept: random numbers in a certain range, and random choices.

## Learning objectives

- Choose a random item from a list (task 1).
- Make a random whole number in a range (tasks 2 and 4).
- Scale a random fraction (task 3).
- Choose several different items with *deal* (task 5).
- Roll several numbers at once (task 6).

## Out of scope

- `?.` and seeds, since the tests cannot check which numbers a solution gets.

## Concepts

- `randomness`: `?` with one argument, for numbers, lists and `0`, and with two arguments.

## Prerequisites

- `formatting`: a number in a string.
- `insert-and-scan`, `lists` and `strings`, through `formatting`.

## Notes for maintainers

- The tests check what is true for every result, over many calls.
  The verbs are called often enough for the least likely value to be there: with 9000 registry numbers and 120000 calls, the chance that a certain one is missing is less than 1 in 500000.
- Each run starts with the same seed, so a solution always gives the same result in the tests.
- The starships are numbers, and not strings, because a list of strings needs boxes.
- Rounding the result of task 3 gives the two ends only half the chance of the others, which one test of task 4 finds with two million calls.
- `throw_dice` is new.
