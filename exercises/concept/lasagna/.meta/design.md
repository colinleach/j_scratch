# Design

## Goal

Teach the `basics` concept: enough J to understand the files of an Exercism exercise, and to complete its verbs.

## Learning objectives

- Name a noun with `=:`.
- Define a monad and a dyad, with the arguments `y` and `x`.
- Use `+`, `-` and `*`.
- Know that J evaluates from right to left, without precedence.
- Use a noun and a verb defined earlier in the file.
- Replace a placeholder with working code.

## Out of scope

- Division and the other verbs on numbers, which belong to the `numbers` concept.
- Negative numbers, which the introduction shows but no task needs.
- Lists, although the verbs work on them too, and the difference between an atom and a list.
- `=.`, tacit verbs, and raising errors.
- The short form `{{ }}`, which is taught, and accepted, but not needed.

## Concepts

- `basics`: nouns and names, arithmetic, evaluation from right to left, defining verbs, comments, and placeholders.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- `expected_minutes_in_oven` is a noun, so its placeholder is a wrong number: an error there would stop the whole file from loading.
- In task 4, both `2 * x + y` and `preparation_time_in_minutes x + y` give a result that is too big, unless `y` is 0.
  This is where students meet evaluation from right to left.
- The expected oven time is 40 minutes, as on most tracks; `julia/lasagna` uses 60.
