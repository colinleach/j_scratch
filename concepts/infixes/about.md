# About

Many questions about a list are really questions about neighbours: how much did a value change, is it higher than the one before, what is the average of the last few?
In J, the adverb `\` answers them without a loop.

## Infix

With a number on the left, [`\` (infix)][ref-dict-infix] uses a verb on every group of neighbours of that length:

```j
   prices=: 5 8 6 9 7
   2 +/\ prices
13 14 15 16
   3 ]\ prices
5 8 6
8 6 9
6 9 7
```

The groups are often called *sliding windows*.

In a list of `n` items there are `1 + n - x` windows of length `x`.
If the list is too short for even one window, the result is empty:

```j
   # 9 +/\ prices
0
```

With only one argument, `+/\ y` is prefix, from the [Insert and Scan concept][concept-insert-and-scan], where the groups grow.

## Neighbours

`2 -/\ y` gives the earlier item minus the later one, since `-/ 5 8` is `5 - 8`.
Usually you want it the other way round.
Either change the sign, or swap the arguments of `-` with `~`, from the [Sorting concept][concept-sorting]:

```j
   2 -/\ prices
_3 2 _3 2
   - 2 -/\ prices
3 _2 3 _2
   2 -~/\ prices
3 _2 3 _2
```

Comparing neighbours answers questions about the whole list:

```j
   *./ 2 <:/\ prices
0
   +/ 2 </\ prices
2
   1 1 2 2 2 5 {~ I. 1 , 2 ~:/\ 1 1 2 2 2 5
1 2 5
```

The first one asks whether the list is sorted, the second counts how often the price went up, and the third keeps only the first of equal neighbours.

## Moving averages

A [moving average][wiki-moving-average] makes a list smoother, so that a trend is easier to see:

```j
   (3 +/\ prices) % 3
6.33333 7.66667 7.33333
```

J has special fast code for common verbs such as `+/`, `>./` and `<./` before `\`, so windows can be long.
A verb of your own is called once for each window, which is slower.

## Your own verbs

The verb gets each window as a list:

```j
range_size=: {{ (>./ y) - <./ y }}
```

```j
   3 range_size\ prices
3 3 3
```

If the verb returns a list, the results are the rows of a table.

## Blocks

A negative number makes blocks that do not overlap:

```j
   _2 ]\ prices
5 8
6 9
7 0
   _2 +/\ prices
13 15 7
```

The last block may be shorter.
In the table, J has filled it up with a zero, but the total shows that the verb gets only the items that are really there.

This is an easy way to cut a long list into rows of a fixed length, such as the days of a week.
To cut a list at a separator, see the [Cutting concept][concept-cutting].

## Outfix

[`\.`][ref-dict-outfix] with a number on the left is the opposite of infix, and is called *outfix*.
The verb gets everything *except* the window:

```j
   1 +/\. prices
30 27 29 26 28
```

These are the totals of the list with one item left out each time.

## Tables

On a table, the windows are groups of neighbouring *rows*:

```j
   2 +/\ i. 3 4
 4  6  8 10
12 14 16 18
```

To use windows in each row, add a rank, as the [Rank concept][concept-rank] explains.
The parentheses are not required, but they show that `"1` belongs to the whole verb:

```j
   2 (+/\)"1 i. 3 4
 1  3  5
 9 11 13
17 19 21
```

[concept-cutting]: https://exercism.org/tracks/j/concepts/cutting
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[ref-dict-infix]: https://www.jsoftware.com/help/dictionary/d430.htm
[ref-dict-outfix]: https://www.jsoftware.com/help/dictionary/d431.htm
[wiki-moving-average]: https://en.wikipedia.org/wiki/Moving_average
