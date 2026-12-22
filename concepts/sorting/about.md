# About

In J, sorting is built from a more basic idea, the *grade*: the order in which to pick the items.

## Grade

[`/:` (grade up)][ref-dict-grade-up] and [`\:` (grade down)][ref-dict-grade-down] give a list of indexes:

```j
   prices=: 30 12 25 8
   /: prices
3 1 2 0
   \: prices
0 2 1 3
```

The first number is the index of the item that should come first, the second the index of the next one, and so on.
Such a list, with every index exactly once, is a [permutation][wiki-permutation].

NumPy calls this `argsort`, and R calls it `order`.

The grade is useful by itself.
Its first item says where the smallest or largest item is:

```j
   {. \: prices
0
```

## Sort

With two arguments, both verbs sort the left argument by the right one:

```j
   'ABCD' /: prices
DBCA
   'ABCD' \: prices
ACBD
```

The right argument can be calculated, to sort by something other than the items themselves.
Here is a list sorted by the distance from 20.
`|` (magnitude) with one argument leaves out the sign of a number:

```j
   prices /: | prices - 20
25 12 30 8
```

If the list and the order are the same, both arguments are the same:

```j
   prices /: prices
8 12 25 30
```

### The adverb `~`

[`~`][ref-dict-reflex] is an adverb.
With one argument, `f~ y` means `y f y`, which is called *reflex*, so `/:~ prices` is a shorter way to write `prices /: prices`:

```j
   /:~ prices
8 12 25 30
   \:~ prices
30 25 12 8
```

`~` works with any verb:

```j
   *~ 5
25
```

With two arguments, `x f~ y` means `y f x`, which is called *passive*.
It swaps the arguments, and often saves parentheses:

```j
   10 -~ 3
_7
   prices {~ /: prices
8 12 25 30
```

## Equal items

Items that are equal stay in the order that they had, for sorting up and for sorting down:

```j
   /: 2 1 2 1
1 3 0 2
   \: 2 1 2 1
0 2 1 3
```

So `\:~ list` is not made by reversing `/:~ list`.
For numbers you cannot see the difference, but when you sort one list by another, you can.
`|.` (reverse) puts the items of a list in the opposite order:

```j
   'abcd' \: 2 1 2 1
acbd
   |. 'abcd' /: 2 1 2 1
cadb
```

A sort that keeps this order is called [*stable*][wiki-stable].
It lets you sort by two things: sort by the less important one first, and then by the more important one.

## The way back

The grade of a grade gives, for each item, its place in the sorted list:

```j
   /: /: prices
3 1 2 0
```

The item `30` comes at place 3, `12` at place 1, and so on.
It is also the *inverse* permutation, which puts sorted items back into their old places:

```j
   order=: /: prices
   sorted=: order { prices
   sorted
8 12 25 30
   sorted /: order
30 12 25 8
```

## Characters

Characters are sorted by their codes.
All the capital letters come before all the small ones:

```j
   /:~ 'Banana'
Baaann
```

To ignore the difference, sort by the string in small letters:

```j
   'bAnanA' /: tolower 'bAnanA'
AaAbnn
```

`<` and `>` do not work on characters, so grade is also the way to find out which of two characters comes first.

## Tables and boxes

A table, from the [Tables concept][concept-tables], is sorted by its rows, which stay together.
The first column decides, and the next one is used only where the first is equal:

```j
   /:~ 3 2 $ 2 1 1 5 2 0
1 5
2 0
2 1
```

Lists of words need the [Boxes concept][concept-boxes], and are sorted by the same verbs.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-grade-down]: https://www.jsoftware.com/help/dictionary/d432.htm
[ref-dict-grade-up]: https://www.jsoftware.com/help/dictionary/d422.htm
[ref-dict-reflex]: https://www.jsoftware.com/help/dictionary/d220v.htm
[wiki-permutation]: https://en.wikipedia.org/wiki/Permutation
[wiki-stable]: https://en.wikipedia.org/wiki/Sorting_algorithm#Stability
