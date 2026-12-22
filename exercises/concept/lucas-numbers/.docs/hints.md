# Hints

## General

- The [Power concept][concept-power] shows how to use a verb many times.
- Try your verb for one step alone, before you repeat it.

## 1. Take one step

- The result is a list of two numbers, and one of them is already in `y`.

## 2. Find one Lucas number

- Start with the first pair, and take as many steps as the index says.
- Which of the two numbers do you need at the end?

## 3. Generate the sequence

- This time, the state can be the whole list so far.
- Do not use a list of times here, but a single number.
- Write a verb that adds one number at the end of a list, and [repeat][ref-dict-power] it.
- Think about the smallest arguments: how many numbers are there before the first step?

## 4. Look at the ratios

- Remember that J works from right to left.

## 5. List the ratios

- `^:` accepts a list of numbers, and returns a result for each.
- The first ratio is the result after zero steps.

## 6. Find the final ratio

- There is a special number of times that means "until nothing changes".
- If the tests run out of time, the result never stops changing.
  Check your verb from task 4 first.

## 7. Take a step only if there is room

- The result of a comparison is `0` or `1`.
- Which of the two new numbers is the one to check?

## 8. Find the largest number within a limit

- The verb from the previous task stops changing its result when there is no more room.
- The limit stays the same for every step.

[concept-power]: https://exercism.org/tracks/j/concepts/power
[ref-dict-power]: https://www.jsoftware.com/help/dictionary/d202n.htm
