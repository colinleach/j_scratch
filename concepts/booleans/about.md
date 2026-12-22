# About

J has no boolean type with names such as `true` and `false`.
It uses the numbers `1` for true and `0` for false, and every verb that answers a question gives one of these two.

## And, or, not

| Verb                     | Name | Result                                   |
| ------------------------ | ---- | ---------------------------------------- |
| [`*.`][ref-dict-and]     | and  | `1` if both arguments are `1`            |
| [`+.`][ref-dict-or]      | or   | `1` if at least one argument is `1`      |
| [`-.`][ref-dict-not]     | not  | `1` for `0`, and `0` for `1`             |

```j
   1 *. 0
0
   1 +. 0
1
   -. 0
1
```

It may help to remember that `*` and `*.` give the same result for `0` and `1`, and that `+.` is close to `+`:

```j
   1 * 0
0
   1 + 1
2
   1 +. 1
1
```

"And" and "or" are only half of the story.
For other whole numbers, `*.` gives the [least common multiple][wiki-lcm], and `+.` the [greatest common divisor][wiki-gcd]:

```j
   4 *. 6
12
   4 +. 6
2
```

With `0` and `1`, those turn out to be the same as "and" and "or".
So an argument that is neither `0` nor `1` gives no error, only a strange result.

In the same way, `-. y` is `1 - y`, whatever the number:

```j
   -. 5
_4
```

## Right to left

In Python and JavaScript, "not" applies only to what is next to it, and "and" comes before "or".
J has neither rule: each verb takes everything on its right.

```j
   -. 1 +. 1
0
   (-. 1) +. 1
1
   0 *. 0 +. 1
0
   (0 *. 0) +. 1
1
```

`-. x +. y` is therefore "neither x nor y", which is often what you want.

Putting `-.` in the part on the right avoids the parentheses, since `*.` and `+.` give the same result with their arguments the other way round:

```j
   1 +. -. 1
1
```

## Both sides are always calculated

In many languages, such as Python and JavaScript, "and" does not look at its second value if the first one is false.
This is called [short-circuit evaluation][wiki-short-circuit].

`*.` and `+.` do not do this.
They are ordinary verbs, and both arguments are calculated before the verb starts, beginning with the one on the right.
So `safe *. risky y` always calls `risky`, even if `safe` is `0`.
To avoid the call, use `if.`, from the [Conditionals concept][concept-conditionals].

## Other combinations

Three more verbs with two arguments complete the set:

| Verb                      | Name    | Result                             |
| ------------------------- | ------- | ---------------------------------- |
| [`*:`][ref-dict-not-and]  | not-and | `0` only if both arguments are `1` |
| [`+:`][ref-dict-not-or]   | not-or  | `1` only if both arguments are `0` |
| `~:`                      | unequal | `1` if the arguments differ        |

For `0` and `1`, `~:` is "[exclusive or][wiki-xor]": one or the other, but not both.
It is part of the [Comparison concept][concept-comparison].

```j
   1 *: 1
0
   0 +: 0
1
   1 ~: 0
1
   1 ~: 1
0
```

With one argument, `*:`, `+:`, `*.` and `+.` are verbs for arithmetic that have nothing to do with true and false, so a forgotten left argument gives a number rather than an error.

## Lists

All of these verbs also work on whole [lists][concept-lists], item by item:

```j
   -. 1 0 1 1
0 1 0 0
   1 0 1 *. 1 1 0
1 0 0
```

The [Comparison concept][concept-comparison] makes such lists from other data, and the [Filtering concept][concept-filtering] uses them to choose items.

[concept-comparison]: https://exercism.org/tracks/j/concepts/comparison
[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[ref-dict-and]: https://www.jsoftware.com/help/dictionary/d111.htm
[ref-dict-not]: https://www.jsoftware.com/help/dictionary/d121.htm
[ref-dict-not-and]: https://www.jsoftware.com/help/dictionary/d112.htm
[ref-dict-not-or]: https://www.jsoftware.com/help/dictionary/d102.htm
[ref-dict-or]: https://www.jsoftware.com/help/dictionary/d101.htm
[wiki-gcd]: https://en.wikipedia.org/wiki/Greatest_common_divisor
[wiki-lcm]: https://en.wikipedia.org/wiki/Least_common_multiple
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
[wiki-xor]: https://en.wikipedia.org/wiki/Exclusive_or
