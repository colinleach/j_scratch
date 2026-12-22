# Design

## Goal

Teach the `bitwise-operations` concept: seeing, combining and moving the bits of whole numbers.

## Learning objectives

- Convert between a number and its bits, with `#.` and `#:` (tasks 1 and 6).
- Shift with `33 b.` (task 2).
- Set, flip and clear bits with a mask, with `23 b.`, `22 b.`, `17 b.` and `26 b.` (tasks 3 to 5).
- Apply several steps to a whole list (task 7).

## Out of scope

- Negative values, `34 b.`, other bases, and literals such as `2b101`, which `about.md` covers.

## Concepts

- `bitwise-operations`: `#:`, `#.`, and `b.` with 17, 22, 23, 26 and 33.

## Prerequisites

- `comparison`, and through it `booleans`: truth tables for *and*, *or* and *not*.
- `lists`: taking the key apart.

## Notes for maintainers

- Julia names the arguments value and mask, in this order.
  Here the mask is on the left, as the setting.
- Julia writes the numbers in binary, and here they are decimal, with their bits in the text.
- Tasks 1, 6 and 7 are new, and tasks 2 to 5 also work for lists.
