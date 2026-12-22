# About

J has several kinds of numbers, and changes between them when it is necessary.
`datatype` from the standard library shows which kind you have:

```j
   datatype 3
integer
   datatype 3.5
floating
   datatype 3x
extended
   datatype 1r3
rational
```

*Integers* are exact, but limited to about 19 digits.
*Floating* numbers can be very large or very small, with about 16 digits.
*Extended* integers and *rational* numbers are always exact.

## Writing exact numbers

An `x` at the end makes a whole number extended, and an `r` makes a fraction.
In a list, one of them is enough for all the numbers:

```j
   1 2 3x
1 2 3
   datatype 1 2 3x
extended
   1r2 3 5r4
1r2 3 5r4
   _1r3
_1r3
```

## Results

With exact numbers on both sides, or with an exact number and an integer, `+`, `-`, `*` and `%` are exact:

```j
   10 % 4x
5r2
   +/ % 1 2 3 4x
25r12
   1r6 ^ 10
1r60466176
```

In Python, whole numbers are always exact.
In J, an integer result that is too large becomes a floating number, unless you start with an extended one:

```j
   2 ^ 70
1.18059e21
   ! 25
1.55112e25
   ! 25x
15511210043330985984000000
```

Some results cannot be exact.
`%:` stays exact only if the root is:

```j
   %: 1r4
1r2
   %: 2x
1.41421
```

A single floating number makes the whole result floating.
This includes numbers such as `0.5`, even if they are stored without an error.

## Converting

[`x:` (extended precision)][ref-dict-exact] converts to an exact number, and `_1 x:` back again:

```j
   x: 0.75
3r4
   _1 x: 3r4
0.75
```

For a floating number, `x:` looks for a *simple* fraction that is close enough.
That is often what you want, but it is a guess:

```j
   x: 0.1
1r10
   x: 0.333333333
166666671r500000014
```

With `!.0`, you get the exact value that is stored, which shows the small error:

```j
   x:!.0 (0.1)
3602879701896397r36028797018963968
```

`2 x:` separates a fraction into its numerator and its denominator:

```j
   2 x: 3r4 5
3 4
5 1
```

## Comparing

`=` and `-:` ignore very small differences, so an exact number can be equal to one that is not.
With `!.0`, they do not ignore anything:

```j
   0.3 = 0.1 + 0.2
1
   0.3 =!.0 (0.1 + 0.2)
0
   3r10 =!.0 (1r10 + 2r10)
1
```

In Python and JavaScript, `0.3 == 0.1 + 0.2` is false.

## Losing digits

Errors become visible if you subtract two large numbers that are nearly equal, or if you add a small number to a very large one:

```j
   ((10 ^ 20) + 1) - 10 ^ 20
0
   ((10x ^ 20) + 1) - 10x ^ 20
1
```

## The cost

Exact calculations are much slower.
The numerators and denominators can also grow very quickly, so that every step takes longer than the one before.
Use them where an error would matter, such as in number theory, or to check a result, and not for measurements, which are not exact in any case.

[ref-dict-exact]: https://www.jsoftware.com/help/dictionary/dxco.htm
