# About

[J][wiki-j] is an interpreted language for working with whole collections of data at once.
It was designed in the early 1990s by [Kenneth Iverson][wiki-iverson] and [Roger Hui][wiki-hui], as a successor to Iverson's [APL][wiki-apl].
APL needs a character set of its own, but J uses only the characters on an ordinary keyboard.

J code is very short, and looks strange at first.
Most of it is built from about a hundred *primitives*: symbols such as `+`, often with a `.` or `:` added, so that `+`, `+.` and `+:` are three different primitives.
[NuVoc][nuvoc-index] is the reference that explains each of them.

This track uses J 9.7.

In the examples, a line that starts with three spaces is what you type in a J session, and the lines at the left margin are J's answer.
Code without the three spaces belongs in a file.

## Nouns, verbs and sentences

J borrows its [terms][nuvoc-parts-of-speech] from the grammar of English:

| J term     | What it is                                   | Examples              |
| ---------- | -------------------------------------------- | --------------------- |
| *noun*     | a piece of data                              | `5`, `_3`             |
| *verb*     | something that takes nouns and gives a noun  | `+`, `*`, `area`      |
| *copula*   | what gives a name to something               | `=:`                  |
| *sentence* | a line of code                               | `area=: 3 * 4`        |

A verb is what other languages call a function or an operator.
In J there is no difference between the two: the verbs that you define are used in exactly the same way as the built-in ones.

## Names

`=:` gives a [name][nuvoc-assignment] to a value:

```j
   width=: 10
   height=: width + 5
   height
15
```

A sentence that starts by defining a name shows no result, so type the name alone to see its value.

A name can be defined again at any time.
A noun that was calculated from the old value does not change:

```j
   width=: 20
   height
15
```

A name starts with a letter, followed by letters, digits and underscores.
J is case-sensitive, so `width` and `Width` are different names.
By convention, this track writes names in [snake_case][wiki-snake-case], as in `tile_count`.
Avoid an underscore at the end of a name, or two in a row, because they have a special meaning, which the [Objects concept][concept-objects] covers.

`=` without the colon is a verb that compares two values, not a copula.
With a name that has no value yet, the mistake gives an error:

```j
   minutes = 40
|value error: minutes
|       minutes=40
```

With a name that already has a value, there is no error, but the value does not change.

A *value error* means that a name has no value.
The name is misspelled, or was not defined before it was used.

There is also `=.`, which defines a name for use inside one verb only.
The [Amend concept][concept-amend] covers it.

## Arithmetic

| Verb | Meaning        | Example | Result |
| ---- | -------------- | ------- | ------ |
| `+`  | addition       | `2 + 3` | `5`    |
| `-`  | subtraction    | `2 - 3` | `_1`   |
| `*`  | multiplication | `2 * 3` | `6`    |

Division is `%`, not `/`, and is part of the [Numbers concept][concept-numbers].

### Negative numbers

A [negative number][ref-primer-negative-number] starts with an underscore, which is part of the number in the way that a decimal point is.
`-` is always a verb.
With only a right argument, it changes the sign of everything on its right, which can be more than you expect:

```j
   _5 + 3
_2
   -5 + 3
_8
```

The second sentence means `-(5 + 3)`.

## Right to left

In mathematics, and in languages such as Python and JavaScript, multiplication comes before addition.
J has no such [order of operations][wiki-order-of-operations], since nobody could remember one for a hundred primitives.
There is a single rule instead: a verb takes everything on its right as its right argument.

```j
   2 * 3 + 4
14
   10 - 3 - 2
9
```

These mean `2 * (3 + 4)` and `10 - (3 - 2)`, so the verb furthest to the right is carried out first.
On the left, a verb takes only the nearest value.

Parentheses work as in other languages:

```j
   (2 * 3) + 4
10
```

You can often avoid parentheses by moving the longer part to the right:

```j
   4 + 2 * 3
10
```

J programmers usually leave out parentheses that change nothing, as in `2 * (3 + 4)`, which means the same without them.

## Defining verbs

[Defining a verb][ref-learning-scripts] over several lines uses `monad define` or `dyad define`, and ends with a line that has only `)` on it:

```j
double=: monad define
  2 * y
)

area=: dyad define
  x * y
)
```

A *monad* has one argument, on its right, which is always called `y`.
A *dyad* has two, one on each side: `x` on the left, and `y` on the right.
You cannot choose other names for them, and a verb cannot have more than two.
A verb that needs more values takes a list, as the [Amend concept][concept-amend] shows.

```j
   double 5
10
   3 area 4
12
```

Your own verbs follow the rule of right to left as well:

```j
   double 5 + 1
12
   (double 5) + 1
11
   1 + double 5
11
```

In other languages, such as Haskell, a [monad][wiki-monad] is something quite different.
The two share nothing but the name.

There is no `return` at the end: the result is the value of the last sentence that was carried out.
Values of earlier lines are lost, unless they were given names.

The definition of a verb can use names that are defined further down the file, as long as they exist by the time the verb is called.

### The short form

A [direct definition][nuvoc-glossary], between `{{` and `}}`, fits on one line:

```j
double=: {{ 2 * y }}
area=: {{ x * y }}
```

J looks at the names inside to decide what is being defined: with `x` it is a dyad, and with only `y` a monad.
It may also run over several lines, and then ends with a line that starts with `}}`.

Many books and web pages about J are older than this form.
They may show `3 : 0` for `monad define` and `4 : 0` for `dyad define`, which mean the same.

### Without the braces

Forgetting `monad define` or `{{ }}` gives no error at first:

```j
   cost=: 5 * y
   cost 2
|value error: y
|       cost 2
```

Outside a definition, `y` has no special meaning, and J accepts the line because `y` might be a verb that you define later.
If a value error names `y`, look for a missing `{{ }}`.
If it names `x`, the cause may also be `monad define` where you need `dyad define`.

## One symbol, two verbs

Most primitives have two meanings, called [valences][nuvoc-valence]: one as a monad, and one as a dyad.
`-` with one argument changes the sign, and with two it subtracts:

```j
   - 5
_5
   7 - 5
2
```

J decides by looking for a noun on the left of the verb.

A verb made with `monad define` has only the first valence, and one made with `dyad define` only the second.
Using the other one is a *valence error*:

```j
   area 4
|valence error in area
|explicit definition has no monadic valence
|       area 4
```

The usual cause is an argument missing on the left.

## Comments

A [comment][ref-primer-comment] starts with `NB.`, short for the Latin *nota bene* ("note well"), and runs to the end of the line:

```j
NB. The number of tiles along the longer wall.
tiles=: 12  NB. tiles, not meters
```

The capital letters and the dot are needed.

## Placeholders in the exercises

The verbs in an exercise start as placeholders:

```j
area=: dyad define
  'area is not implemented' 13!:8 (21)
)
```

`13!:8` stops the verb with an error, and the text in quotes on its left is the message that you see in the test results.
The [Errors concept][concept-errors] covers it.

If J cannot load your file at all, no test runs, and you see only an error message.
A missing `)` at the end of a definition is a common cause.

[concept-amend]: https://exercism.org/tracks/j/concepts/amend
[concept-errors]: https://exercism.org/tracks/j/concepts/errors
[concept-numbers]: https://exercism.org/tracks/j/concepts/numbers
[concept-objects]: https://exercism.org/tracks/j/concepts/objects
[nuvoc-assignment]: https://code.jsoftware.com/wiki/Vocabulary/Assignment
[nuvoc-glossary]: https://code.jsoftware.com/wiki/Vocabulary/Glossary
[nuvoc-index]: https://code.jsoftware.com/wiki/NuVoc
[nuvoc-parts-of-speech]: https://code.jsoftware.com/wiki/Vocabulary/PartsOfSpeech
[nuvoc-valence]: https://code.jsoftware.com/wiki/Vocabulary/Valence
[ref-learning-scripts]: https://www.jsoftware.com/help/learning/04.htm
[ref-primer-comment]: https://www.jsoftware.com/help/primer/comment.htm
[ref-primer-negative-number]: https://www.jsoftware.com/help/primer/negative_number.htm
[wiki-apl]: https://en.wikipedia.org/wiki/APL_(programming_language)
[wiki-hui]: https://en.wikipedia.org/wiki/Roger_Hui
[wiki-iverson]: https://en.wikipedia.org/wiki/Kenneth_E._Iverson
[wiki-j]: https://en.wikipedia.org/wiki/J_(programming_language)
[wiki-monad]: https://en.wikipedia.org/wiki/Monad_(functional_programming)
[wiki-order-of-operations]: https://en.wikipedia.org/wiki/Order_of_operations
[wiki-snake-case]: https://en.wikipedia.org/wiki/Snake_case
