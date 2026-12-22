# Hints

## General

- The [Rank concept][concept-rank] shows how to use a verb on every row of a table.
- *Learning J* has a chapter about [rank][ref-learning-ranks].
- Write a verb for one line first, and then use it on many lines.

## 1. Make a board

- The [Tables concept][concept-tables] shows how to give a list the shape of a table.

## 2. Count the marks in each row

- Comparing works on every character of the table at once.
- After that, you need a total for each row, and not for each column.

## 3. Check one line

- All three characters are the same if each of them is equal to the first one.
- There is a second condition, because of the empty squares.

## 4. Check the rows

- The verb from the previous task expects a list.
- [Rank][ref-dict-rank] decides how large a piece of the table it gets.

## 5. Check the columns

- One verb turns the columns of a table into rows.

## 6. Find the diagonals

- `,` (ravel), from the [Tables concept][concept-tables], turns the board back into a list of 9 characters.
- In that list, which indexes are on each diagonal?
- A table of indexes gives a table of characters.

## 7. Check the whole board

- You can join all the lines that count into one table with 8 rows.
- Or you can join the results of the earlier tasks into one list.

## 8. Check a whole tournament

- Your verb from the previous task expects a table, so what rank does it need?

[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-rank]: https://www.jsoftware.com/help/dictionary/d600n.htm
[ref-learning-ranks]: https://www.jsoftware.com/help/learning/07.htm
