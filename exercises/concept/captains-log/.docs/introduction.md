# Introduction

## Randomness

Games and simulations need random numbers, and J has one short verb for them: `?`.

### Random whole numbers

`?` (roll) with one argument gives a random whole number, starting from `0` and *below* its argument:

```j
   ? 10
6
   ? 10
3
```

So `? 10` is one of the numbers from 0 to 9, and never 10.

With a list, you get a random number for each item:

```j
   ? 6 6 6
5 0 2
```

To start from another number, add it.
This is a die with the numbers from 1 to 6:

```j
   1 + ? 6
3
```

In general, `low + ? how_many` gives one of `how_many` numbers, beginning with `low`.

### Random fractions

`? 0` is special.
It gives a random number between 0 and 1, which can be `0`, but never `1`:

```j
   ? 0
0.095767
```

Multiply it to get a larger range, and add something to move this range.
This is a number between 20 and 30:

```j
   20 + 10 * ? 0
26.0148
```

### A random item

A random index below the length of a list chooses one of its items:

```j
   colors=: 'RGBY'
   (? # colors) { colors
G
```

### Without repeating

With two arguments, `?` (deal) gives several *different* numbers.
How many is on the left, and they are all below the number on the right:

```j
   3 ? 10
9 2 4
```

This is like taking cards from a pack: no number comes twice.
You cannot take more numbers than there are, so `4 ? 3` is an error.

Such numbers can be used as indexes too.
With a list of indexes on its left, `{` picks several items:

```j
   2 0 { 'RGB'
BR
```

### The same numbers again

Each new J session starts with the same random numbers, so do not be surprised if you see them again.

`?.` works like `?`, but it gives the same result *every time*, which is useful for tests:

```j
   ?. 100 100 100
94 56 8
   ?. 100 100 100
94 56 8
```
