# About

A *matrix* is a table of numbers.
J has no special type for it, but it has short verbs for much of [linear algebra][wiki-matrix].

## The matrix product

```j
   mp=: +/ . *
   a=: 2 2 $ 1 2 3 4
   a mp 2 2 $ 5 6 7 8
19 22
43 50
```

A matrix with `m` rows and `n` columns can be multiplied by one with `n` rows and `p` columns, and the result has `m` rows and `p` columns.
Otherwise, it is a *length error*.

With lists, the same verb gives other well-known products:

```j
   1 2 3 mp 4 5 6
32
   a mp 10 20
50 110
   10 20 mp a
70 100
```

- Two lists give one number, the *dot product*.
- A list on the right is used as a column, and a list on the left as a row.

## Other verbs

[`.` (dot product)][ref-dict-dot] is a conjunction: `u . v` uses `v` between a row and a column, and `u` to combine the results.
So other verbs can be useful as well.
This table says which places can be reached from which others in one step:

```j
   roads=: 3 3 $ 0 1 0 0 0 1 0 0 0
   roads +./ . *. roads
0 0 1
0 0 0
0 0 0
```

The result has the places that can be reached in exactly two steps.
Here it is only from the first to the last.

A space is needed before the `.`, or it would become a part of the symbol before it: `/.` is another primitive.

## The identity matrix

```j
   =/~ i. 2
1 0
0 1
   = i. 2
1 0
0 1
```

`=/~ i. n` is a table of comparisons, as in the [Outer Product concept][concept-outer-product].
`=` with one argument does the same for a list without duplicates.

## Inverse and division

[`%.` (matrix inverse and matrix divide)][ref-dict-matrix-divide] has the same relation to the matrix product that `%` has to `*`:

```j
   m=: 2 2 $ 2 1 1 1
   %. m
 1 _1
_1  2
   10 7 %. m
3 4
```

`y %. m` is more exact and faster than `(%. m) mp y`, so use it to solve equations.
The matrix is on the right, like the divisor in `y % m`.

With exact numbers, from the [Rational Numbers concept][concept-rational-numbers], the results are exact too:

```j
   %. 2 2 $ 1 2 3 4x
 _2    1
3r2 _1r2
```

## Least squares

If there are more equations than unknown numbers, `%.` finds the *best* solution, with the smallest sum of squared errors.
This gives a line through some points in a single step:

```j
   hours=: 1 2 3 4
   points=: 3 5 7 9
   points %. 1 ,. hours
1 2
```

So the line starts at `1`, and goes up by `2` for each hour.

## The determinant

`-/ . *` with one argument is the [determinant][wiki-determinant]:

```j
   -/ . * 2 2 $ 1 2 3 4
_2
   -/ . * 2 2 $ 1 2 2 4
0
```

If it is `0`, there is no inverse.
`%.` may raise an error, or give a result full of `_.`, which means "not a number":

```j
   %. 1 + i. 3 3
_. _. _.
_. _. _.
_. _. _.
```

With ordinary numbers, a tiny error can make it nearly `0` instead, and the inverse is then very large and useless.

## Related concepts

For points in a plane, [complex numbers][concept-complex-numbers] are a shorter way to turn and move them.
Matrix divide can also find the coefficients of a [polynomial][concept-polynomials] from some of its points.

## Comparing results

`-:` allows for small differences in proportion to the numbers, but a tiny number is never equal to `0`.
So a product that should be the identity matrix can fail the comparison because of a value such as `1e_17`.
Then check that all the differences are small:

```j
   close=: {{ *./ 1e_9 > , | x - y }}
   n=: 2 2 $ 1 2 3 4.1
   (=/~ i. 2) close (%. n) mp n
1
```

[concept-complex-numbers]: https://exercism.org/tracks/j/concepts/complex-numbers
[concept-outer-product]: https://exercism.org/tracks/j/concepts/outer-product
[concept-polynomials]: https://exercism.org/tracks/j/concepts/polynomials
[concept-rational-numbers]: https://exercism.org/tracks/j/concepts/rational-numbers
[ref-dict-dot]: https://www.jsoftware.com/help/dictionary/d300.htm
[ref-dict-matrix-divide]: https://www.jsoftware.com/help/dictionary/d131.htm
[wiki-determinant]: https://en.wikipedia.org/wiki/Determinant
[wiki-matrix]: https://en.wikipedia.org/wiki/Matrix_(mathematics)
