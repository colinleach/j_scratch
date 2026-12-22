# Design

## Goal

Teach the `dates-times` concept: dates as lists of numbers, and calculating with day numbers.

## Learning objectives

- Read a date from a string with `getdate` (task 1).
- Get the current time with `6!:0` (tasks 2 and 7).
- Compare dates, and add days, with `todayno` and `todate` (tasks 2 and 5).
- Use `weekday` (tasks 4 and 6).

## Out of scope

- `tsrep`, `tsdiff`, `valdate`, `isotimestamp` and week numbers, which `about.md` covers.
- Seconds and time zones.

## Concepts

- `dates-times`: the `dates` script, `getdate`, `todayno`, `todate`, `weekday` and `6!:0`.

## Prerequisites

- `formatting`: numbers in strings, zeros in front of them, and reading numbers.
- `comparison` and `booleans`, through `formatting`.

## Notes for maintainers

- The stub has `day_name` and `month_name`, because a list of names needs boxes, which are not a prerequisite.
- In Julia, an appointment has seconds, and `has_passed` looks at the time as well.
  Here it compares only the days, since comparing times needs `tsrep`.
- The tests of tasks 2 and 7 use the current date.
  They could fail if midnight comes between the test and the solution, which is very unlikely.
- `is_open` and `postpone` are new.
