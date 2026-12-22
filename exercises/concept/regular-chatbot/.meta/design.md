# Design

## Goal

Teach the `regular-expressions` concept: writing patterns, and using them with the verbs of the `regex` script.

## Learning objectives

- Test a string, or a part of it, with `rxin` and `rxeq` (tasks 1 and 4).
- Replace every match with `rxrplc` (tasks 2 and 3).
- Get all the matches in a list of boxes with `rxall` (task 5).
- Get one match with `rxfirst` (task 6).
- Write patterns with classes, repetitions, groups, and signs for the beginning and the end (all tasks).

## Out of scope

- `rxmatch`, `rxfrom` and `rxapply`, which `about.md` covers.
- Letters with accents, which `\w` does not match.

## Concepts

- `regular-expressions`: `rxin`, `rxeq`, `rxfirst`, `rxall`, `rxrplc`, and the syntax of patterns.

## Prerequisites

- `boxes`: a list of strings, and `;` for the pattern and the new text.
- `strings`: `,`, and quotes in strings.

## Notes for maintainers

- In Julia, the check of the phone number returns a message.
  Here it returns `1` or `0`, since `conditionals` is not a prerequisite.
- `tidy_spaces` is new.
- The stub already has `require 'regex'`.
- The emojis in the messages are words such as `emoji3465`, so the bytes of real emojis do not matter.
