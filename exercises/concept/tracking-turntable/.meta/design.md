# Design

## Goal

Teach the `complex-numbers` concept: using one number for a point in a plane.

## Learning objectives

- Make a complex number from two parts, and take it apart (tasks 1 and 2).
- Make one from a length and an angle, with `r.` (task 3).
- Use `|` for a length and a distance (tasks 4 and 6).
- Rotate by multiplying (tasks 5 and 7).

## Out of scope

- `*.` with one argument, which is taught, but which no task needs.
- The conjugate, `o.`, and other ways to write complex numbers, which `about.md` covers.
- The center as the position in tasks 6 and 7, since it has no direction.

## Concepts

- `complex-numbers`: numbers such as `3j4`, `j.`, `+.` and `*.` with one argument, `|`, and `r.`.

## Prerequisites

- `numbers`: arithmetic.
- `lists`, through `numbers`.

## Notes for maintainers

- The Julia functions `rotate`, `rdisplace` and `findsong` take the coordinates and the angle as separate parameters.
  Here, a position is one complex number, so two arguments are enough.
- A tiny number is never equal to `0` for `-:`, so the tests use a verb of their own, `is_close`.
  It also compares the shapes.
- `coordinates` and `distance` are new.
