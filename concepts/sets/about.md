# About

J has no type for sets, as Python and Java do.
Instead, some verbs treat an ordinary list as a set of items.
The lists keep their order, which is often useful.

| Operation            | In J            |
| -------------------- | --------------- |
| remove duplicates    | `~. x`          |
| is `x` in the set?   | `x e. y`        |
| union                | `~. x , y`      |
| intersection         | `(x e. y) # x`  |
| difference           | `x -. y`        |
| number of items      | `# ~. x`        |

## Nub

[`~.` (nub)][ref-dict-nub] keeps the first of each item, in the order in which they appear:

```j
   ~. 3 1 3 2 1
3 1 2
   ~. 'mississippi'
misp
```

On a table, from the [Tables concept][concept-tables], the items are the rows:

```j
   ~. 4 2 $ 1 2 3 4 1 2 5 6
1 2
3 4
5 6
```

[`~:` (nub sieve)][ref-dict-nub-sieve] with one argument marks the items that nub keeps.
With such a mask, you can treat a second list in the same way:

```j
   names=: 'Ann' ; 'Bob' ; 'Ann'
   ~: names
1 1 0
   (~: names) # 10 20 30
10 20
   *./ ~: names
0
```

The last line asks whether all the items are different.

## Difference and intersection

[`-.` (less)][ref-dict-less] removes items, and keeps the order and the duplicates of what is left:

```j
   5 3 5 1 -. 3
5 5 1
```

There is no primitive for the intersection.
Two common ways are a mask with [`e.` (member)][ref-dict-member], and less, used twice:

```j
   1 2 3 4 5 (e. # [) 6 4 2
2 4
   1 2 3 4 5 -. 1 2 3 4 5 -. 6 4 2
2 4
```

The first is a *train*, from the [Trains concept][concept-trains].
It means the same as `(x e. y) # x`.

The *symmetric difference*, with everything that is in only one of the sets, is a combination of these:

```j
   x=: 1 2 3
   y=: 3 4
   (x -. y) , y -. x
1 2 4
```

## Comparing

Two sets are equal if each contains the other.
If neither list has duplicates, you can also sort both, as in the [Sorting concept][concept-sorting]:

```j
   (/:~ 3 1 2) -: /:~ 2 3 1
1
```

`x` is a *subset* of `y` if `*./ x e. y` is `1`.

An empty set is a subset of every set, and J agrees:

```j
   *./ '' e. 1 2 3
1
```

## What counts as equal

Items are equal if they match, in shape and in value.
Numbers may differ by a tiny rounding error:

```j
   ~. 0.3 , 0.1 + 0.2
0.3
```

For boxes, the contents have to match.
Capital and small letters are different, and so are an atom and a list of one character, as the [Boxes concept][concept-boxes] explains:

```j
   # ~. 'x' ; (, 'x') ; 'X'
3
```

A single string on the right of `e.` or `-.` has to be in a box, or J will use its letters as the items:

```j
   ('fig' ; 'pear') -. < 'fig'
┌────┐
│pear│
└────┘
   ('fig' ; 'pear') -. 'fig'
┌───┬────┐
│fig│pear│
└───┴────┘
```

## Speed

These verbs do not compare every item with every other one.
J makes a hash table behind the scenes, so they are fast even for long lists.

To count how often each item occurs, instead of only removing the duplicates, see the [Key concept][concept-key].

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-key]: https://exercism.org/tracks/j/concepts/key
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[concept-trains]: https://exercism.org/tracks/j/concepts/trains
[ref-dict-less]: https://www.jsoftware.com/help/dictionary/d121.htm
[ref-dict-member]: https://www.jsoftware.com/help/dictionary/dedot.htm
[ref-dict-nub]: https://www.jsoftware.com/help/dictionary/d221.htm
[ref-dict-nub-sieve]: https://www.jsoftware.com/help/dictionary/d222.htm
