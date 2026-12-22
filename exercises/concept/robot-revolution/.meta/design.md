# Design

## Goal

Teach the `matrix-algebra` concept: multiplying, inverting and dividing by matrices.

## Learning objectives

- Make an identity matrix (task 1).
- Use the matrix product, and see that its order matters (tasks 2 and 3).
- Undo a multiplication, and solve equations, with `%.` (tasks 4 and 5).
- Use the determinant (task 6).
- Compare matrices as a whole with `-:` (task 7).

## Out of scope

- Least squares, and `.` with other verbs, which `about.md` covers.
- Sines and cosines: the rotation matrices are given.

## Concepts

- `matrix-algebra`: `+/ . *`, `-/ . *`, `=/~ i. n`, `%.` and `-:`.

## Prerequisites

- `tables`: `$` and `|:`.

## Notes for maintainers

- The Julia exercise makes unit vectors, builds a rotation matrix from an angle, and moves the robot by a vector.
  Those tasks need trigonometry and rank, which are not up the prerequisite chain, so only its story and `turn_robot` are left.
- The results of tasks 4 and 5 can have tiny errors, so the tests use a verb of their own, `is_close`.
- The matrices in task 7 are chosen so that there are no such errors, and `-:` is enough.
