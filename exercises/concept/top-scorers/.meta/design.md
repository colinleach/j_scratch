# Design

## Goal

Teach the `key` concept: grouping values by a key, and using a verb on each group.

## Learning objectives

- Count how often each item occurs, with `#/.` (task 1).
- Know that the results are in the order of `~.`, and put them together with the keys (tasks 2 and 3).
- Use different lists for the keys and the values (tasks 4 and 5).
- Combine groups from two sources (task 6).

## Out of scope

- Sorting the results: the `sorting` concept is not a prerequisite.
- Verbs of your own with `/.`, and `/.` with one argument, which `about.md` covers.

## Concepts

- `key`: `/.` with two arguments, `#/.~`, and the order of the groups.

## Prerequisites

- `sets`: `~.`.
- `each`: building the report in task 7.
- `formatting`: `":`, also in task 7.
- `boxes`, `filtering` and `insert-and-scan`, through these.

## Notes for maintainers

- A dictionary in the Elm version becomes a list of two boxes here.
- The players are sorted by name in Elm, and in the order of their first appearance here.
- `resetPlayerGoalCount` and `formatPlayer` are left out, since they do not use groups.
- Tasks 4 and 5 are new.
