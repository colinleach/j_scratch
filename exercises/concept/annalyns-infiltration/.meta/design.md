# Design

## Goal

Teach the `booleans` concept: true and false as the numbers `1` and `0`, and the verbs that combine them.

## Learning objectives

- Use `1` and `0` for true and false (every task).
- Use `-.` (not) alone (task 1), and on a longer expression (task 2).
- Use `*.` (and) and `+.` (or) with `-.` (tasks 3 to 5).
- Use parentheses where evaluation from right to left needs them (tasks 3 and 6).
- Build a rule that no single verb of the concept gives (task 6).

## Out of scope

- `~:`, `*:` and `+:`, which `about.md` covers.
  They solve task 6 or task 2 directly, and the tests accept them.
- Lists of `0` and `1`, since `lists` is not a prerequisite.
- That both arguments are always calculated, which only `about.md` covers, since no task can show it.

## Concepts

- `booleans`: `1` and `0`, `*.`, `+.`, `-.`, and parentheses.

## Prerequisites

- `basics`: defining a monad and a dyad, and evaluation from right to left.

## Notes for maintainers

- In the Julia version, two functions take three and four flags.
  A J verb has only two arguments, and packing flags into a list would need `lists`, so the rules are split into steps with two flags each.
  The rule about freeing the prisoner follows the signal, which fixes two of the four flags.
- `kidnappers_asleep` and `can_distract_kidnapper` are new.
- Each verb with two arguments is tested on all four combinations.
