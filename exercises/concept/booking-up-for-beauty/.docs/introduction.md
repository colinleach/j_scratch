# Introduction

## Dates and Times

J has no special kind of value for dates.
A date is simply a list of three numbers: the year, the month and the day.
The verbs for dates come from a script in the standard library, which you load first:

```j
   require 'dates'
```

### The current time

`6!:0 ''` returns the current date and time as a list of six numbers: the year, the month, the day, the hour, the minute and the second.

```text
   6!:0 ''
2026 12 22 15 4 41.8455
```

`3 {. 6!:0 ''` is the date of today.

### Reading a date

`getdate` reads a date from a string.
In the United States, the month comes first, and for such a date, write a `1` on the left:

```j
   1 getdate '07/08/2026'
2026 7 8
```

Without the `1`, the first number is the day, as in most of Europe:

```j
   getdate '07/08/2026'
2026 8 7
```

If the string is not a date, the result is an empty list.

### Calculating with dates

Months and years do not all have the same length, so it is hard to calculate with them.
`todayno` turns a date into a *day number*, which counts the days from the beginning of the year 1800.
`todate` turns it into a date again:

```j
   todayno 2026 12 25
82903
   todate 82902
2026 12 24
```

Between the two, you can use ordinary arithmetic:

```j
   (todayno 2026 12 25) - todayno 2026 11 30
25
   todate 10 + todayno 2026 12 25
2027 1 4
```

There are 25 days between these dates, and ten days after December 25 is January 4.

A later date has a larger day number, so day numbers can also be compared with `<` and `>`.

### Days of the week

`weekday` returns a number from `0` for Sunday to `6` for Saturday:

```j
   weekday 2026 12 25
5
```

This is a Friday.

All these verbs need a date with exactly three numbers.
If there is a time as well, take the first three with `{.`.
Otherwise, you get a *length error*.
