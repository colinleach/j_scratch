# Introduction

## Rank

Some verbs work on single numbers, some on lists, and some on whole tables.
`"` (rank) lets you decide.

### Each row

`+/` on a [table][concept-tables] adds the rows together, so it gives the total of each column.
With `"1`, it works on each row by itself, and gives the total of each row:

```j
   seats=: i. 2 4
   seats
0 1 2 3
4 5 6 7
   +/ seats
4 6 8 10
   +/"1 seats
6 22
```

The number after `"` is the *rank*: the number of dimensions of the pieces that the verb should get.
An atom has rank 0, a list has rank 1, and a table has rank 2.
So `"1` means "give the verb one list at a time", and the lists in a table are its rows.

The same works for other verbs:

```j
   |. seats
4 5 6 7
0 1 2 3
   |."1 seats
3 2 1 0
7 6 5 4
```

J puts the results together again.
If each row gives an atom, the result is a list, and if each row gives a list, the result is a table.

### Your own verbs

A verb that you define gets the whole argument, unless you say otherwise.
If it is written for a list, `"1` makes it work on every row of a table:

```j
range_size=: monad define
  (>./ y) - <./ y
)
```

```j
   range_size 3 9 4
6
   range_size"1 seats
3 3
```

`"` needs no space on either side.
If a list of numbers follows, use a name or parentheses, since `"1 2 3` would take all of them as the rank.

### Verbs that already work item by item

Arithmetic and comparisons have rank 0, so they work on every number without any help:

```j
   seats > 4
0 0 0 0
0 1 1 1
   +/"1 seats > 4
0 3
```

The comparison is made for the whole table first, and then the ones in each row are counted.

### Several tables

An array can also have three dimensions, like a pile of tables.
`"2` gives the verb one table at a time:

```j
   pile=: i. 3 2 4
   $ pile
3 2 4
   +/"2 pile
 4  6  8 10
20 22 24 26
36 38 40 42
```

There is one row in the result for each table in the pile.

[concept-tables]: https://exercism.org/tracks/j/concepts/tables
