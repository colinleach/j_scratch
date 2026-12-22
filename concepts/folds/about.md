# About

The six [fold][nuvoc-fold] conjunctions repeat a verb that changes a *state*.
They are a recent addition to J, so the older books do not mention them.

In `x u F.. v y`:

- `x` is the first state;
- `y` has the items;
- `v` gets an item on its left and the state on its right, and returns the new state;
- `u` is applied to the state to get the result, and does not change the state itself.

## The six folds

| Fold  | Items              | Result            |
| ----- | ------------------ | ----------------- |
| `F..` | first to last      | the last one      |
| `F.:` | last to first      | the last one      |
| `F:.` | first to last      | one for each step |
| `F::` | last to first      | one for each step |
| `F.`  | none, no end       | the last one      |
| `F:`  | none, no end       | one for each step |

```j
   0 ] F:. + 1 2 3 4
1 3 6 10
   0 ] F:: + 1 2 3 4
4 7 9 10
```

The verb on the left can calculate something from each state, here its square:

```j
   0 *: F:. + 1 2 3 4
1 9 36 100
```

## Without a first state

If there is no left argument, the first item is the first state:

```j
   ] F.. + 1 2 3 4
10
   ] F:. + 1 2 3 4
3 6 10
```

The second result has only three numbers, because there are only three steps.

## Compared with insert and scan

`+/` and `+/\` are shorter, and very fast.
Use them whenever they are enough:

```j
   +/ 1 2 3 4
10
   +/\ 1 2 3 4
1 3 6 10
```

`/` puts the verb between the items and works from *right to left*, so the order is different for a verb such as `-`:

```j
   -/ 10 1 2
11
   ] F.. {{ y - x }} 10 1 2
7
```

The first is `10 - (1 - 2)`, and the second is `(10 - 1) - 2`.

Folds are better if

- the state is something else than an item, such as a table;
- you need a certain first state;
- the calculation can stop before the end.

## Stopping and skipping

[`Z:`][nuvoc-terminate] can be used inside `v` and `u`.
Its right argument is a test, and nothing happens if this is `0`.
If it is `1`, the left argument says what to do:

| Code | Effect inside `v`                                           |
| ---- | ----------------------------------------------------------- |
| `_2` | stop now, and forget this step                              |
| `_1` | forget this step, but go on with the next item              |
| `0`  | finish this step, but leave its result out, and go on       |
| `1`  | finish this step, and stop after it                         |

These verbs add up a list, and do something special for the item `3`:

```j
stop_before=: dyad define
  _2 Z: x = 3
  x + y
)

leave_out=: dyad define
  _1 Z: x = 3
  x + y
)

hide=: dyad define
  0 Z: x = 3
  x + y
)

stop_after=: dyad define
  1 Z: x = 3
  x + y
)
```

```j
   0 ] F:. stop_before 1 2 3 4 5
1 3
   0 ] F:. leave_out 1 2 3 4 5
1 3 7 12
   0 ] F:. hide 1 2 3 4 5
1 3 10 15
   0 ] F:. stop_after 1 2 3 4 5
1 3 6
```

With `leave_out`, the state is the same as if the `3` was not in the list.
With `hide`, it is added, but its result is not shown.

`_3 Z: n` raises a *fold limit* error after `n` steps, which is a protection against a fold that never ends.

## Folds without an end

`F.` and `F:` have no list of items, so `v` has only the state as its argument.
They repeat it until `Z:` stops them, and **without `Z:`, they never end**:

```j
double=: monad define
  _2 Z: y > 100
  2 * y
)
```

```j
   ] F: double 1
2 4 8 16 32 64 128
```

This is like a `while.` loop from the [Loops concept][concept-loops].
For a fixed number of steps, `^:` from the [Power concept][concept-power] is simpler.

[concept-loops]: https://exercism.org/tracks/j/concepts/loops
[concept-power]: https://exercism.org/tracks/j/concepts/power
[nuvoc-fold]: https://code.jsoftware.com/wiki/Vocabulary/fcap
[nuvoc-terminate]: https://code.jsoftware.com/wiki/Vocabulary/zcapco
