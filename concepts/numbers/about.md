# About

J has several kinds of number, and changes from one to another by itself when a calculation needs it.
The common ones are:

- *integers*, which are whole numbers with 64 bits;
- [*floating-point numbers*][wiki-floating-point], with 64 bits and about 16 significant digits.

[Exact fractions][concept-rational-numbers] and [complex numbers][concept-complex-numbers] have concepts of their own.

## Writing numbers

The [constants][ref-dict-constants] of J look much like those of other languages, with a few differences:

```j
   42 3.14 0.5
42 3.14 0.5
   _3 _0.5
_3 _0.5
   1e6
1000000
   1.5e_3
0.0015
```

- A negative number starts with `_`, also in an exponent.
- `1e6` means 1 times 10 to the power of 6.
- There has to be a digit before the decimal point: `0.5`, not `.5`.

`_` alone is infinity, and `__` is negative infinity.

## Arithmetic

| Verb                         | With two arguments    | With one argument      |
| ---------------------------- | --------------------- | ---------------------- |
| `+`                          | add                   | conjugate              |
| `-`                          | subtract              | negate                 |
| [`*`][ref-dict-times]        | multiply              | signum (`_1`, 0 or 1)  |
| [`%`][ref-dict-divide]       | divide                | reciprocal (`1 % y`)   |
| [`^`][ref-dict-power]        | power                 | exponential (e to `y`) |
| [`\|`][ref-dict-residue]     | residue               | magnitude              |
| [`<.`][ref-dict-floor]       | the smaller           | floor                  |
| [`>.`][ref-dict-ceiling]     | the larger            | ceiling                |
| `*:`                         | not-and, see below    | square                 |
| `%:`                         | root                  | square root            |

```j
   - 5
_5
   % 4
0.25
   | _5
5
   *: 5
25
   %: 16
4
```

The conjugate meaning of `+` matters only for complex numbers, and not-and belongs to the [Booleans concept][concept-booleans].

`+` and `-` have no precedence over each other, or over anything else, so be careful with a chain of subtractions or divisions:

```j
   100 - 20 - 5
85
   (100 - 20) - 5
75
```

## Division and remainder

`%` always divides exactly, as `/` does in Python and JavaScript.
In C and Java, `7 / 2` is `3`; in J, use `<.` for that.
For negative numbers, `<.` rounds down, while C and Java round towards zero:

```j
   7 % 2
3.5
   <. 7 % 2
3
```

The residue `x | y` has the divisor on the left, and takes the sign of the divisor:

```j
   3 | 7
1
   3 | _7
2
   _3 | 7
_2
```

`%` in Python gives the same sign, but `%` in C, Java and JavaScript takes the sign of the number that is divided.

Residue works for fractions too, which is useful for splitting a number at the decimal point:

```j
   1 | 3.75
0.75
   0.5 | 3.75
0.25
```

Dividing by zero is not an error.
The result is infinity, except that `0 % 0` is `0`:

```j
   1 % 0
_
   _1 % 0
__
   0 % 0
0
```

## Rounding

`<.` rounds down and `>.` rounds up, also for negative numbers:

```j
   <. _3.7
_4
   >. _3.7
_3
```

To round to the nearest whole number, add a half first:

```j
   <. 0.5 + 3.7
4
```

To round to a multiple of something else, divide by it, round, and multiply again:

```j
   5 * <. 0.5 + 23 % 5
25
```

## Working on whole lists

With a list and an atom, the atom is used with every item.
With two lists, the items are taken in pairs:

```j
   prices=: 10 20 30
   prices * 1.2
12 24 36
   prices + 1 2 3
11 22 33
```

If the lists have different lengths, there is no sensible way to pair the items, and J gives a *length error*:

```j
   prices + 1 2
|length error, executing dyad +
|shapes 3 and 2 do not conform
|   prices    +1 2
```

A list with one item counts as a list here, not as an atom.

This also works in reverse, with an atom on the left:

```j
   100 % 1 2 4
100 50 25
```

There is never a need for a loop to do arithmetic on a list.

## Display and precision

J shows numbers with 6 significant digits, but calculates with all of them:

```j
   2 ^ 0.5
1.41421
   123456.789
123457
   123456.789 - 123456
0.789
```

To see more digits, use `":`, from the [Formatting concept][concept-formatting].

An integer that grows too large becomes a floating-point number, without an error, and loses its last digits:

```j
   9223372036854775807
9223372036854775807
   9223372036854775807 + 1
9.22337e18
```

For whole numbers of any size, see the [Rational Numbers concept][concept-rational-numbers].

As in other languages, most decimal fractions are not stored exactly.
J allows for this in comparisons, and also in `<.` and `>.`, which treat a number that is extremely close to a whole number as that whole number:

```j
   <. 0.3 % 0.1
3
```

In Python, `math.floor(0.3 / 0.1)` is `2`.

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-complex-numbers]: https://exercism.org/tracks/j/concepts/complex-numbers
[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[concept-rational-numbers]: https://exercism.org/tracks/j/concepts/rational-numbers
[ref-dict-ceiling]: https://www.jsoftware.com/help/dictionary/d021.htm
[ref-dict-constants]: https://www.jsoftware.com/help/dictionary/dcons.htm
[ref-dict-divide]: https://www.jsoftware.com/help/dictionary/d130.htm
[ref-dict-floor]: https://www.jsoftware.com/help/dictionary/d011.htm
[ref-dict-power]: https://www.jsoftware.com/help/dictionary/d200.htm
[ref-dict-residue]: https://www.jsoftware.com/help/dictionary/d230.htm
[ref-dict-times]: https://www.jsoftware.com/help/dictionary/d110.htm
[wiki-floating-point]: https://en.wikipedia.org/wiki/Double-precision_floating-point_format
