# About

## Amend

[`}` (amend)][ref-dict-amend] makes a copy of a [list][concept-lists] in which some items have new values:

```j
   queue=: 12 7 30 9
   100 (2}) queue
12 7 100 9
   queue
12 7 30 9
```

`}` is an adverb.
Its left argument is a noun, the index, and together they make a verb: `2}` is "amend at index 2".
The arguments of that verb are the new value and the list.

The parentheses keep the index away from the new value, since `100 2` would be a list.
They are not needed if the index is a name, or already in parentheses:

```j
   position=: 2
   100 position} queue
12 7 100 9
   100 (1 + 1)} queue
12 7 100 9
```

An index that is not in the list is an *index error*:

```j
   100 (4}) queue
|index error, executing dyad 4}
|   100    (4})queue
```

To make a list longer, use `,` instead.

## Several items

The index can be a list.
The new value is then either an atom, which goes into every place, or a list of the same length:

```j
   0 (0 3}) queue
0 7 30 0
   1 2 (0 3}) queue
1 7 30 2
```

This makes it easy to calculate new values from old ones: pick the items with `{`, and put the results back at the same indexes.

```j
   places=: 1 3
   (10 * places { queue) places} queue
12 70 30 90
```

To choose the places with a condition, [`I.` (indices)][ref-dict-indices] turns a mask into indexes:

```j
   10 (I. queue < 10)} queue
12 10 30 10
```

If the condition is never true, there are no indexes, and nothing changes.

A calculation with the mask often does the same without amend.
`10 >. queue` is the shortest way for this example.

## Amending with a mask

Without a new value on the left, `}` chooses between two lists.
Where the mask has `0`, the result has the item from the first list, and where it has `1`, the item from the second.
The two lists are joined with `,:`, from the [Tables concept][concept-tables]:

```j
   0 1 0 1} 12 7 30 9 ,: 1 2 3 4
12 2 30 4
```

## Keeping the result

To change what a name stands for, give the name to the new list:

```j
   queue=: 100 (2}) queue
   queue
12 7 100 9
```

J sees that the old list is no longer needed, and changes it in place.
So this is fast, even in a loop over a very long list, but only if the same name is on both sides.

## Local and global names

[`=.` (is, local)][ref-dict-is] gives a name to a value inside a definition.
The name exists only while the verb is running:

```j
range_size=: monad define
  largest=. >./ y
  smallest=. <./ y
  largest - smallest
)
```

```j
   range_size queue
93
   largest
|value error: largest
```

`=:` inside a definition gives a *global* name, which still exists afterwards.
That is rarely what you want, since two verbs can then disturb each other.

`x` and `y` are local names too, and can be given new values with `=.`.
That does not change anything outside the verb.

In a file, use `=:` for everything outside definitions.
A name given with `=.` there is lost as soon as the file has been loaded, so the tests cannot see it.

## Several names at once

If the part on the left of `=.` or `=:` is a [string][concept-strings] with several names, each item gets a name of its own:

```j
   'width height'=: 3 4
   width * height
12
```

This is how a verb takes more than two arguments: they are packed into a list, and the first line of the definition unpacks them.

```j
between=: dyad define
  'low high'=. x
  (y >: low) *. y <: high
)
```

```j
   10 20 between 12
1
   'low high'=: 1 2 3
|length error
|number of assigned names does not match number of values
|   'low high'    =:1 2 3
```

A list holds values of one kind, so this does not work for a mixture of numbers and [strings][concept-strings].
For that you need boxes, from the [Boxes concept][concept-boxes], which can be unpacked in the same way.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-amend]: https://www.jsoftware.com/help/dictionary/d530n.htm
[ref-dict-indices]: https://www.jsoftware.com/help/dictionary/dicapdot.htm
[ref-dict-is]: https://www.jsoftware.com/help/dictionary/d001.htm
