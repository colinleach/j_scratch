# Design

## Goal

Teach the `amend` concept: changing items of a list with `}`, and working with local names.

## Learning objectives

- Change one item with `}`, at an index from the end (task 1) and at any index (task 2).
- Change several items to one value (tasks 3 and 5), and to different values (task 4).
- Calculate the indexes with a comparison and `I.` (task 5).
- Unpack a list of arguments with `'position card'=. x` (tasks 2, 4, 5 and 6).
- Use local names, with `=.` (tasks 2, 4, 5 and 6).
- Know that amend cannot change the length of a list (task 6).

## Out of scope

- Amending with a mask, and amendment in place, which `about.md` covers.
- `|.`, which would help in task 4, but belongs to the `ranges` concept.

## Concepts

- `amend`: `}`, `=.`, and several names in one assignment.

## Prerequisites

- `filtering`: `I.`, and comparisons that make a mask.
- `lists`, through `filtering`: `{`, `{.`, `}.` and `,`.

## Notes for maintainers

- This is the first exercise in which several arguments are packed into `x`.
- `getCard`, `addCard`, `removeCard` and `evenCardCount` in the Elm version repeat earlier exercises here, so they are left out.
- A position that is not in the deck is an error in J, so no test uses one, except in task 6.
- `change_top_card`, `hide_cards`, `swap_cards`, `exchange_all` and `insert_card` are new.
