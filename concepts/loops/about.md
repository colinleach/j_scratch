# About

J has loops, but you will not see them often in J programs.
They are slower than operations on whole lists, and usually longer.
Before you write one, ask if there is another way.

## Instead of a loop

| Loop in other languages                 | In J                                                    |
| --------------------------------------- | ------------------------------------------------------- |
| calculate something for every item      | arithmetic on the whole list                            |
| add up, or find the largest item        | `+/` and `>./`, [Insert and Scan][concept-insert-and-scan] |
| keep a running total                    | `+/\`, [Insert and Scan][concept-insert-and-scan]       |
| choose some of the items                | a mask with `#`, [Filtering][concept-filtering]         |
| compare each item with its neighbor     | `2 </\ y`, [Infixes][concept-infixes]                   |
| use a verb on every row of a table      | `"1`, [Rank][concept-rank]                              |
| use a verb on every box                 | `&.>`, [Each][concept-each]                             |
| count the items in groups               | `/.`, [Key][concept-key]                                |
| repeat a step on its own result         | `^:`, [Power][concept-power]                            |

Good reasons for a loop are steps with several parts, steps that can stop early, and work with files or objects.

## While

[`while.`][ref-dict-while] checks the test before each step, so its sentences may never run.
`whilst.` runs them once before it looks at the test for the first time:

```j
at_least_once=: monad define
  whilst. y < 10 do.
    y=. y + 1
  end.
  y
)
```

```j
   at_least_once 7
10
   at_least_once 20
21
```

The test follows the same rules as in `if.`: only its first item counts, and an empty test is true.

If a loop does not stop, press the `Ctrl` and `C` keys in a J session.
On the Exercism website, the tests end with a timeout.

## For

[`for_name.`][ref-dict-for] goes through the *items* of an array.
For a table, these are the rows.
For a list of [boxes][concept-boxes], each item is still a box, which has to be opened with `>`.
Here, `;` puts the names into boxes:

```j
greet_all=: monad define
  text=. ''
  for_name. y do.
    text=. text , ' Hi ' , (> name) , '!'
  end.
  text
)
```

```j
   greet_all 'Ann' ; 'Bob'
 Hi Ann! Hi Bob!
```

`for.` without a name repeats as many times as there are items.

The list is evaluated only once, at the beginning.
Changing it in the loop does not change the number of steps.

After a `break.`, the name and its `_index` keep their values.
If the loop has run to its end, the index is the number of items, and the name is empty:

```j
find_five=: monad define
  for_n. y do.
    if. n = 5 do. break. end.
  end.
  n_index
)
```

```j
   find_five 4 5 6
1
   find_five 1 2 3
3
```

This is what `y i. 5` gives as well, with `i.` (index of) from the [Filtering concept][concept-filtering].

## The result

A loop has no useful result of its own, so let the last line of the verb be the name with the result.

Adding one item at a time to a long list, as in `result=. result , value`, may be slow, since J can have to copy the whole list each time.
If you know the length, `^:` with a list of numbers, or a calculation without a loop, is better.

## An example without a loop

The balance of an account after some years is a loop in most languages:

```j
balance_loop=: dyad define
  for. i. x do. y=. y * 1.05 end.
  y
)
```

In J, you can use power, or simply the formula:

```j
   10 balance_loop 100
162.889
   (1.05&*)^:10 (100)
162.889
   100 * 1.05 ^ 10
162.889
   100 * 1.05 ^ i. 4
100 105 110.25 115.763
```

The last line gives the balance for every year at once.

A loop that goes through a list and changes a value at each step can also be a fold, from the [Folds concept][concept-folds].

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-each]: https://exercism.org/tracks/j/concepts/each
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-folds]: https://exercism.org/tracks/j/concepts/folds
[concept-infixes]: https://exercism.org/tracks/j/concepts/infixes
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-key]: https://exercism.org/tracks/j/concepts/key
[concept-power]: https://exercism.org/tracks/j/concepts/power
[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[ref-dict-for]: https://www.jsoftware.com/help/dictionary/cfor.htm
[ref-dict-while]: https://www.jsoftware.com/help/dictionary/cwhile.htm
