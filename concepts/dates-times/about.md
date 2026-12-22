# About

A date is a list of three numbers, and with a time, it is a list of six.
They go from the largest unit to the smallest, so that a [table][concept-tables] of dates can be [sorted][concept-sorting] without any changes.
Here, `3 3 $` makes a table with three rows, and `/:~` sorts them:

```j
   require 'dates'
   /:~ 3 3 $ 2026 12 25 2024 2 29 2026 1 6
2024  2 29
2026  1  6
2026 12 25
```

## The current time

```text
   6!:0 ''
2026 12 22 15 4 41.8455
   6!:0 'YYYY-MM-DD hh:mm:ss'
2026-12-22 15:04:41
```

[`6!:0`][ref-dict-time] uses the local time of the computer, which is not always yours: on a server, it is often UTC.
With a string as the argument, it fills in the current time.

## Day numbers

`todayno` counts the days from January 1, 1800, which has the number 0.
Earlier dates also get the number 0, without an error, so the verbs in this concept are wrong for them.
It works for a whole table of dates as well:

```j
   todayno 1800 1 1
0
   todayno 2 3 $ 2026 12 25 2024 2 29
82903 81873
   todate 1 2 + todayno 2024 2 28
2024 2 29
2024 3  1
```

The length of every month and the leap years are taken into account:

```j
   (todayno 2024 3 1) - todayno 2024 2 1
29
```

## Reading a date

```j
   getdate '25/07/2026'
2026 7 25
   1 getdate '07/25/2026'
2026 7 25
   getdate '25 July 2026'
2026 7 25
   $ getdate 'tomorrow'
0
```

With the wrong order, `getdate '07/25/2026'` gives an empty list, because there is no month 25.
But `07/08/2026` is read without an error, as another day.

## Checking a date

`todayno` does not notice a date that does not exist, and silently calculates another one:

```j
   todate todayno 2023 2 30
2023 3 2
```

`valdate` checks a date first:

```j
   valdate 2023 2 29
0
   valdate 2024 2 29
1
```

## Dates and times

`tsrep` turns a list of six numbers into a single number of *milliseconds*, and with a `1` on the left, it goes back.
Use it to calculate with times, as `todayno` does for dates:

```j
   start=: 2026 12 31 23 30 0
   1 tsrep (tsrep start) + 45 * 60 * 1000
2027 1 1 0 15 0
```

`tsdiff` gives the difference between two dates in years, with the later one on the left:

```j
   2027 7 1 tsdiff 2026 1 1
1.5
```

It counts every month as a twelfth of a year, and every other day as 1/365, so the result is not exact.

## Showing a date

```j
   isotimestamp 2026 3 29 15 4 5
2026-03-29 15:04:05.000
   timestamp 2026 3 29 15 4 5
29 Mar 2026 15:04:05
```

`isotimestamp` uses the international standard [ISO 8601][wiki-iso], with a space instead of the `T`.
Such strings are in the right order when they are sorted as text.

For any other form, put the string together yourself, as in the [Formatting concept][concept-formatting].

## Weeks

```j
   weekday 2026 12 25
5
   weeknumber 2027 1 1
2026 53
```

- `weekday` starts with `0` for Sunday.
  In ISO 8601, Sunday is `7`, and in Python's `date.weekday()`, Monday is `0`.
- `weeknumber` returns the year and the number of the week.
  Here, January 1 still belongs to the last week of the year before.

## Measuring time

`6!:2` runs a sentence, given as a string, and returns the time that it needed, in seconds.
`6!:3` waits for a number of seconds.

## Time zones

The script knows nothing about time zones or daylight saving time.
Keep times in UTC if they come from different places.

[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-time]: https://www.jsoftware.com/help/dictionary/dx006.htm
[wiki-iso]: https://en.wikipedia.org/wiki/ISO_8601
