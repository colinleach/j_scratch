# Hints

## General

- The [Agenda concept][concept-agenda] shows how to choose one of several verbs.
- *Learning J* has a chapter about [gerunds][ref-learning-gerunds].

## 1. Find the operation

- Keep the three operations in one string.
- What does the verb for finding a position return, if there is nothing to find?

## 2. Calculate the result

- Make a [gerund][ref-dict-tie] with one verb for each operation, in the right order.
- In J, division is not written with a slash.
- The chosen verb needs a number on each side, so take the two numbers out of the list.

## 3. Show the calculation

- There are three numbers in the string, and each has to be formatted, as in the [Formatting concept][concept-formatting].

## 4. Compare two numbers

- You need an index from 0 to 2, and one comparison is not enough for that.
- A gerund cannot hold strings, but there is a way to make a verb from a string.

## 5. Find the problem

- The two problems cannot happen at the same time, so you can calculate a number for each, and add them.
- An answer of `0` or `1` can be multiplied by 2.

## 6. Put it all together

- The previous task already returns an index.
- One verb of the gerund is the one from task 3, and the other two always return the same string.

[concept-agenda]: https://exercism.org/tracks/j/concepts/agenda
[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[ref-dict-tie]: https://www.jsoftware.com/help/dictionary/d610.htm
[ref-learning-gerunds]: https://www.jsoftware.com/help/learning/14.htm
