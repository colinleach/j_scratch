# Hints

## General

- The [Dates and Times concept][concept-dates-times] shows how to read dates, and how to calculate with them.
- Keep the line with `require 'dates'` at the top of your solution.
- The verbs for dates need exactly three numbers, but an appointment has five.

## 1. Read an appointment

- The string always has the same form, so you know which characters belong to the date.
- The `:` is not part of a number, so read the hour and the minute separately.
- The [Formatting concept][concept-formatting] shows how to read a number from a string.

## 2. Check if an appointment has passed

- Lists cannot be compared as a whole with `<`, but day numbers can.
- [`6!:0`][ref-dict-time] tells you what day it is.

## 3. Check if an appointment is in the afternoon

- You only need one of the five numbers.

## 4. Check if the salon is open

- Which number stands for Sunday?

## 5. Postpone an appointment

- Do not try to do this with months and years, but count the days.
- The time stays the same, so put it back at the end.

## 6. Describe an appointment

- Take the appointment apart first, and give names to the parts.
- The [Formatting concept][concept-formatting] shows how to put zeros in front of a number.

## 7. Find the anniversary

- Only the year changes.

[concept-dates-times]: https://exercism.org/tracks/j/concepts/dates-times
[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[ref-dict-time]: https://www.jsoftware.com/help/dictionary/dx006.htm
