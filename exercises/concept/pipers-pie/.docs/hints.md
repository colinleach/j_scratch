# Hints

## General

- The [Recursion concept][concept-recursion] shows how a verb can call itself.
- Decide on the base case first: for which argument do you know the result without any calculation?
- If you get a stack error, the calls never reach the base case.

## 1. Calculate a factorial

- How can you get the factorial of 4, if you already know the factorial of 3?

## 2. Calculate a double factorial

- The calls go down in larger steps than in the first task.
- Where do they end for an odd number, and where for an even one?
  Your base case has to stop both.

## 3. Calculate one part of the formula

- The first two verbs do all the work.
- Check where you need parentheses, since J works from right to left.

## 4. Calculate π

- The sum up to part 3 is part 3, plus the sum up to part 2.
- A verb that calculates only the sum is helpful.
  Multiply its result by 2 at the end, and not in every step.

## 5. Find the largest pie

- The list must not be empty, so the base case is a list of a different length.
- `>.` between two numbers returns the larger one of them.

[concept-recursion]: https://exercism.org/tracks/j/concepts/recursion
