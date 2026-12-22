# About

[Polynomials][wiki-polynomial] are used to describe curves, to approximate other functions, and in many calculations in science.
J has verbs to evaluate them, to find their roots, and to calculate their derivatives and integrals.

## Coefficients

A polynomial is the list of its coefficients, with the lowest power first.
So the index of each coefficient is its power:

| Polynomial    | List       |
| ------------- | ---------- |
| `6 - 5x + x²` | `6 _5 1`   |
| `x² - 4`      | `_4 0 1`   |
| `2x³`         | `0 0 0 2`  |

Many other tools, such as `numpy.polyval` in Python, begin with the *highest* power.

## Values

[`p.` (polynomial)][ref-dict-polynomial] with two arguments has the polynomial on the left:

```j
   6 _5 1 p. 5
6
   6 _5 1 p. 0 1 2 3
6 2 0 0
```

This is easier to read than the same calculation with `^`, and also faster.

## Roots

With one argument, `p.` changes between the two forms of a polynomial.
From the coefficients, it finds the *multiplier* and the roots:

```j
   p. 6 _5 1
┌─┬───┐
│1│3 2│
└─┴───┘
   > {: p. 6 _5 1
3 2
```

The multiplier is the coefficient of the highest power, and `> {:` gets the roots, by opening the last box.
See the [Boxes concept][concept-boxes] for more about boxes.

From the boxes, it calculates the coefficients:

```j
   p. 2 ; 3 1
6 _8 2
```

So the polynomial `2 × (x - 3) × (x - 1)` is `6 - 8x + 2x²`.

The boxed form can be used on the left of `p.` as well:

```j
   (2 ; 3 1) p. 5
16
```

If a root is not real, the result is [complex][concept-complex-numbers]:

```j
   p. 1 0 1
┌─┬────────┐
│1│0j1 0j_1│
└─┴────────┘
```

If a root is there more than once, it is repeated:

```j
   p. 1 2 1
┌─┬─────┐
│1│_1 _1│
└─┴─────┘
```

The roots are usually not exact.
`=` allows a tiny difference, but not when one side is `0`, so a root that should be `0` may not be equal to it.

## Derivatives and integrals

[`p..`][ref-dict-derivative] with one argument gives the derivative.
With two arguments, it gives the integral, and the left argument is the constant:

```j
   p.. 1 2 3
2 6
   5 p.. 2 6
5 2 3
```

So the derivative of `1 + 2x + 3x²` is `2 + 6x`, and `5 + 2x + 3x²` is one of the integrals of `2 + 6x`.

## Arithmetic

To add two polynomials of the same length, add the lists.
If the lengths are different, fill up the shorter one with zeros first:

```j
   (3 {. 1 1) + 1 2 3
2 3 3
```

To multiply them, multiply all the pairs of coefficients, and add up those that belong to the same power, which are on the diagonals of the table:

```j
   1 1 */ 1 2 3
1 2 3
1 2 3
   +//. 1 1 */ 1 2 3
1 3 5 3
```

Here, `/.` with one argument is *oblique*, which uses a verb on each diagonal; with two arguments, it is another verb, key.
So `+//.` adds up each diagonal, and the result is `1 + 3x + 5x² + 3x³`.
The table comes from the [Outer Product concept][concept-outer-product].

## Fitting a curve

Three points are enough for a polynomial with three coefficients.
`%.` finds them, as in the [Matrix Algebra concept][concept-matrix-algebra]:

```j
   x_values=: 1 2 3
   y_values=: 6 11 18
   y_values %. x_values ^/ 0 1 2
3 2 1
```

So the curve is `3 + 2x + x²`.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-complex-numbers]: https://exercism.org/tracks/j/concepts/complex-numbers
[concept-matrix-algebra]: https://exercism.org/tracks/j/concepts/matrix-algebra
[concept-outer-product]: https://exercism.org/tracks/j/concepts/outer-product
[ref-dict-derivative]: https://www.jsoftware.com/help/dictionary/dpdotdot.htm
[ref-dict-polynomial]: https://www.jsoftware.com/help/dictionary/dpdot.htm
[wiki-polynomial]: https://en.wikipedia.org/wiki/Polynomial
