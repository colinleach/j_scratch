# About

Agenda chooses a verb from a list, by a number.
In other languages, you would use a `switch` statement, or a table of functions.

## Gerunds

A verb is not a noun, so it cannot be in an ordinary list.
[`` ` `` (tie)][ref-dict-tie] makes a noun from two verbs, which represents them.
It is called a *gerund*, after the word for forms such as "running", which are nouns made from verbs:

```j
   operations=: +`-`*
   # operations
3
   operations
┌─┬─┬─┐
│+│-│*│
└─┴─┴─┘
```

A gerund is a list of [boxes][concept-boxes], so `{`, `#` and `,` work on it.

If a verb has several parts, give it a name first, or put it into parentheses.

## Agenda

[`@.` (agenda)][ref-dict-agenda] has the gerund on its left.
On its right is a number, or a verb that calculates one:

```j
   10 operations@.2 (3)
30
   3 (+`-@.>) 4
7
   4 (+`-@.>) 3
1
```

In the last two lines, `>` gets both arguments, and its result is the index.
So the smaller number is subtracted only if it is on the right.

Negative indexes count from the end, as they do for `{`.
An index that does not exist is an error:

```j
   10 operations@.5 (3)
|index error, executing conj @.
|   10 operations    @.5(3)
```

## Constant verbs

`"_` makes a verb from a noun, which returns the noun whatever its arguments are:

```j
   small=: 'small'"_
   small 7
small
```

For the numbers from `_9` to `9`, there are primitives such as `0:`, `1:` and `_1:`:

```j
   0: 'anything'
0
```

## One item at a time

The verb for the index has to return a single number.
If it gets a list, such as from `y > 9`, use the finished verb with rank 0, from the [Rank concept][concept-rank]:

```j
   halve=: %&2
   up=: {{ 1 + 3 * y }}
   next=: halve`up @. (2&|)
   next"0 (6 7 8)
3 22 4
```

This calls the verbs once for every item.
For a long list, it is usually faster to calculate all the versions, and to choose the results with a mask.

## Recursion

`$:` stands for the whole tacit verb in which it is.
With agenda to stop it, a verb can call itself:

```j
   factorial=: 1:`(* $:@<:)@.*
   factorial 5
120
```

`*` with one argument is `0` for zero, and `1` for a positive number.
`1:` always returns `1`, and `<:` subtracts 1.
Two verbs in parentheses are a hook, from the [Trains concept][concept-trains], so `(* $:@<:) y` is `y * factorial y - 1`.
The [Recursion concept][concept-recursion] explains this in detail.

## Other uses of gerunds

Some other parts of J accept a gerund, and use its verbs in turn.
For example, insert puts the verbs between the items:

```j
   +`*/ 1 2 3 4
15
```

This is `1 + 2 * 3 + 4`, which J calculates from the right.

## Agenda or `if.`?

The [Conditionals concept][concept-conditionals] introduces `if.`, for explicit definitions.

- Agenda is short, if there is one verb for each case, and the index is easy to calculate.
- `if.` is easier to read, if the conditions have nothing in common, or if the cases need several lines.
- For a choice between *values*, neither is necessary: use the index on a list, as in `y { 5 10 20`.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-recursion]: https://exercism.org/tracks/j/concepts/recursion
[concept-trains]: https://exercism.org/tracks/j/concepts/trains
[ref-dict-agenda]: https://www.jsoftware.com/help/dictionary/d621.htm
[ref-dict-tie]: https://www.jsoftware.com/help/dictionary/d610.htm
