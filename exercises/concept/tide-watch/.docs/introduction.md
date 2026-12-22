# Introduction

## Infixes

You know `\` (prefix) from the [Insert and Scan concept][concept-insert-and-scan], where `+/\ y` gives a running total.
With a number on the left, `\` is *infix*: it uses a verb on every group of that many neighbors.

```j
   prices=: 5 8 6 9 7
   2 +/\ prices
13 14 15 16
   3 >./\ prices
8 9 9
```

In the first example, the groups are `5 8`, `8 6`, `6 9` and `9 7`.
The number on the left is the length of the groups, which are often called *windows*.
There is one result for each window, so the result is shorter than the list.

### Seeing the windows

`]` is a verb that returns its argument unchanged.
With `\`, it shows the windows, as the rows of a [table][concept-tables]:

```j
   3 ]\ prices
5 8 6
8 6 9
6 9 7
```

If something goes wrong, look at the windows first.

### Differences

With `-/`, you get the difference between neighbors.
Take care with the direction: it is the *earlier* item minus the later one.

```j
   2 -/\ prices
_3 2 _3 2
```

To turn it round, change the sign of the result.

Comparisons are useful in the same way:

```j
   2 </\ prices
1 0 1 0
```

Here, `1` means that the price went up.

### Your own verbs

The verb before `\` gets each window as a list, so you can also use a verb of your own:

```j
range_size=: monad define
  (>./ y) - <./ y
)
```

```j
   3 range_size\ prices
3 3 3
```

### Blocks

With a negative number on the left, the groups do not overlap:

```j
   _2 ]\ 1 2 3 4 5 6
1 2
3 4
5 6
   _2 +/\ 1 2 3 4 5 6
3 7 11
```

If there are not enough items for the last block, it is shorter.
`]\` then fills up the last row with zeros, but a verb such as `+/` gets only the items that are really there:

```j
   _2 ]\ 1 2 3
1 2
3 0
   _2 >./\ _1 _2 _3
_1 _3
```

[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
