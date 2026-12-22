# About

A *tacit* definition builds a verb from other verbs, without a name for the arguments.
It is sometimes called *point-free* style, for example in Haskell.

Short tacit verbs are common in J, because they are easy to use as a part of something larger.
They are not better than explicit ones, though: use the form that is easier to read.

## Names for verbs

```j
   total=: +/
   total 3 5 4
12
   total
+/
```

If you enter the name of a verb alone, J shows its definition.

## Bond

[`&`][ref-dict-bond] with a noun on one side is called *bond*.
It fixes one argument of a dyad, and gives a monad:

```j
   double=: 2&*
   halve=: %&2
   double halve 5 8
5 8
```

Take care with verbs for which the order matters:

```j
   (2&%) 5 8
0.4 0.25
   (%&2) 5 8
2.5 4
```

In Python, you would use `functools.partial` or a lambda for this.

Verbs whose left argument acts as a setting are easy to bond, as in `3&|` for the remainder after a division by 3, or `_1&{.` for the last item.
Keep this in mind when you choose the arguments of your own verbs.

## At

[`@:` (at)][ref-dict-at] uses the verb on its right first, and then the verb on its left.
Here, `*:` (square) comes first:

```j
   sum_of_squares=: +/ @: *:
   sum_of_squares 1 2 3
14
```

`f @: g y` is `f g y`.
With two arguments, `x f @: g y` is `f x g y`: only the first step gets both of them.

```j
   1 2 3 (+/ @: *) 4 5 6
32
```

Leaving out the `@:` does not give an error, but means something else:

```j
   (+/ *:) 1 2 3
2 5 10
3 6 11
4 7 12
```

Two verbs next to each other are a *hook*, from the [Trains concept][concept-trains].
But in an ordinary sentence, without the parentheses, `+/ *: 1 2 3` gives `14`, because there the verbs are used on a noun one after the other.
This is why you cannot take a sentence, remove the `y`, and always have a correct tacit verb.

## Atop

[`@` (atop)][ref-dict-atop] looks almost the same as `@:`, and often gives the same result.
The difference is the rank, from the [Rank concept][concept-rank].

`f @: g` uses `g` on the whole argument, and then `f` on the whole result.
`f @ g` has the rank of `g`: it takes one cell of `g` at a time, and uses *both* verbs on it.

```j
   (+/ @: *:) 1 2 3
14
   (+/ @ *:) 1 2 3
1 4 9
```

`*:` has rank 0, so in the second line each number is squared, and then "added up" by itself.

Use `@:`, unless you need the other one.
This mistake is hard to find, because there is no error.

## Two arguments, prepared in the same way

`&` with a verb on *both* sides is called [*compose*][ref-dict-compose].
With two arguments, `x f & g y` is `(g x) f (g y)`:

```j
   'abc' =&# 'xyz'
1
   2 3 +&*: 4 5
20 34
```

The first compares the tallies, and the second adds the squares.

`&` takes its rank from `g`, like `@`, and [`&:` (appose)][ref-dict-appose] has infinite rank, like `@:`:

| On cells of `g` | On the whole argument | With one argument | With two arguments |
| --------------- | --------------------- | ----------------- | ------------------ |
| `f @ g`         | `f @: g`              | `f g y`           | `f x g y`          |
| `f & g`         | `f &: g`              | `f g y`           | `(g x) f g y`      |

## Order of evaluation

Verbs are used from right to left, but adverbs and conjunctions are put together first, and from left to right.
`f @: g @: h` is `(f @: g) @: h`, which makes no difference for `@:`.

It does make a difference if there is a bond after an `@:`:

```j
   (total @: 2&*) 3 5 4
|domain error, executing conj @:
|right argument of this modifier must be a verb
|   (total    @:2&*)3 5 4
```

J reads this as `(total @: 2) & *`, and `2` is not a verb.
Write `total @: (2&*)`.

## When to stay explicit

An explicit definition is usually clearer:

- if an argument is used several times;
- if there are constants in several places;
- if you need more than four or five steps.

Long chains are easier to read if you give names to the parts.

[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-trains]: https://exercism.org/tracks/j/concepts/trains
[ref-dict-appose]: https://www.jsoftware.com/help/dictionary/d632.htm
[ref-dict-at]: https://www.jsoftware.com/help/dictionary/d622.htm
[ref-dict-atop]: https://www.jsoftware.com/help/dictionary/d620.htm
[ref-dict-bond]: https://www.jsoftware.com/help/dictionary/d630n.htm
[ref-dict-compose]: https://www.jsoftware.com/help/dictionary/d630v.htm
