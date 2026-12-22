# Introduction

## Amend

### Changing an item

`}` (amend) gives a copy of a [list][concept-lists] with some items changed.
The new value goes on the left, the index before the `}`, and the list on the right:

```j
   queue=: 12 7 30 9
   100 (2}) queue
12 7 100 9
```

Read it as "100 at index 2 of `queue`".
The index can also be negative, to count from the end:

```j
   100 (_1}) queue
12 7 30 100
```

Keep the parentheses around the index and the `}`.
Without them, J would read `100 2` as a list.

Like other verbs, amend does not change the original list:

```j
   queue
12 7 30 9
```

### Changing several items

With a list of indexes, the new value goes into each of these places.
With a list of values too, the first value goes to the first index, and so on:

```j
   0 (0 3}) queue
0 7 30 0
   1 2 (0 3}) queue
1 7 30 2
```

The index can be calculated.
Here, every number below 10 becomes 10, with the help of `I.` from the [Filtering concept][concept-filtering]:

```j
   10 ((I. queue < 10)}) queue
12 10 30 10
```

### Local names

A definition can have several lines.
`=.` gives a name to a value inside a definition, and the name is forgotten when the verb has finished:

```j
range_size=: monad define
  largest=. >./ y
  smallest=. <./ y
  largest - smallest
)
```

```j
   range_size queue
23
```

Use `=.` inside definitions, and `=:` outside them.

### More than two arguments

A verb has at most two arguments, `x` and `y`.
To pass more values, put them into a list.
Several names in quotes, separated by spaces, then give each item its own name:

```j
between=: dyad define
  'low high'=. x
  (y >: low) *. y <: high
)
```

```j
   10 20 between 12
1
```

The number of names has to be the same as the number of items.

[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
