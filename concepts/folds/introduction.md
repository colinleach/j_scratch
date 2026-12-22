# Introduction

A *fold* goes through a list and keeps a *state*, which changes at each step.
The last state is the result.

You already know the simplest fold, `/` (insert): `+/ 1 2 3` adds up a list.
A `for.` loop from the [Loops concept][concept-loops] can do the same for any calculation.
J also has a family of conjunctions for folds, which can start with any value, show every step, and stop early.

## A single result

`F..` (fold single forward) goes from the first item to the last:

```j
   100 ] F.. + 1 2 3
106
```

- `100` on the left is the state at the beginning.
- `+` on the right of `F..` calculates the new state.
  Its `x` is the next *item*, and its `y` is the *state*.
- `]` on the left of `F..` is applied to the result.
  Here it changes nothing.

With a verb of your own, you can see which argument is which:

```j
   100 ] F.. {{ y - x }} 1 2 3
94
```

This takes 1, 2 and 3 away from 100, one after the other.

## All the results

`F:.` (fold multiple forward) keeps the state after every step:

```j
   100 ] F:. {{ y - x }} 1 2 3
99 97 94
```

A `.` in the middle means "only the last result", and a `:` means "all the results".

## Stopping early

`Z:` (end the fold) with `_2` on its left stops the fold if its right argument is `1`:

```j
spend=: dyad define
  _2 Z: x > y
  y - x
)
```

```j
   100 ] F.. spend 30 50 40 10
20
```

After 30 and 50, only 20 is left.
The next item, 40, is larger, so the fold stops there, and the last state is the result.

[concept-loops]: https://exercism.org/tracks/j/concepts/loops
