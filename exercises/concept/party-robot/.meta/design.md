# Design

## Goal

Teach the `formatting` concept: turning numbers into strings, and strings into numbers.

## Learning objectives

- Turn a number into a string with `":`, and join it with others (tasks 2, 3 and 5).
- Choose the number of decimals (task 4).
- Fill up with zeros on the left (task 3).
- Read numbers from a string with `".` and a left argument (task 6).

## Out of scope

- A width other than 0, which is taught, but which no task needs.
- `8!:2`, negative numbers, and formats for tables, which `about.md` covers.
- `".` with one argument, which `about.md` warns about.
- `echo`, whose output the website does not show.

## Concepts

- `formatting`: `":` with one argument and with two, and `".` with a left argument.

## Prerequisites

- `strings`: joining strings.
- `lists` and `insert-and-scan`, through `strings`: `{.`, `{` and `+/`.

## Notes for maintainers

- `AssignTable` has five parameters in the Go version.
  Here it is split into `table_sign`, `distance` and `directions`, and the seatmate is left out.
- `count_guests` is new.
