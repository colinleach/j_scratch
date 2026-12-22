# Design

## Goal

Teach the `filtering` concept: choosing items of a list with a mask, and searching for them.

## Learning objectives

- Ask with `e.` whether a value is in a list (task 1), and for several values at once (task 8).
- Find the first index with `i.`, and know what it returns if there is none (tasks 2 and 6).
- Find every index with `I.` (task 3).
- Make a mask with a comparison, and use it with `#` (tasks 4, 5 and 7).
- Know that the result may be an empty list (tasks 3, 4, 5, 7 and 8).

## Out of scope

- `i:`, and `#` with numbers other than `0` and `1`, which `about.md` covers.
- `-.` with two arguments (less), which would solve task 5.
  It belongs to the `sets` and `characters` concepts, and the tests accept it.

## Concepts

- `filtering`: `#` (copy), `e.`, `i.` (index of) and `I.`, and empty lists.

## Prerequisites

- `insert-and-scan`: `+/`.
- `comparison` and `numbers`, through `insert-and-scan`: masks, and `|`.

## Notes for maintainers

- The R version returns `-1` for a card that is not found.
  Here it is the length of the stack, which is what `i.` gives.
- `is_each_card_even` and `does_stack_include_odd_card` repeat `insert-and-scan`, so they are replaced.
- `all_positions`, `even_cards`, `remove_card`, `total_above` and `cards_for_trick` are new.
