# Introduction

## Outer Product

Arithmetic with two lists takes the items in pairs, and needs lists of the same length.
Sometimes you want *every* item of one list with *every* item of the other, as in a multiplication table.

With an argument on each side, the adverb `/` does this.
Its name is then *table*, and the result is a table:

```j
   1 2 3 */ 10 20 30 40
10 20 30  40
20 40 60  80
30 60 90 120
```

There is a row for each item on the left, and a column for each item on the right.

Do not mix this up with insert, from the [Insert and Scan concept][concept-insert-and-scan], which has an argument only on the right.

### Other verbs

The verb before the `/` can be any of the verbs for arithmetic or comparison:

```j
   100 200 +/ 1 2 3
101 102 103
201 202 203
   'abc' =/ 'cab'
0 1 0
0 0 1
1 0 0
```

### Using the result

The result is an ordinary table, as in the [Tables concept][concept-tables].

`+/` with one argument gives the total of each column.
So this counts, for each number on the right, how many numbers on the left are smaller:

```j
   3 8 5 </ 4 6 10
1 1 1
0 0 1
0 1 1
   +/ 3 8 5 </ 4 6 10
1 2 3
```

To work on all the numbers of a table at once, turn it into a list with `,` (ravel):

```j
   , 100 200 +/ 1 2 3
101 102 103 201 202 203
```

A table of `0` and `1` can choose items from another table of the same shape, if you turn both into lists:

```j
   mask=: 2 2 $ 1 0 1 1
   table=: 2 2 $ 7 8 9 5
   (, mask) # , table
7 9 5
   -. , mask
0 1 0 0
```

[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
