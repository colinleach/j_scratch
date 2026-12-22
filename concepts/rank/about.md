# About

*Rank* is the idea that takes the place of most loops in J.
A verb says how large a piece it wants to work on, and J cuts up the argument, uses the verb on every piece, and puts the results together.

## The rank of a noun

The rank of a noun is the number of its dimensions: 0 for an atom, 1 for a list, 2 for a table.
It is the length of the shape:

```j
   seats=: i. 2 4
   $ seats
2 4
   # $ seats
2
```

## The rank of a verb

[`"` (rank)][ref-dict-rank] is a *conjunction*, a symbol that takes two arguments and makes a verb from them.
On its left is a verb, and on its right the rank that the verb should have:

```j
   +/"1 seats
6 22
   |."1 seats
3 2 1 0
7 6 5 4
```

A verb of rank `r` gets pieces of rank `r`, called *cells*.
The cells of rank 1 in a table are its rows, and the cells of rank 0 its atoms.

The dimensions that are left over are the *frame*.
The shape of the result is the frame, followed by the shape of what the verb returns for each cell:

```j
   pile=: i. 3 2 4
   $ +/"1 pile
3 2
   $ |."1 pile
3 2 4
   $ +/"2 pile
3 4
```

## Built-in ranks

Every verb has a rank, even without `"`, and `b. 0` shows it.
There are three numbers: the rank with one argument, and then the ranks for the left and the right argument.

```j
   + b. 0
0 0 0
   +/ b. 0
_ _ _
   |. b. 0
_ 1 _
```

`+` has rank 0, so it works on single numbers.
That is why arithmetic on lists and tables needs no loop.

`_`, infinity, means "everything at once".
`+/` and `|.` take the whole argument, and then work on its *items*, which are the cells one dimension below: the atoms of a list, or the rows of a table.

Verbs that you define with `monad define`, `dyad define` or `{{ }}` have infinite rank as well.
If such a verb is written for a list, give it rank 1.
You can do that at once when you define it:

```j
range_size=: {{ (>./ y) - <./ y }}"1
```

```j
   range_size seats
3 3
   range_size 3 9 4
6
```

A rank larger than the argument has is not a problem: the verb then gets the whole argument.

## Two arguments

With two arguments, there can be two ranks after the `"`, for the left and for the right one.
J pairs the cells of one side with the cells of the other.

The frames have to agree, which means that one of them has to be the start of the other.
In the simplest cases, one side has only one cell, which is used every time:

```j
   10 20 30 40 +"1 seats
10 21 32 43
14 25 36 47
```

Without the rank, this is a *length error*, as the [Tables concept][concept-tables] explains.
With it, the list goes with each row.

Here every atom on the left goes with one row on the right:

```j
   8 9 ,"0 1 seats
8 0 1 2 3
9 4 5 6 7
```

And here every atom goes with the whole list:

```j
   8 9 ,"0 1 (1 2 3)
8 1 2 3
9 1 2 3
```

The parentheses keep the list away from the rank, since `"0 1 1 2 3` would take all the numbers as the rank.

A single number after `"` counts for both sides.
`"0` is useful with [outer products][concept-outer-product], to make your own verb work on single numbers.

## Which columns?

There are two ways to work on columns.
You can transpose the table and use `"1`, or use a verb on the items, which works on all the columns at once:

```j
   >./"1 |: seats
4 5 6 7
   >./ seats
4 5 6 7
```

The second way is shorter and faster, where it exists.

## Results of different shapes

If the results for the cells have different lengths, J fills up the shorter ones:

```j
   i."0 (1 2 3)
0 0 0
0 1 0
0 1 2
```

If that is not what you want, put each result in a box, as in the [Boxes concept][concept-boxes].

## Negative ranks

A negative rank counts from the other side: `"_1` means "one dimension less than the argument has", which is the items.

```j
   #"_1 pile
2 2 2
```

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-outer-product]: https://exercism.org/tracks/j/concepts/outer-product
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-rank]: https://www.jsoftware.com/help/dictionary/d600n.htm
