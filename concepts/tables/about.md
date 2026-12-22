# About

Lists and tables are both *arrays*.
An atom has no dimensions, a list has one, and a table, also called a *matrix*, has two.
J can work with arrays of any number of dimensions.

## Shape

[`$` (shape of)][ref-dict-shape] with one argument gives the length of each dimension:

```j
   seats=: i. 2 4
   seats
0 1 2 3
4 5 6 7
   $ seats
2 4
   $ 5 6 7
3
```

The shape of an atom is an empty list, since it has no dimensions.

`#` counts only the rows.
To count the numbers in a table, multiply the lengths, or make a list first with `,` (ravel):

```j
   # seats
2
   */ $ seats
8
   # , seats
8
```

## Making tables

With two arguments, [`$` (reshape)][ref-dict-shape] fills an array of the given shape from a list, row by row:

```j
   2 3 $ 5 1 4 2 8 6
5 1 4
2 8 6
   2 3 $ 0 1
0 1 0
1 0 1
```

If there are too few items, it starts again from the first one, and if there are too many, it ignores the rest.

There is no literal for a table, but there are other ways to make one:

```j
   1 2 3 ,: 4 5 6
1 2 3
4 5 6
```

[`,:` (laminate)][ref-dict-laminate] makes a table with two rows from two lists, and `,` can add more rows.

A table always has rows of the same length.
When J puts lists of different lengths together, it fills up the shorter ones, with zeros or with spaces:

```j
   1 2 3 ,: 4 5
1 2 3
4 5 0
```

## Rows

The items of a table are its rows, so a verb that works on the items of a [list][concept-lists] works on the rows of a table:

| Sentence      | Result                       |
| ------------- | ---------------------------- |
| `# t`         | the number of rows           |
| `1 { t`       | one row, as a list           |
| `0 2 { t`     | several rows, as a table     |
| `{. t`        | the first row                |
| `2 }. t`      | without the first two rows   |
| `\|. t`       | upside down                  |
| `mask # t`    | only some rows               |
| `t , row`     | with another row             |
| `+/ t`        | the total of each column     |
| `>./ t`       | the largest in each column   |
| `/:~ t`       | with the rows sorted         |

`+/` puts `+` between the rows, and adding two rows adds the numbers in each column:

```j
   +/ seats
4 6 8 10
   0 1 2 3 + 4 5 6 7
4 6 8 10
```

For the total of the whole table, use it twice, or make a list first:

```j
   +/ +/ seats
28
   +/ , seats
28
```

## Columns

[`|:` (transpose)][ref-dict-transpose] exchanges rows and columns:

```j
   |: seats
0 4
1 5
2 6
3 7
```

To work on the columns, transpose, work on the rows, and transpose back.
Here the columns are put in the opposite order:

```j
   |: |. |: seats
3 2 1 0
7 6 5 4
```

The [Rank concept][concept-rank] shows a more direct way, with `|."1`.

[`,.` (stitch)][ref-dict-stitch] joins row by row, so it puts tables side by side.
It can also add a list as a column:

```j
   seats ,. 8 9
0 1 2 3 8
4 5 6 7 9
   1 2 3 ,. 4 5 6
1 4
2 5
3 6
```

## Arithmetic

Arithmetic and comparisons work on every number, and two tables have to have the same shape.

A table and a list also go together, but in a way that surprises many people.
Each item of the *list* goes with a whole *row* of the table:

```j
   seats + 10 20
10 11 12 13
24 25 26 27
```

So the list needs as many items as there are rows.
A list with one number for each column gives a *length error*:

```j
   seats + 10 20 30 40
|length error, executing dyad +
|shapes 2 4 and 4 do not conform
|   seats    +10 20 30 40
```

The result is easy to get with a table of the right shape, or with the [Rank concept][concept-rank]:

```j
   seats + 2 4 $ 10 20 30 40
10 21 32 43
14 25 36 47
```

## Tables of characters

Strings of the same length make a table of characters, which is handy for drawing.
A table of numbers can be used as indexes into a string:

```j
   picture=: 3 3 $ 0 1 0 1 1 1 0 1 0
   picture { '.X'
.X.
XXX
.X.
```

## More dimensions

`$` and `i.` accept any number of lengths.
An array with three dimensions is shown as several tables, with an empty line between them:

```j
   i. 2 2 3
0  1  2
3  4  5

6  7  8
9 10 11
```

The items of this array are its two tables.

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[ref-dict-laminate]: https://www.jsoftware.com/help/dictionary/d322.htm
[ref-dict-shape]: https://www.jsoftware.com/help/dictionary/d210.htm
[ref-dict-stitch]: https://www.jsoftware.com/help/dictionary/d321.htm
[ref-dict-transpose]: https://www.jsoftware.com/help/dictionary/d232.htm
