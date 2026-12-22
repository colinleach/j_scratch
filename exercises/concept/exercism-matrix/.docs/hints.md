# Hints

## General

- The [Tables concept][concept-tables] shows how to make tables, and how to join them.
- The items of a table are its rows, so the verbs from the [Lists concept][concept-lists] work on whole rows.
- Use a verb from an earlier task where you can.

## 1. Define the left half of the logo

- A string can be given a [shape][ref-dict-shape], like any other list.
- The [Comparison concept][concept-comparison] shows how to get `1` and `0` from a comparison.

## 2. Make a mirror image

- It is easy to put the *rows* in the opposite order.
- [Transpose][ref-dict-transpose] turns columns into rows, and rows into columns.

## 3. Complete the logo

- One verb puts two tables [side by side][ref-dict-stitch].

## 4. Make the logo frown

- The result has three parts: the rows above the mouth, the mouth, and the rows below it.
- A list of indexes picks several rows at once.

## 5. Count the dots in each column

- First find the total of each column, as a list.
- To multiply this list with every row, you need a table of the same shape as the argument, in which every row is that list.
- What does `$` do if there are too few items to fill the table?

## 6. Make a sticker wall

- Start with the two halves, each with two stickers side by side.
- One verb adds rows at the bottom of a table, and it can fill a whole row with a single number.

## 7. Render the image

- Every number has to become `0` or `1` first.
- A table of numbers can pick characters from a string.

[concept-comparison]: https://exercism.org/tracks/j/concepts/comparison
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-shape]: https://www.jsoftware.com/help/dictionary/d210.htm
[ref-dict-stitch]: https://www.jsoftware.com/help/dictionary/d321.htm
[ref-dict-transpose]: https://www.jsoftware.com/help/dictionary/d232.htm
