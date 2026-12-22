# About

An *adverb* takes a verb on its left, and gives a new verb.
The new verb is used like any other.

In languages such as Python and JavaScript, the closest thing is a higher-order function: a function such as `reduce`, which takes another function as an argument.

## Insert

[`/` (insert)][ref-dict-insert] puts a verb between the items of a list.
Other languages call this *reduce* or [*fold*][wiki-fold].
The [Folds concept][concept-folds] has more general folds:

```j
   +/ 3 1 4 2
10
   3 + 1 + 4 + 2
10
```

These are the most common uses:

| Verb   | Result for a list                |
| ------ | -------------------------------- |
| `+/`   | the total                        |
| `*/`   | the product                      |
| `>./`  | the largest item                 |
| `<./`  | the smallest item                |
| `+./`  | `1` if any item is `1`           |
| `*./`  | `1` if every item is `1`         |

[`>.`][ref-dict-larger-of] and [`<.`][ref-dict-lesser-of] with two arguments give the larger and the smaller one.
They also work item by item, which is handy for limits:

```j
   0 >. 3 _1 4 _2
3 0 4 0
```

Any verb with two arguments can go before `/`, including your own:

```j
   digits=: {{ x + 10 * y }}
   digits/ 1 2 3
321
```

### The order matters

Insert is evaluated from right to left, like the sentence that it stands for.
For `+`, `*`, `>.`, `<.`, `+.` and `*.` that makes no difference, but for `-` and `%` it does:

```j
   -/ 10 3 2
9
   10 - 3 - 2
9
```

So `-/` adds and subtracts in turn: `10 - 3 + 2` in ordinary mathematics.
This is an *alternating sum*.

### Short lists

With only one item, there is nothing to put the verb between, so the result is that item.

For an empty list, the result is the number that changes nothing, which is called the *identity* of the verb:

```j
   +/ ''
0
   */ ''
1
   >./ ''
__
```

`0` changes nothing when you add it, and `1` nothing when you multiply by it.
Negative infinity, `__`, is smaller than every other number, so it never wins with `>.`.

## Counting and averages

A comparison gives a list of `0` and `1`, and its total is the number of ones:

```j
   +/ 3 1 4 2 > 1
3
```

For the mean of a list, divide the total by the tally, with parentheses around the total:

```j
   list=: 3 1 4 2
   (+/ list) % # list
2.5
   +/ list % # list
2.5
```

The second sentence divides each item first and adds afterwards.
That gives the same mean, but takes more calculation.

## Prefix

[`\` (prefix)][ref-dict-prefix] uses a verb on longer and longer parts of the list, each starting at the first item.
Other languages call this *scan* or [*prefix sum*][wiki-prefix-sum]:

```j
   +/\ 3 1 4 2
3 4 8 10
   >./\ 3 1 4 2 5
3 3 4 4 5
```

The verb before `\` is used with one argument, a list, so it does not have to end in `/`.
Here is the tally of each part:

```j
   #\ 3 1 4 2
1 2 3 4
```

[`\.` (suffix)][ref-dict-suffix] does the same from the other end.
The first result is for the whole list, the next for the list without its first item, and so on:

```j
   +/\. 3 1 4 2
10 7 6 2
```

J has fast code for the common verbs, so `+/\` and `>./\` are quick even for a long list.
With a verb of your own, J has to start again for each part, which becomes slow for a long list.

With a number on the left, `\` has a different meaning, which the [Infixes concept][concept-infixes] covers.
With two arguments, so does `/`: see the [Outer Product concept][concept-outer-product].

## More than one adverb

Adverbs are read from left to right.
In `+/\`, `/` makes a verb from `+`, and then `\` makes a verb from `+/`.

A space after the adverb changes nothing, but `/.` and `\.` with a dot are other adverbs, so take care not to add one.

## Giving a name

The new verb can have a name, without `monad define` or `{{ }}`:

```j
   total=: +/
   total 3 1 4 2
10
```

The [Composition concept][concept-composition] says more about definitions like this one.

[concept-composition]: https://exercism.org/tracks/j/concepts/composition
[concept-folds]: https://exercism.org/tracks/j/concepts/folds
[concept-infixes]: https://exercism.org/tracks/j/concepts/infixes
[concept-outer-product]: https://exercism.org/tracks/j/concepts/outer-product
[ref-dict-insert]: https://www.jsoftware.com/help/dictionary/d420.htm
[ref-dict-larger-of]: https://www.jsoftware.com/help/dictionary/d021.htm
[ref-dict-lesser-of]: https://www.jsoftware.com/help/dictionary/d011.htm
[ref-dict-prefix]: https://www.jsoftware.com/help/dictionary/d430.htm
[ref-dict-suffix]: https://www.jsoftware.com/help/dictionary/d431.htm
[wiki-fold]: https://en.wikipedia.org/wiki/Fold_(higher-order_function)
[wiki-prefix-sum]: https://en.wikipedia.org/wiki/Prefix_sum
