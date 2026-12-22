# Hints

## General

- The [Insert and Scan concept][concept-insert-and-scan] introduces two adverbs, and every task needs at least one of them.
- An adverb comes directly after a verb.
- There is no need for a loop.

## 1. Find the total number of birds

- Think of the sentence with a verb between every two items.
  The adverb [insert][ref-dict-insert] writes it for you.

## 2. Find the total for the first days

- The [Lists concept][concept-lists] has a verb that takes a number of items from the start of a list.

## 3. Find the count of the busiest day

- Which verb gives the larger of two numbers?

## 4. Check if there was a day without birds

- First make a list that has `1` for each day without birds.
- The [Comparison concept][concept-comparison] shows how to do that.
- Then ask if any of its items is `1`.

## 5. Count the busy days

- Start with a comparison again.
- The number of ones in a list of `0` and `1` is the same as its total.

## 6. Check if every day was busy

- This is like the previous task, but ask if all the items are `1`.

## 7. Keep a running total

- You need a total for the first day, for the first two days, for the first three days, and so on.
- The adverb [prefix][ref-dict-prefix] does this for any verb.

## 8. Follow the record

- This is like the previous task, but with the verb from task 3.

[concept-comparison]: https://exercism.org/tracks/j/concepts/comparison
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[ref-dict-insert]: https://www.jsoftware.com/help/dictionary/d420.htm
[ref-dict-prefix]: https://www.jsoftware.com/help/dictionary/d430.htm
