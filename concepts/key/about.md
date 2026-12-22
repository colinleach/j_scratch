# About

[`/.` (key)][ref-dict-key] is an adverb that groups values and uses a verb on each group.
In other languages you would use a dictionary and a loop, or `GROUP BY` in SQL.

## Groups

```j
   fruit=: 'fig' ; 'pear' ; 'fig' ; 'plum' ; 'fig'
   weight=: 10 200 12 50 11
   fruit </. weight
┌────────┬───┬──┐
│10 12 11│200│50│
└────────┴───┴──┘
   fruit +//. weight
33 200 50
```

The keys can be anything that has items: boxes, numbers, the characters of a string, or the rows of a table.
There must be as many keys as values, or you get a *length error*.

The results come in the order of `~.` (nub), and not sorted.

Within a group, the values keep their order, so you can also ask for the first or the last one:

```j
   fruit {./. weight
10 200 50
   fruit {:/. weight
11 200 50
```

## Counting

`#/.~ y` counts how often each item occurs.
[`~` (reflex)][ref-dict-reflex] uses `y` on both sides:

```j
   #/.~ 'mississippi'
1 4 4 2
   ~. 'mississippi'
misp
```

## Tables of results

To see the keys and the counts next to each other, make a table.
Its items all have to be boxes, so each count gets one too, with `<"0` from the [Rank concept][concept-rank]:

```j
   (~. fruit) ,. <"0 #/.~ fruit
┌────┬─┐
│fig │3│
├────┼─┤
│pear│1│
├────┼─┤
│plum│1│
└────┴─┘
```

If the keys are numbers, no boxes are necessary:

```j
   dice=: 6 2 6 3 2 6
   (~. dice) ,. #/.~ dice
6 3
2 2
3 1
```

## Sorting the results

Sort the keys first, and the groups will be in order:

```j
   sorted=: /:~ dice
   (~. sorted) ,. #/.~ sorted
2 2
3 1
6 3
```

This is easy for counting.
With separate values, sort those by the keys as well, as the [Sorting concept][concept-sorting] shows.

For the most frequent items first, sort by the counts:

```j
   (~. dice) \: #/.~ dice
6 2 3
```

## Your own verbs

The verb gets the values of one group at a time:

```j
mean=: monad define
  (+/ y) % # y
)
```

```j
   fruit mean/. weight
11 200 50
```

If the results have different lengths, the shorter ones are filled up.
Use `<` or a verb that ends with `<` to avoid that.

## Looking up one key

There is no dictionary to ask, but the position of the key is easy to find with `i.`:

```j
   totals=: fruit +//. weight
   ((~. fruit) i. < 'plum') { totals
50
```

If the key may be missing, add a value at the end for this case:

```j
   ((~. fruit) i. < 'kiwi') { totals , 0
0
```

## Counting numbers in a range

If the keys are small whole numbers, and you want a count for *every* number, including those that do not occur, there is a trick.
Put each possible number in front once, and subtract `1` from all the counts:

```j
   <: #/.~ (i. 7) , dice
0 0 2 1 0 0 3
```

## With one argument

`/.` with only one argument is something different, called [*oblique*][ref-dict-key].
It uses the verb on the diagonals of a table:

```j
   +//. 3 3 $ 1
1 2 3 2 1
```

[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[ref-dict-key]: https://www.jsoftware.com/help/dictionary/d421.htm
[ref-dict-reflex]: https://www.jsoftware.com/help/dictionary/d220v.htm
