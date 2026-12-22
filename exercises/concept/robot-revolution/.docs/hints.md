# Hints

## General

- The [Matrix Algebra concept][concept-matrix-algebra] shows how to multiply and to divide matrices.
- Give the matrix product a name at the top of your solution, since you will need it several times.

## 1. Start without a turn

- Compare a list of numbers with itself.

## 2. Turn the robot

- This is not `*`, which would multiply number by number.

## 3. Combine two movements

- Read again which argument is the first movement, and where the second one belongs.

## 4. Undo a movement

- Which matrix undoes the effect of another one?
- There is also a way to [divide by a matrix][ref-dict-matrix-divide].

## 5. Reach a goal

- The motor matrix, multiplied by the times, gives the goal.
  You know the matrix and the goal.

## 6. Check the motors

- The determinant is a single number, so you only need to compare it.

## 7. Check the shape

- The [Tables concept][concept-tables] shows how to transpose a table.
- The result has to be one `0` or `1`, and not a table of them.

[concept-matrix-algebra]: https://exercism.org/tracks/j/concepts/matrix-algebra
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-matrix-divide]: https://www.jsoftware.com/help/dictionary/d131.htm
