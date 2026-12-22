# Introduction

## Sets

A *set* is a collection in which nothing occurs twice, and the order does not matter.
J has no special type for sets.
Any list can be used as one, and a few verbs do the work.

The examples use lists of [boxes][concept-boxes], but the same verbs work on lists of numbers and on strings.

### Removing duplicates

`~.` with one argument is called *nub*.
It keeps the first of each item, and removes the others:

```j
   ~. 3 1 3 2 1
3 1 2
   ~. 'fig' ; 'pear' ; 'fig'
┌───┬────┐
│fig│pear│
└───┴────┘
```

### Asking for several items

`e.` (member) can look for many items at once.
The result has one answer for each item on the left:

```j
   basket=: 'fig' ; 'pear' ; 'plum'
   ('pear' ; 'kiwi') e. basket
1 0
```

### Removing items

`-.` with two arguments is called *less*.
It removes from the left side everything that is also on the right side:

```j
   basket -. 'pear' ; 'kiwi'
┌───┬────┐
│fig│plum│
└───┴────┘
```

It does not matter that `kiwi` is not in the basket.

To remove a single string, put it into a box: `basket -. < 'pear'`.
Without the `<`, J looks for the letters of `'pear'`, and removes nothing.

### Putting sets together

The *union* of two sets has everything that is in at least one of them.
Join the lists, and then remove the duplicates:

```j
   ~. basket , 'pear' ; 'kiwi'
┌───┬────┬────┬────┐
│fig│pear│plum│kiwi│
└───┴────┴────┴────┘
```

The *intersection* has only what is in both sets.
There is no primitive for this, but `e.` gives a list of `0` and `1` that `#` (copy) can use, as in the [Filtering concept][concept-filtering]:

```j
   1 2 3 4 e. 6 4 2
0 1 0 1
   (1 2 3 4 e. 6 4 2) # 1 2 3 4
2 4
```

### Comparing sets

`-:` (match) compares the order too, so it is not enough for sets:

```j
   1 2 3 -: 3 1 2
0
```

Two sets are equal if everything in the first is also in the second, and the other way round.
`*./` tells you if all the answers are `1`:

```j
   *./ 1 2 3 e. 3 1 2
1
   *./ 1 2 3 e. 3 1 2 4
1
   *./ 3 1 2 4 e. 1 2 3
0
```

The last two lines show why one direction is not enough.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
