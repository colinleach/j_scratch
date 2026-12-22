# Introduction

## Filtering

This concept has verbs that choose items from a list, and verbs that search for them.

### Choosing items

`#` with one argument is tally.
With two, it is *copy*: the left argument is a list of `0` and `1`, and `#` keeps the items that have a `1`:

```j
   1 0 0 1 # 12 7 30 9
12 9
```

Usually a comparison makes the list of `0` and `1`, which is called a *mask*:

```j
   queue=: 12 7 30 9
   queue > 8
1 0 1 1
   (queue > 8) # queue
12 30 9
```

The mask is the left argument, so it needs parentheses.
Without them, you get a *length error*.
Its length has to be the same as the length of the list.

If no item is chosen, the result is an empty list.
Its total is 0:

```j
   +/ (queue > 100) # queue
0
```

### Is it there?

`e.` (member) asks whether the value on the left is an item of the list on the right:

```j
   7 e. queue
1
   8 e. queue
0
```

The left argument can also be a list, and there is an answer for each of its items:

```j
   7 8 9 e. queue
1 0 1
```

### Where is it?

`i.` (index of) gives the index of the first item that is equal to its right argument.
Here the list is on the left:

```j
   queue i. 30
2
```

Take care with the order of the arguments: `7 i. queue` is not an error, but it does not search `queue`.

If the value is not there, the result is the length of the list, which is one more than the last index:

```j
   queue i. 8
4
```

A mask is a list too, so you can look for its first `1`:

```j
   (queue < 10) i. 1
1
```

`I.` (indices) gives the index of every `1` in a mask:

```j
   I. queue < 10
1 3
```

`i.` and `I.` are different verbs: J sees capital and small letters as different.
