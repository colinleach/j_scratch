# Design

## Goal

Teach the `cutting` concept: dividing a string at a separator, and using a verb on each part.

## Learning objectives

- Cut at a separator that has to be added first, with `;._1` (tasks 1 and 6).
- Join the parts again (task 2).
- Use the parts one by one (tasks 3 to 5).
- Cut with a verb other than `<` (task 6).
- Cut lines with `;._2`, with a verb of your own (task 7).

## Out of scope

- `;.1`, `;.2` and a mask on the left, which `about.md` covers.
- `splitstring`, `joinstring` and `cutopen` from the standard library, which `about.md` covers.
- `&.>`, which belongs to the `each` concept.

## Concepts

- `cutting`: `;._1`, `;._2`, verbs other than `<`, and joining the parts.

## Prerequisites

- `boxes`: `;` with one argument and with two, and `{::`.
- `strings`, through `boxes`: `-:`.

## Notes for maintainers

- The C# version has two tasks, `Analyze` and `IsFake`, and returns a tuple, which is a list of boxes here.
  `IsFake` takes the result of `Analyze` there, and a phone number here.
- Tasks 1, 2, 3, 6 and 7 are new.
