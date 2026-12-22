# Hints

## General

- The [Rational Numbers concept][concept-rational-numbers] shows how to calculate with fractions.
- `datatype` shows the kind of a number: *rational* and *extended* numbers are exact, and *floating* numbers are not.

## 1. Calculate the exact probabilities

- One of the lists has to be [exact][ref-dict-exact] before the division.
- J works from right to left, so check where you need parentheses.

## 2. Calculate the ordinary probabilities

- J does this if you do not ask for anything special.

## 3. Find the exact mean

- If you start with the result of the first task, everything after it stays exact.
- The [Insert and Scan concept][concept-insert-and-scan] shows how to add up a list.

## 4. Find the exact chance for all of them

- The same idea as for a total works with multiplication.

## 5. Count the possible results

- For 3 dice, the result is `6 * 6 * 6`.
- Which of the two numbers has to be exact before you calculate?
- The result should be an *extended* number.
  If it is *rational*, you made it exact only after calculating.

## 6. Write a report

- The verb that makes numbers exact can also go the other way, with a left argument.

[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-rational-numbers]: https://exercism.org/tracks/j/concepts/rational-numbers
[ref-dict-exact]: https://www.jsoftware.com/help/dictionary/dxco.htm
