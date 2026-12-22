# About

Other languages filter a list with a function that is called for each item.
In J, you first make a list of `0` and `1` for all the items at once, which is called a *mask*, and then use the mask to choose.

## Copy

With two arguments, [`#` (copy)][ref-dict-copy] keeps the items that have a `1` in the mask:

```j
   queue=: 12 7 30 9
   (queue > 8) # queue
12 30 9
```

The name comes from a more general use.
The numbers on the left say *how many copies* of each item to make, so `0` leaves an item out, and `2` repeats it:

```j
   1 0 2 3 # queue
12 30 30 9 9 9
   2 # queue
12 12 7 7 30 30 9 9
```

The two lists have to be of the same length, unless the left argument is an atom:

```j
   1 0 # queue
|length error, executing dyad #
|x is a list of 2 values but y has 4 items
|   1 0    #queue
```

The mask can come from another list, as long as the lists go together:

```j
   ages=: 25 17 40 12
   (ages >: 18) # queue
12 30
```

Conditions are combined with `*.`, `+.` and `-.`, from the [Booleans concept][concept-booleans]:

```j
   ((queue > 8) *. ages >: 18) # queue
12 30
```

## Member

[`e.` (member)][ref-dict-member] asks whether each item on the left is in the list on the right:

```j
   7 8 9 e. queue
1 0 1
```

The result has the shape of the left argument, whatever the length of the right one.
That makes it a mask for the left argument, which finds the items that two lists have in common:

```j
   wanted=: 7 8 9
   (wanted e. queue) # wanted
7 9
   (-. wanted e. queue) # wanted
8
```

## Index of

[`i.` (index of)][ref-dict-index-of] gives the index of the first match, and [`i:` (index of last)][ref-dict-index-of-last] that of the last one:

```j
   3 1 4 1 5 i. 1
1
   3 1 4 1 5 i: 1
3
```

The list is the left argument here, but the right argument of `e.`.

The right argument can be a list, and there is a result for each of its items:

```j
   queue i. 9 12 8
3 0 4
```

A value that is not found gives the length of the list, not `_1` as in JavaScript's `indexOf`, or an error as in Python's `index`.
That is useful, because you can add one extra item for "not found" to a second list, and look the answers up in it:

```j
   prices=: 5 6 7 8
   (queue i. 9 12 8) { prices , 0
8 5 0
```

`i.` with one argument is a different verb, which the [Ranges concept][concept-ranges] covers.

## Indices

[`I.` (indices)][ref-dict-indices] gives the index of every `1` in a mask:

```j
   I. 0 1 0 1 1
1 3 4
```

If you need the items themselves, copy is simpler: `mask # list` gives the same as `(I. mask) { list`.

## Nothing found

If the mask has no `1`, the result is an empty list, which J shows as a blank line:

```j
   (queue > 100) # queue

   # (queue > 100) # queue
0
```

To ask whether there is anything at all, look at the mask instead of the result, or at the tally:

```j
   1 e. queue > 100
0
   0 < # (queue > 100) # queue
0
```

In J code, you may also see `*@# list`, which is `1` if the list has any items.
It is a *tacit* verb, a style that the [Composition concept][concept-composition] introduces.

Be careful with the first item of an empty list of numbers: `{.` gives `0`, not an error.

```j
   {. (queue > 100) # queue
0
```

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-composition]: https://exercism.org/tracks/j/concepts/composition
[concept-ranges]: https://exercism.org/tracks/j/concepts/ranges
[ref-dict-copy]: https://www.jsoftware.com/help/dictionary/d400.htm
[ref-dict-index-of]: https://www.jsoftware.com/help/dictionary/didot.htm
[ref-dict-index-of-last]: https://www.jsoftware.com/help/dictionary/dico.htm
[ref-dict-indices]: https://www.jsoftware.com/help/dictionary/dicapdot.htm
[ref-dict-member]: https://www.jsoftware.com/help/dictionary/dedot.htm
