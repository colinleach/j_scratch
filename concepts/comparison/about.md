# About

Comparisons in J give the numbers `1` for true and `0` for false, and work on whole lists at once.

## The verbs

| Verb                              | Name            | `1` if            |
| --------------------------------- | --------------- | ----------------- |
| [`=`][ref-dict-equal]             | equal           | `x` equals `y`    |
| [`~:`][ref-dict-not-equal]        | not equal       | they differ       |
| [`<`][ref-dict-less]              | less than       | `x` is smaller    |
| [`>`][ref-dict-larger]            | larger than     | `x` is larger     |
| [`<:`][ref-dict-less-or-equal]    | less or equal   | `x` is not larger |
| [`>:`][ref-dict-larger-or-equal]  | larger or equal | `x` is not smaller |

`=` only compares, and never gives a name to a value.
That is the job of `=:` and `=.`.

With one argument, these verbs do something else.
The most useful are `<:` (decrement) and `>:` (increment), which subtract and add 1:

```j
   <: 5
4
   >: 5
6
```

So if you forget the left argument of `<:` or `>:`, you get a number rather than an error.

## Combining comparisons

Comparisons follow the rule of right to left, like all verbs.
A comparison on the left of `*.` or `+.` needs parentheses, and the one on the right does not:

```j
   age=: 15
   (age >: 13) *. age <: 19
1
```

In Python, `5 < 10 < 20` checks both conditions.
J accepts the same line, but calculates `10 < 20` first, and then compares `5` with the result, `1`:

```j
   5 < 10 < 20
0
```

## Lists

A comparison with a list gives a list of `0` and `1`, which is often called a *mask*:

```j
   temperatures=: 18 23 21 30
   temperatures > 20
0 1 1 1
   temperatures = 18 23 22 30
1 1 0 1
```

Two lists have to be of the same length, or J gives a *length error*.

The [Insert and Scan concept][concept-insert-and-scan] counts the ones in a mask, and the [Filtering concept][concept-filtering] uses a mask to choose items.

## Match

[`-:` (match)][ref-dict-match] asks whether two values are the same as a whole.
The result is always a single `1` or `0`, and there is no length error:

```j
   1 2 3 -: 1 2 3
1
   1 2 3 -: 1 2
0
```

It compares the shape as well as the values, so an atom does not match a list with one item, although `=` finds their values equal:

```j
   5 = , 5
1
   5 -: , 5
0
```

The tests in this track use `-:`, which is why they notice such a difference.
On the other hand, `1` and `1.0` match, because the kind of number does not matter.

## Arithmetic with the results

Since the results are numbers, you can calculate with them, which often replaces an "if" in other languages:

```j
   price=: 80
   price - 10 * price > 50
70
```

This takes 10 off if the price is above 50, and `10 * 0` off if not.
It also works for a whole list of prices:

```j
   20 80 50 120 - 10 * 20 80 50 120 > 50
20 70 50 110
```

Adding comparisons gives the number of limits that a value has passed.
Here is a level from 0 to 3:

```j
   level=: {{ (y > 10) + (y > 100) + y > 1000 }}
   level 5 50 500 5000
0 1 2 3
```

## Tolerance

Most decimal fractions cannot be stored exactly, so `0.1 + 0.2` is not quite the same as `0.3`.
In Python and JavaScript, comparing them gives false.
J's comparisons are [tolerant][ref-dict-equal]: two numbers count as equal if the difference is tiny compared with their size.

```j
   0.3 = 0.1 + 0.2
1
   0.3 < 0.1 + 0.2
0
```

The limit is about 6 parts in 100 000 000 000 000.
All six verbs, and `-:`, work like this.

The tolerance depends on the size of the numbers, so nothing except `0` itself is equal to `0`:

```j
   0 = 1e_20
0
```

For an exact comparison, `!.0` changes the tolerance of a verb:

```j
   0.3 =!.0 (0.1 + 0.2)
0
```

[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[ref-dict-equal]: https://www.jsoftware.com/help/dictionary/d000.htm
[ref-dict-larger]: https://www.jsoftware.com/help/dictionary/d020.htm
[ref-dict-larger-or-equal]: https://www.jsoftware.com/help/dictionary/d022.htm
[ref-dict-less]: https://www.jsoftware.com/help/dictionary/d010.htm
[ref-dict-less-or-equal]: https://www.jsoftware.com/help/dictionary/d012.htm
[ref-dict-match]: https://www.jsoftware.com/help/dictionary/d122.htm
[ref-dict-not-equal]: https://www.jsoftware.com/help/dictionary/d222.htm
