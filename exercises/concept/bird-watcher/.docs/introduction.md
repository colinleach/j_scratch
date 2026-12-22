# Introduction

## Insert and Scan

An *adverb* is a symbol that comes after a verb and makes a new verb from it.
This concept has two adverbs, which replace many of the loops in other languages.

### Insert

`/` (insert) puts a verb between the items of a list:

```j
   +/ 3 1 4 2
10
```

This means `3 + 1 + 4 + 2`, so `+/` gives the total of a list.

Other verbs work too.
Two useful ones are `>.` and `<.`, which with two arguments give the larger and the smaller number:

```j
   3 >. 5
5
   >./ 3 1 4 2
4
   <./ 3 1 4 2
1
```

`>./` gives the largest item of a list, and `<./` the smallest.

`+./` and `*./` answer questions about a list of `0` and `1`: is any item `1`, and are all of them `1`?

```j
   +./ 0 0 1 0
1
   *./ 0 0 1 0
0
```

The new verb takes everything on its right, like any other, so you can calculate the list first:

```j
   +/ 2 * 3 1 4 2
20
   *./ 3 1 4 2 > 0
1
```

On the left of another verb, it needs parentheses:

```j
   (+/ 3 1 4 2) % 4
2.5
```

### Counting

The total of a list of `0` and `1` is the number of ones.
So with a comparison, `+/` counts the items for which the comparison is true:

```j
   3 1 4 2 > 1
1 0 1 1
   +/ 3 1 4 2 > 1
3
```

### Scan

`\` (prefix), which many other languages call *scan*, uses the verb on the first item, then on the first two items, then on the first three, and so on.
Like `/`, it works with other verbs too.
With `+/`, it gives the running total:

```j
   +/\ 3 1 4 2
3 4 8 10
```

The adverbs `/` and `\` both belong to the verb: `+/\` is one new verb.
