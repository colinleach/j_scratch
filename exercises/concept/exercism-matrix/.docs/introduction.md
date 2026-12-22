# Introduction

## Tables

A *table* has rows and columns.
`$` (reshape) makes one from a list, with the number of rows and the number of columns on the left:

```j
   2 3 $ 5 1 4 2 8 6
5 1 4
2 8 6
   2 3 $ 'abcdef'
abc
def
```

If there are too few items, `$` starts again from the first one, so `2 3 $ 0` is a table of zeros.

With one argument, `$` gives the *shape*, which is a list of the number of rows and the number of columns:

```j
   seats=: i. 2 4
   seats
0 1 2 3
4 5 6 7
   $ seats
2 4
```

As you see, `i.` with a list makes a table directly.

### Rows are items

The items of a table are its rows.
So all the verbs for [lists][concept-lists] work on whole rows:

```j
   # seats
2
   1 { seats
4 5 6 7
   |. seats
4 5 6 7
0 1 2 3
```

With a list of indexes, `{` picks several rows, in the order of the indexes.

`+/` puts a `+` between the rows, so it gives the total of each column:

```j
   +/ seats
4 6 8 10
```

`,` adds rows at the bottom, or another table with the same number of columns.
An atom is repeated to fill a whole row:

```j
   seats , 9 9 9 9
0 1 2 3
4 5 6 7
9 9 9 9
   seats , 0
0 1 2 3
4 5 6 7
0 0 0 0
```

`,.` (stitch) puts two tables with the same number of rows side by side:

```j
   (2 2 $ 0) ,. seats
0 0 0 1 2 3
0 0 4 5 6 7
```

### Columns

`|:` (transpose) turns rows into columns, and columns into rows:

```j
   |: seats
0 4
1 5
2 6
3 7
```

To do something to the columns, transpose the table, work on the rows, and transpose it back.

### Every atom

Arithmetic and comparisons work on every number of a table:

```j
   10 * seats
 0 10 20 30
40 50 60 70
   seats > 4
0 0 0 0
0 1 1 1
```

Two tables of the same shape go together number by number.

With a list and a table, each item of the list goes with a whole *row*, and not with a column:

```j
   10 100 * seats
  0  10  20  30
400 500 600 700
```

If there are not as many items as rows, you get a *length error*.
To give each item its own column, first make a table of the list with `$`, so that every row is that list:

```j
   seats * 2 4 $ 0 1 10 100
0 1 20 300
0 5 60 700
```

`,` with one argument is called *ravel*.
It makes a list of all the numbers, row by row:

```j
   , seats
0 1 2 3 4 5 6 7
```

A table can also hold indexes.
The result of `{` then has the same shape as the table:

```j
   (2 2 $ 0 1 1 1) { 'no'
no
oo
```

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
