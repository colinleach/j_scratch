# Introduction

## Agenda

Sometimes you need a different verb for different values.
In J, you can put verbs into a list, and choose one of them by its index.

### A list of verbs

A backquote, `` ` `` (tie), between verbs makes a list of verbs, which is called a *gerund*:

```j
   +`-`*
┌─┬─┬─┐
│+│-│*│
└─┴─┴─┘
```

J draws a frame around each verb, which you can ignore.

### Choosing one

`@.` (agenda) takes a gerund on its left and an index on its right.
The result is the verb with this index, which you can use at once:

```j
   10 +`-`*@.0 (3)
13
   10 +`-`*@.2 (3)
30
```

The parentheses around `3` keep the two numbers apart, since `0 3` would be a list.

Usually the index is not a fixed number, but is calculated.
`i.` (index of) finds the position of a character, for example:

```j
operate=: dyad define
  10 +`-`*@.('asm' i. x) y
)
```

```j
   'a' operate 3
13
   's' operate 3
7
```

### A verb for the index

The right side of `@.` can also be a verb.
It gets the same arguments as the chosen verb will get, and returns the index:

```j
   halve=: %&2
   up=: {{ 1 + 3 * y }}
   is_odd=: 2&|
   next=: halve`up@.is_odd
   next 6
3
   next 7
22
```

`6` is even, so `is_odd` returns `0`, and `next` uses `halve`.
For `7` the index is `1`, and `next` uses `up`.

Only the chosen verb runs.

Comparisons work well here, since they return `0` or `1`.
You can also add several of them, to get an index from `0` to `2`:

```j
   size_index=: {{ (y > 9) + y > 99 }}
   size_index 5
0
   size_index 500
2
```

### Verbs that always return the same

A gerund holds only verbs, and not strings or numbers.
`"_` after a noun makes a verb that always returns this noun:

```j
   small=: 'small'"_
   medium=: 'medium'"_
   large=: 'large'"_
   size=: small`medium`large@.size_index
   size 5
small
   size 500
large
```

Such a verb works with one argument or with two:

```j
   3 small 4
small
```

### Everything else

`i.` returns the length of the list if it does not find anything.
So the last verb of a gerund can take care of all the values that are not in your list:

```j
   'asm' i. 'a'
0
   'asm' i. '?'
3
```

If there is no verb with this index, you get an *index error*.
