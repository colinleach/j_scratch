# About

A *list* is a noun that holds several values in order.
Other languages have arrays, vectors or lists; in J, almost everything is done with whole lists rather than with one value at a time.

```j
   queue=: 12 7 30 9
   queue
12 7 30 9
```

The numbers have only spaces between them.
[*Learning J*][ref-learning-lists] and the [J Primer][ref-primer-list] introduce lists too.

## Atoms, lists and items

A single value, such as `5`, is an [*atom*][ref-primer-atom].
The values in a list are its *items*.

Lists are one kind of *array*.
J also has tables, with rows and columns, which the [Tables concept][concept-tables] covers.
The verbs on this page work on them as well, with a whole row as an item.

A list of numbers is a single word in a J sentence, so it is a single argument:

```j
   # 12 7 30 9
4
   2 { 12 7 30 9
30
```

That is true only of numbers typed side by side.
Names, or names and numbers, have to be joined with `,`:

```j
   first=: 12
   first 7
|syntax error, unexecutable fragment (noun noun)
|to concatenate nouns use a verb such as ,
|       first 7
   first , 7
12 7
```

A negative number in a list needs its underscore, since `-` is a verb even here:

```j
   1 _2
1 _2
   1 -2
_1
```

## Tally

[`#` (tally)][ref-dict-tally] counts the items.
An atom counts as one item:

```j
   # queue
4
   # 7
1
```

With a left argument, `#` is a different verb, copy, which the [Filtering concept][concept-filtering] covers.

## From

[`{` (from)][ref-dict-from] picks items by *index*.
The first item has index 0, as in Python, JavaScript and Java, and negative indexes count from the end, as in Python:

```j
   0 { queue
12
   _1 { queue
9
```

The index is the left argument, which is the opposite order from `queue[0]` in those languages.

The index can be a list too, and the result is then a list of the items asked for, in that order:

```j
   3 0 0 { queue
9 12 12
```

An index that is not in the list is an *index error*:

```j
   4 { queue
|index error, executing dyad {
|x is 4; too long for y, whose length is only 4
|   4    {queue
```

A list of four items has the indexes `0` to `3`, or `_4` to `_1`.

## Head, tail, behead and curtail

These four verbs take one argument:

| Verb                            | Result                        | The same as |
| ------------------------------- | ----------------------------- | ----------- |
| [`{.` (head)][ref-dict-head]    | the first item                | `0 { y`     |
| [`{:` (tail)][ref-dict-tail]    | the last item                 | `_1 { y`    |
| [`}.` (behead)][nuvoc-behead]   | everything but the first item | `1 }. y`    |
| [`}:` (curtail)][nuvoc-curtail] | everything but the last item  | `_1 }. y`   |

The symbols follow a pattern.
The two with `{` pick an item, and the two with `}` leave one out.
The two with `.` work at the start of the list, and the two with `:` at the end.

Head and tail of a list give an atom, while behead and curtail give a list.

On an empty list, `0 { y` is an index error, but head and tail are not errors.
For an empty list of numbers they give `0`:

```j
   {. 0 {. queue
0
```

## Take and drop

With a left argument, `{.` is [take][ref-dict-head] and `}.` is [drop][nuvoc-behead].
A negative number counts from the end:

```j
   3 {. queue
12 7 30
   3 }. queue
9
   _3 {. queue
7 30 9
   _3 }. queue
12
```

`3 {. queue` and `3 }. queue` have every item between them, so you can cut a list in two and put it together again:

```j
   (3 {. queue) , 3 }. queue
12 7 30 9
```

Take always gives as many items as you ask for.
If the list is too short, take fills it up with zeros, which is called *overtaking*, while drop gives an empty list:

```j
   6 {. queue
12 7 30 9 0 0
   # 6 }. queue
0
```

This is different from Python, where `queue[:6]` stops at the end of the list.

## Append

[`,` (append)][ref-dict-append] joins two lists, a list and an atom, or two atoms:

```j
   1 2 , 3 4 5
1 2 3 4 5
   queue , 100
12 7 30 9 100
   0 , queue
0 12 7 30 9
   3 , 4
3 4
```

Append never puts a list inside a list: the result is one flat list.
Lists of lists need boxes, from the [Boxes concept][concept-boxes].

A verb takes everything on its right, so a longer part on the right is fine as it is, but a longer part on the left needs parentheses:

```j
   (2 {. queue) , 100
12 7 100
   2 {. queue , 100
12 7
```

The second sentence appends first, and then takes two items from the result.

## Lists do not change

No verb changes the list that it is given.
Each returns a new value, so give the result a name to keep it:

```j
   }. queue
7 30 9
   queue
12 7 30 9
   queue=: }. queue
   queue
7 30 9
```

To replace an item, see the [Amend concept][concept-amend].

## Lists of one item

`7` is an atom.
With one argument, `,` is a verb called [ravel][ref-dict-append], which makes a list, so `, 7` is a list with one item.

J shows both as `7`, but they are not the same.
`-:` (match), the verb that the tests use to compare values, answers `1` for yes and `0` for no:

```j
   , 7
7
   7 -: , 7
0
   7 -: {. , 7
1
```

If a test fails although your result looks right, this is a likely reason.
Watch for sentences that look alike: `{. 7 8` is an atom, but `1 {. 7 8` is a list of one item.

```j
   7 -: {. 7 8
1
   7 -: 1 {. 7 8
0
```

## Empty lists

A list can have no items, and J then shows a [blank line][ref-primer-empty]:

```j
   }. , 7

   # }. , 7
0
```

An empty list can be written as `''`, or as `0 $ 0`, where `$` belongs to the [Tables concept][concept-tables].

[concept-amend]: https://exercism.org/tracks/j/concepts/amend
[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[nuvoc-behead]: https://code.jsoftware.com/wiki/Vocabulary/curlyrtdot
[nuvoc-curtail]: https://code.jsoftware.com/wiki/Vocabulary/curlyrtco
[ref-dict-append]: https://www.jsoftware.com/help/dictionary/d320.htm
[ref-dict-from]: https://www.jsoftware.com/help/dictionary/d520.htm
[ref-dict-head]: https://www.jsoftware.com/help/dictionary/d521.htm
[ref-dict-tail]: https://www.jsoftware.com/help/dictionary/d522.htm
[ref-dict-tally]: https://www.jsoftware.com/help/dictionary/d400.htm
[ref-learning-lists]: https://www.jsoftware.com/help/learning/02.htm
[ref-primer-atom]: https://www.jsoftware.com/help/primer/atom.htm
[ref-primer-empty]: https://www.jsoftware.com/help/primer/empty_array.htm
[ref-primer-list]: https://www.jsoftware.com/help/primer/list.htm
