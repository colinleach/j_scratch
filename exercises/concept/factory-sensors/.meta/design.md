# Design

## Goal

Teach the `errors` concept: raising errors, and catching them.

## Learning objectives

- Raise an error of a certain kind, with a message (tasks 1, 2 and 5).
- Tell two problems apart by the kind of error (task 2).
- Catch an error (tasks 3 to 5).
- Find out which error it was (task 4).
- Replace one error by another (task 5).

## Out of scope

- `assert.` and `assert`: the first is taught, but no task needs it.
- `throw.`, `::` and raising an error again, which `about.md` covers.
- Numbers in the messages, since `formatting` is not a prerequisite.

## Concepts

- `errors`: error messages, `13!:8`, `assert.`, `try.`, `catch.` and `13!:11`.

## Prerequisites

- `conditionals`: `if.` and `return.`.
- `strings`: the messages.

## Notes for maintainers

- Julia has a type for each kind of error, and here the numbers do the same.
  The custom `MachineError` becomes a limit error, because the test runner knows only the kinds that J knows.
- No task asks for an *assertion failure*: a test for it could not fail, since `assert 0` at its end raises the same error.
- The log messages become return values, and those with a number in them are shorter.
- The runner compares only the kind of the error, and not the message.
- The stub raises error 11, *nonce error*, and not 21 as in the other exercises, since a test in task 2 expects a value error.
