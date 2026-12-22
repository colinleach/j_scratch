# Design

## Goal

Teach the `insert-and-scan` concept: the adverbs `/` and `\`, which replace loops over a list.

## Learning objectives

- Know that an adverb makes a new verb from the verb on its left (every task).
- Use `/` with `+` (tasks 1 and 2), and with `>.` (task 3).
- Use `/` with `+.` and `*.` on the result of a comparison (tasks 4 and 6).
- Count with `+/` on the result of a comparison (task 5).
- Use `\` for running results, with more than one verb (tasks 7 and 8).

## Out of scope

- `*/` and `<./`, which are taught, but which no task needs.
- `\.`, insert on an empty list, and verbs for which the order matters, which only `about.md` covers.
- Changing the count of today, as in the R version, which belongs to the `amend` concept.
- Sorting the days, as in the R version, which belongs to the `sorting` concept.

## Concepts

- `insert-and-scan`: adverbs, `/`, `\`, `>.` and `<.` with two arguments, and counting.

## Prerequisites

- `comparison`: lists of `0` and `1`.
- `lists`, through `comparison`: `{.` with a number on the left.

## Notes for maintainers

- `total_count`, `highest_count`, `always_busy` and `record_so_far` are new.
- Tacit definitions such as `total_count=: +/` pass the tests, but the exemplar is explicit, since `composition` teaches them.
