# Introduction

## Sorting

### Sorting a list

`/:~` sorts a list up, from the smallest item to the largest, and `\:~` sorts it down:

```j
   prices=: 30 12 25 8
   /:~ prices
8 12 25 30
   \:~ prices
30 25 12 8
```

They work on strings too, where the characters are sorted by their codes:

```j
   /:~ 'magic'
acgim
```

The result is a new list, and the original does not change.

### Finding the order

Without the `~`, and with one argument, `/:` is *grade up* and `\:` is *grade down*.
They do not give the sorted items, but the *indexes* of the items, in sorted order:

```j
   /: prices
3 1 2 0
```

The smallest item is at index 3, the next one at index 1, and so on.
So if you pick the items at these indexes, you get the sorted list.
`{` accepts a whole list of indexes:

```j
   (/: prices) { prices
8 12 25 30
```

If two items are equal, the one that comes first in the list also comes first in the grade.

### Sorting one list by another

The grade of one list can pick items from another list.
Suppose that each price belongs to a product with a one-letter name:

```j
   products=: 'ABCD'
   (/: prices) { products
DBCA
```

With two arguments, `/:` and `\:` do this in one step.
The list to be sorted is on the left, and the list that gives the order is on the right:

```j
   products /: prices
DBCA
   products \: prices
ACBD
```

Now you can see what the `~` in `/:~` does.
It is an adverb that uses the same list on both sides, so `/:~ prices` means `prices /: prices`.
