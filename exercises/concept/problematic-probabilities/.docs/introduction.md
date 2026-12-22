# Introduction

## Rational Numbers

Ordinary numbers with a decimal point are only *nearly* right.
A third is stored as `0.333...` with about 16 digits, and then it stops.
Most of the time this does not matter, but J can also calculate exactly.

### Fractions

An `r` between two whole numbers makes an exact fraction, a *rational number*:

```j
   1r3
1r3
   1r3 + 1r6
1r2
   2 * 3r8
3r4
```

There are no spaces around the `r`.
J always shows a fraction in its simplest form, so `2r4` becomes `1r2`.

The verbs for lists work with fractions too, such as `+/` and `*/`:

```j
   +/ 1r2 1r4 1r8
7r8
   */ 1r2 1r4 1r8
1r64
```

### Exact whole numbers

Very large whole numbers are usually not exact either.
An `x` at the end of a number makes it exact, however large it becomes:

```j
   2 ^ 70
1.18059e21
   2x ^ 70
1180591620717411303424
```

### Making numbers exact

For a number with a name, you cannot write an `x` at its end.
`x:` (extended precision) makes numbers exact, and also works for a whole list:

```j
   wins=: 1 2 3
   games=: 4 6 9
   wins % games
0.25 0.333333 0.333333
   (x: wins) % games
1r4 1r3 1r3
```

It is enough if *one* side of a calculation is exact and the other is a whole number, but this has to happen *before* the division.

The parentheses are important.
Without them, J divides first, and then looks for a fraction that is near the result.
With small numbers you may not see the difference, but with larger ones you do:

```j
   trials=: 7654321
   (x: 1234567) % trials
1234567r7654321
   x: 1234567 % trials
12208176558631r75690750039840
```

`x:` is a verb, and has nothing to do with the argument `x`, so in a dyad you may need both:

```j
   exact_sum=: {{ (x: x) + y }}
   1 exact_sum 1r3
4r3
```

### What kind of number is it?

An exact number and an ordinary one can look the same.
`datatype` tells you which kind you have:

```j
   datatype 1r3
rational
   datatype 2x ^ 70
extended
   datatype 1 % 3
floating
```

*Rational* and *extended* numbers are exact, and *floating* numbers are not.

### Back to ordinary numbers

`x:` with `_1` on its left makes an ordinary number again:

```j
   _1 x: 1r3
0.333333
```

J also does this by itself, if you mix a fraction with a number that has a decimal point:

```j
   1r3 + 0.5
0.833333
```

So one number that is not exact is enough to lose the exact result.
