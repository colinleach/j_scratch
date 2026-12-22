# Design

## Goal

Teach the `objects` concept: a class whose objects remember their own values.

## Learning objectives

- Give a new object its values in `create` (task 1).
- Change the values of an object with `=:` (task 2).
- Use the values of an object in its verbs (tasks 2 to 5).
- Make, use and destroy an object in an ordinary verb (task 6).

## Out of scope

- Inheritance with `coinsert`, paths, and lists of objects, which `about.md` covers.
- Changing a value from outside the object.

## Concepts

- `objects`: `coclass`, `cocurrent`, `create`, `conew`, `codestroy`, and names with `__`.

## Prerequisites

- `conditionals`: `if.` and `=.`.
- `formatting`: `":`.

## Notes for maintainers

- The stub has `coclass 'car'`, `destroy` and `cocurrent 'base'` already, because they are the same for every solution, and without them the tests cannot find the class.
- The test runner loads the tests in a locale of its own, which does not have `base` in its path.
  So `test.ijs` has `coinsert 'base'` after the `load`, or it could not find `test_drive`.
- `CanFinish` in the Go version always starts with a full battery.
- `test_drive` is new.
