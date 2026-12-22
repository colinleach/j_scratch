# Design

## Goal

Teach the `strings` concept: strings as lists of characters, and the common verbs of the standard library.

## Learning objectives

- Find a character with `i.`, and take or drop a part of a string (tasks 1 and 2).
- Use `dltb` (task 1) and `tolower` (task 2).
- Join strings with `,` (task 3).
- Compare whole strings with `-:` (task 4).
- Compare each character with `=`, and count (task 5).

## Out of scope

- `rplc`, `E.`, `LF` and `{{)n ... }}`, which `about.md` covers.
- Tabs and line ends around the message, as in the Julia version, since `dltb` removes only spaces.
- Characters outside ASCII.

## Concepts

- `strings`: quotes, characters and strings, the list verbs on strings, `-:`, `toupper`, `tolower` and `dltb`.

## Prerequisites

- `filtering`: `i.` with two arguments, and masks.
- `lists`, `comparison` and `insert-and-scan`, through `filtering`.

## Notes for maintainers

- `has_level` and `count_character` are new.
- Messages that contain `:` and `]` make sure that only the first one is used.
