# About

[Complex numbers][wiki-complex] extend the ordinary numbers, so that every polynomial, as in the [Polynomials concept][concept-polynomials], has a root, and `_1` has a square root:

```j
   %: _1
0j1
```

In J they need no library, and there is no error if a result is complex.
If you see a `j` that you did not expect, look for the root or the logarithm of a negative number.

## Writing them

```j
   3j4
3j4
   3 j. 4
3j4
   j. 2
0j2
   1ad90
0j1
```

- `3j4` has the real part 3 and the imaginary part 4.
- `ad` is for a length and an angle in *degrees*, and `ar` for one in *radians*.
- [`j.` (complex)][ref-dict-complex] makes one from numbers with names.
  With one argument, it is a multiplication by `0j1`.

## Their parts

| Verb         | Name                         | `3j4`        |
| ------------ | ---------------------------- | ------------ |
| `+. y`       | real and imaginary           | `3 4`        |
| `*. y`       | length and angle             | `5 0.927295` |
| `\| y`       | magnitude                    | `5`          |
| `+ y`        | conjugate                    | `3j_4`       |
| `9 o. y`     | real part                    | `3`          |
| `11 o. y`    | imaginary part               | `4`          |
| `12 o. y`    | angle                        | `0.927295`   |

`+.` and `*.` with *two* arguments have a different meaning, which is explained in the [Booleans concept][concept-booleans].

For a list, `+.` gives a [table][concept-tables] with one row for each number:

```j
   +. 1j1 2j3
1 1
2 3
   j./ 3 4
3j4
```

`j./` goes the other way.

## Arithmetic

```j
   3j4 * 1j1
_1j7
   3j4 % 1j1
3.5j0.5
   *: 3j4
_7j24
```

Multiplying by `0j1` turns a point by 90 degrees, against the clock:

```j
   0j1 * 3j4
_4j3
```

Multiplying by the conjugate gives the square of the length:

```j
   3j4 * + 3j4
25
```

## Angles

[`r.` (angle)][ref-dict-angle] gives the point on the unit circle for an angle in radians.
With two arguments, the left one is the length:

```j
   r. 1
0.540302j0.841471
   2 r. 1
1.0806j1.68294
```

`1p1` is π, and `o.` multiplies by π, so angles in degrees need `o. degrees % 180`:

```j
   o. 1
3.14159
   *. r. o. 60 % 180
1 1.0472
   180 * (12 o. 1j1) % 1p1
45
```

`o.` has [many more uses][ref-dict-circle] with a number on the left, such as `1 o. y` for the sine and `2 o. y` for the cosine.

Euler's famous formula says that `r. y` is the same as `^ 0j1 * y`:

```j
   ^ 0j1
0.540302j0.841471
```

## Comparing

`=` and `-:` ignore small differences, but only in relation to the size of the numbers.
A tiny number is never equal to zero:

```j
   (3 * r. 1p1) = _3
1
   (+. 3 * r. 1p1) = _3 0
1 0
```

As a whole, the number is close enough to `_3`.
But if you take it apart, the imaginary part alone is not equal to `0`.
Compare the distance with a small number instead, as in `1e_9 > | a - b`.

To turn many points at once, or points in three dimensions, use a matrix, as in the [Matrix Algebra concept][concept-matrix-algebra].

Complex numbers have no order, so `<` and `>` are a *domain error*:

```j
   1j1 < 2j2
|domain error, executing dyad <
|   1j1    <2j2
```

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-matrix-algebra]: https://exercism.org/tracks/j/concepts/matrix-algebra
[concept-polynomials]: https://exercism.org/tracks/j/concepts/polynomials
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-angle]: https://www.jsoftware.com/help/dictionary/drdot.htm
[ref-dict-circle]: https://www.jsoftware.com/help/dictionary/dodot.htm
[ref-dict-complex]: https://www.jsoftware.com/help/dictionary/djdot.htm
[wiki-complex]: https://en.wikipedia.org/wiki/Complex_number
