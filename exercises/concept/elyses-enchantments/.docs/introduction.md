# Introduction

## Lists

A *list* is a noun that holds several values in order.
Write the values with spaces between them, without brackets or commas:

```j
   queue=: 12 7 30 9
   queue
12 7 30 9
```

The values in a list are its *items*.
A single value, such as `5`, is not a list but an *atom*.

A list is one value, so a verb can take a whole list as its `y`, or as its `x`.

### Counting and choosing items

`#` (tally) counts the items of a list:

```j
   # queue
4
```

`{` (from) picks an item by its *index*, its position in the list.
The index goes on the left, and the first item has index 0:

```j
   0 { queue
12
   2 { queue
30
```

A negative index counts from the end, so `_1` is the last item:

```j
   _1 { queue
9
```

With a list of indexes, `{` picks several items, in the order of the indexes:

```j
   3 0 { queue
9 12
```

An index outside the list is an *index error*.

### The two ends of a list

Four verbs with one argument work on the ends of a list:

| Verb | Name    | Result                        | With `queue` |
| ---- | ------- | ----------------------------- | ------------ |
| `{.` | head    | the first item                | `12`         |
| `{:` | tail    | the last item                 | `9`          |
| `}.` | behead  | everything but the first item | `7 30 9`     |
| `}:` | curtail | everything but the last item  | `12 7 30`    |

The `.` or `:` is part of the verb's name, so there is no space before it.

In J, one symbol can stand for one verb with one argument, and for another with two.
With a number on the left, `{.` and `}.` do something else:
`{.` (take) keeps that many items from the start, and `}.` (drop) leaves out that many:

```j
   3 {. queue
12 7 30
   3 }. queue
9
```

### Joining

`,` (append) joins its two arguments into one list.
Each of them can be a list or an atom:

```j
   1 2 , 3 4 5
1 2 3 4 5
   0 , 1 2
0 1 2
```

The `,` is needed whenever one of the parts has a name: `queue 100` is a *syntax error*, but `queue , 100` is a list.

As always, a verb takes everything on its right, so parentheses are often needed on the left:

```j
   (2 {. queue) , 100
12 7 100
   2 {. queue , 100
12 7
```

### Lists do not change

None of these verbs changes the list it is given.
Each returns a new value, and the old list stays as it was:

```j
   }. queue
7 30 9
   queue
12 7 30 9
```

### Short lists

`7` is an atom, so a list with only one item needs another way to write it: `, 7`, with nothing on the left of the `,`.
Both are shown as `7`, but they are not the same value, and the tests can tell them apart:

```j
   , 7
7
```

`{. 7 8` is an atom, but `1 {. 7 8` is a list with one item.

A list can also be empty.
It is written as two quotes, `''`, and J shows it as a blank line.
It has no items:

```j
   # ''
0
```
