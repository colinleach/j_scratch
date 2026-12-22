# Hints

## General

- The [Loops concept][concept-loops] shows how to repeat sentences.
- *J for C Programmers* has a chapter about [control structures][ref-jforc-control].

## 1. Find the interest rate

- The [Conditionals concept][concept-conditionals] shows how to choose between several cases.
- Check the balances at the limits, such as 1000.

## 2. Calculate the interest

- A percent is one part of a hundred.

## 3. Find the balance after one year

- The verb from the previous task gives you the amount to add, which may be negative.

## 4. Find the number of years

- You do not know the number of steps at the start, so which kind of loop fits?
- Two values change in every step: the balance, and the number of years.
- If the tests run out of time, your loop does not end.
  Check that the balance really grows, which also depends on your verb from task 3.

## 5. List the balances

- This time you know the number of steps.
- Start with an empty list, and add one balance in each step.

## 6. Count the deposits

- Go through the list, and keep a running balance.
- When you have enough, you can leave the verb at once.
- The [`for.`][ref-dict-for] loop also gives you the position of the item, which starts at zero.

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
[concept-loops]: https://exercism.org/tracks/j/concepts/loops
[ref-dict-for]: https://www.jsoftware.com/help/dictionary/cfor.htm
[ref-jforc-control]: https://www.jsoftware.com/help/jforc/control_structures.htm
