# About

*Modifier* is the common name for adverbs and conjunctions.
They take verbs or nouns, and usually return a verb.
In other languages, you would write a *higher-order function*, or a function that returns a closure.

## Names of the arguments

| Name | Meaning                                                |
| ---- | ------------------------------------------------------ |
| `u`  | the left argument of the modifier, if it is a verb     |
| `m`  | the left argument of the modifier, if it is a noun     |
| `v`  | the right argument of a conjunction, if it is a verb   |
| `n`  | the right argument of a conjunction, if it is a noun   |
| `x`  | the left argument of the *new verb*                    |
| `y`  | the right argument of the *new verb*                   |

```j
   difference=: {{ (u y) - v y }}
   between=: {{ (m < y) *. y < n }}
   (>./ difference (<./)) 3 9 4
6
   (12 between 20) 9 15 20
0 1 0
```

You can mix them, such as `u` and `n` for a verb and a number.

## What `{{ }}` defines

J looks at the names in the [definition][ref-learning-operators] to find out what it is:

- with `v` or `n`, it is a conjunction;
- otherwise with `u` or `m`, it is an adverb;
- otherwise with `x`, it is a dyad;
- otherwise it is a monad.

So do not use these names for anything else in a definition.
If you want to be explicit, write `adverb define` or `conjunction define`.

## Two arguments

If `x` is in the definition, the new verb has two arguments:

```j
   swapped=: {{ y u x }}
   3 - swapped 10
7
```

This is what the primitive adverb `~` does.

## Modifiers without `x` or `y`

If neither `x` nor `y` is in the definition, there is no new verb to wait for.
J evaluates the definition at once, and the result can be anything, usually a tacit verb.
This example uses `&.>` from the [Each concept][concept-each], and `;` from the [Boxes concept][concept-boxes]:

```j
   on_each=: {{ u&.> }}
   |. on_each
|.&.>
   |. on_each 'ab' ; 'cd'
┌──┬──┐
│ba│dc│
└──┴──┘
```

You can also write such an adverb directly, without `u`:

```j
   each_item=: &.>
   |. each_item 'ab' ; 'cd'
┌──┬──┐
│ba│dc│
└──┴──┘
```

## Order

The argument on the left of a modifier is *everything* that belongs together on its left, but on the right it is only the next word:

```j
   twice=: {{ u u y }}
   total=: +/
   double=: 2&*
   double twice twice 5
80
   (double @: (1&+)) twice 5
26
```

`double twice twice` is `(double twice) twice`, so it doubles four times.
Parentheses are never wrong, if you are not sure.

## Names are looked up late

A new verb keeps the *names* in it, and not their meaning.
If you change a verb later, everything that uses its name changes too:

```j
   ten_more=: 10&+
   twenty_more=: ten_more twice
   twenty_more 1
21
   ten_more=: 100&+
   twenty_more 1
201
```

To put the present meaning into the definition, use `f.` (fix), as in `ten_more twice f.`.

Nouns are different: `m` and `n` have the value that they had when you made the verb.

## Remembering results

J has a modifier that remembers the results of a verb: [`M.` (memo)][ref-dict-memo].
If the verb is called again with the same argument, it returns the old result.

```j
   square=: *: M.
   square 12
144
```

This is worth it only for verbs that take a long time, or that call themselves many times.
It works for other arguments too, but remembers the results only for single integers.

## When to write a modifier

- If a verb needs more than two values, and some of them stay the same.
- If several verbs differ only in one step, which can be `u`.

For one fixed value, a bond such as `3&*` is enough, as in the [Composition concept][concept-composition].

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-composition]: https://exercism.org/tracks/j/concepts/composition
[concept-each]: https://exercism.org/tracks/j/concepts/each
[ref-dict-memo]: https://www.jsoftware.com/help/dictionary/dmcapdot.htm
[ref-learning-operators]: https://www.jsoftware.com/help/learning/13.htm
