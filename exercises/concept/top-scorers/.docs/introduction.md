# Introduction

## Key

Many questions are about groups: how much did each customer spend, or how often does each word occur?
`/.` (key) answers them.

### Groups

`/.` is an adverb, so it takes a verb on its left.
The left argument holds the *keys*, and the right argument the values that belong to them, in the same order.
Values with the same key form a group, and the verb is used on each group.

With `<` (box), you can see the groups:

```j
   fruit=: 'fig' ; 'pear' ; 'fig' ; 'plum' ; 'fig'
   weight=: 10 200 12 50 11
   fruit </. weight
┌────────┬───┬──┐
│10 12 11│200│50│
└────────┴───┴──┘
```

There are three groups, because there are three different kinds of fruit.
The groups come in the order in which the keys appear for the first time.
That is the same order as the result of `~.` (nub), from the [Sets concept][concept-sets]:

```j
   ~. fruit
┌───┬────┬────┐
│fig│pear│plum│
└───┴────┴────┘
```

So the first group belongs to the first item of `~. fruit`, and so on.

### Totals

To add up each group, use the verb `+/`.
This gives a symbol with two slashes, which belong to different things: `+/` is the verb, and `/.` is key.

```j
   fruit +//. weight
33 200 50
   fruit >.//. weight
12 200 50
```

### Counting

For counting, only the size of each group is important, so the values can be anything, as long as there are enough of them.
Usually the keys are used for both:

```j
   fruit #/. fruit
3 1 1
   #/.~ fruit
3 1 1
```

The adverb `~` uses the one argument on both sides, so the two lines mean the same.
`#/.~` is so common that J programmers read it like a single word.

### Keys and results together

The keys and the results are two lists.
You can keep them together in two [boxes][concept-boxes]:

```j
   (~. fruit) ; fruit #/. fruit
┌───────────────┬─────┐
│┌───┬────┬────┐│3 1 1│
││fig│pear│plum││     │
│└───┴────┴────┘│     │
└───────────────┴─────┘
```

A mask made from the results can choose among the keys:

```j
   (1 < fruit #/. fruit) # ~. fruit
┌───┐
│fig│
└───┘
```

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-sets]: https://exercism.org/tracks/j/concepts/sets
