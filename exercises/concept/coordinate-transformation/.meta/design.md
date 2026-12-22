# Design

## Goal

Teach the `modifiers` concept: writing adverbs and conjunctions.

## Learning objectives

- Write a conjunction with two nouns (tasks 1 and 2), and with two verbs (task 4).
- Write an adverb with a noun (task 3), and with a verb (task 5).
- Use modifiers to make a verb, and give it a name (task 6).

## Out of scope

- Modifiers that return a tacit verb, `f.` and `M.`, which `about.md` covers.
- New verbs with two arguments.

## Concepts

- `modifiers`: `u`, `v`, `m` and `n` in `{{ }}`, `adverb define` and `conjunction define`.

## Prerequisites

- `composition`: conjunctions, their order, and naming verbs.
- `lists`, through `composition`: arithmetic on lists.
  `|.` belongs to `ranges`, on another branch, so the instructions explain it.

## Notes for maintainers

- The Clojure version returns closures, and has a task about saving results, which is left out.
- In the stub, the body of a modifier has no `x` or `y`, so the error is raised as soon as the modifier is used.
  The tests use modifiers only inside the test verbs.
- `enlarge`, `on_swapped` and `zoom` are new.
