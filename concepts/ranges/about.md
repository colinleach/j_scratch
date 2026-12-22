# About

Where other languages count with a loop, J makes a list of numbers and calculates with the whole list.

## Integers

[`i.` (integers)][ref-dict-integers] gives the whole numbers from 0, and its argument is the number of items:

```j
   i. 5
0 1 2 3 4
   # i. 5
5
```

This is like `range(5)` in Python, except that the result is an ordinary list.

`i. 0` is an empty list, which is often just right: a calculation on no items needs no special case.

A negative argument gives the same numbers in the opposite order:

```j
   i. _5
4 3 2 1 0
```

The argument has to be a whole number.
With a list as the argument, `i.` makes a table, which the [Tables concept][concept-tables] covers:

```j
   i. 2 3
0 1 2
3 4 5
```

## Any start and any step

There is no form with a start, a stop and a step, because arithmetic does the same.
Read from right to left: count, multiply by the step, and then add the start.

```j
   10 + 5 * i. 4
10 15 20 25
   20 - 5 * i. 4
20 15 10 5
   0.25 * i. 5
0 0.25 0.5 0.75 1
```

The number of whole numbers from `x` to `y`, with both ends, is one more than the difference:

```j
   from_to=: {{ x + i. 1 + y - x }}
   7 from_to 11
7 8 9 10 11
```

Forgetting that 1 is a very common mistake, known as a [fencepost error][wiki-off-by-one].

[`i:` (steps)][ref-dict-steps] gives the numbers from `-y` to `y`:

```j
   i: 3
_3 _2 _1 0 1 2 3
```

## Reverse and rotate

[`|.` (reverse)][ref-dict-reverse] works on any list:

```j
   |. 3 1 4 1 5
5 1 4 1 3
   |. 'stressed'
desserts
```

With a number on the left, `|.` is *rotate*.
It moves items from the start to the end, or the other way if the number is negative:

```j
   1 |. 'abcde'
bcdea
   _1 |. 'abcde'
eabcd
```

## Ranges as indexes

A range is a list of indexes, so `{` picks a part of any list with it:

```j
   alphabet=: 'abcdefghijklmnopqrstuvwxyz'
   (2 + i. 4) { alphabet
cdef
   (3 * i. 5) { alphabet
adgjm
```

For the first case, `4 {. 2 }. alphabet` gives the same.
Ranges can also take items in steps, in any order, and more than once.

To go the other way, from characters to numbers, use `i.` with two arguments:

```j
   alphabet i. 'cab'
2 0 1
```

The [Characters concept][concept-characters] shows how to do the same with every character that J has.

## Calculating with positions

`i. # list` gives the index of each item, and so lets you use the positions in a calculation.
Here are the items at even positions, and a total in which each item is multiplied by its position:

```j
   list=: 5 2 8 1
   (0 = 2 | i. # list) # list
5 8
   +/ list * i. # list
21
```

Sums that need a loop in other languages are often just a range and an insert:

```j
   +/ 1 + i. 100
5050
```

[concept-characters]: https://exercism.org/tracks/j/concepts/characters
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-integers]: https://www.jsoftware.com/help/dictionary/didot.htm
[ref-dict-reverse]: https://www.jsoftware.com/help/dictionary/d231.htm
[ref-dict-steps]: https://www.jsoftware.com/help/dictionary/dico.htm
[wiki-off-by-one]: https://en.wikipedia.org/wiki/Off-by-one_error
