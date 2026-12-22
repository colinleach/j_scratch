# Introduction

This concept builds on the [Insert and Scan][concept-insert-and-scan] and [Loops][concept-loops] concepts, so read those first.

A *fold* goes through a list and keeps a *state*, which changes at each step.
The last state is the result.

You already know the simplest fold, `/` (insert): `+/ 1 2 3` adds up a list.
A `for.` loop from the [Loops concept][concept-loops] can do the same for any calculation.
J also has a family of conjunctions for folds.
A *conjunction* takes a verb on each side, and makes a new verb.
These can start with any value, show every step, and stop early.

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
  It is a verb that returns its argument unchanged.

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
The last character is the direction: `.` is forward, and `:` is backward.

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

If the fold stops at the *first* item, there is no state yet, and you get an error, and not the `100`:

```j
   100 ] F.. spend 200 1
|no result, executing dyad ]F..spend
|a fold did not execute anything that could contribute to the result
|   100    ]F..spend 200 1
```

[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-loops]: https://exercism.org/tracks/j/concepts/loops
