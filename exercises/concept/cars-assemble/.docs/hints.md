# Hints

## General

- The [Conditionals concept][concept-conditionals] shows how to use `if.`.
- *Learning J* has a chapter about [explicit verbs][ref-learning-explicit], with a section about control structures.

## 1. Find the success rate

- J uses the first test that is true, so the order of the tests can make them shorter.
- Check the speeds at both ends of each row in the table.

## 2. Calculate the production per hour

- Multiply the cars for this speed by the success rate.

## 3. Calculate the cars per minute

- An hour has 60 minutes.
- The [Numbers concept][concept-numbers] has a verb that rounds down.

## 4. Keep the speed in its limits

- There are three cases, and in one of them the result is the argument itself.

## 5. Use the last reading

- Look at the special case first, and leave the verb early.
- The [Lists concept][concept-lists] shows how to count items, and how to get the last one.
- The verbs from the earlier tasks do the rest.

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-numbers]: https://exercism.org/tracks/j/concepts/numbers
[ref-learning-explicit]: https://www.jsoftware.com/help/learning/12.htm
