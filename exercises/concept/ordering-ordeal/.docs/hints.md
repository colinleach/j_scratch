# Hints

## General

- The [Sorting concept][concept-sorting] has four verbs to choose from: up or down, and with or without `~`.
- Decide each time whether you need the sorted items, or only their indexes.

## 1. Sort the quantities

- There is a verb that sorts [down][ref-dict-grade-down].

## 2. Pick the largest orders

- After sorting, the largest orders are all at one end of the list.
- The [Lists concept][concept-lists] shows how to take a number of items from there.

## 3. Find the production order

- This needs only the indexes, and not the quantities themselves.

## 4. Sort the customers

- One list can be sorted by another in a single step.

## 5. Tell the customers their place

- Look at the example in task 3: the result says which order is made first, second, and so on.
- Now you need the opposite: for order 0, order 1, and so on, where is it in that list?
- The answer is itself a grade: what do you get if you [grade][ref-dict-grade-up] that list?
- J counts from 0, but customers count from 1.

## 6. Restore the original order

- `y` says for each customer in `x` where that customer was at first.
- So which list do you want to sort, and by what?

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[ref-dict-grade-down]: https://www.jsoftware.com/help/dictionary/d432.htm
[ref-dict-grade-up]: https://www.jsoftware.com/help/dictionary/d422.htm
