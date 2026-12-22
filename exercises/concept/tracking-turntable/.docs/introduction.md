# Introduction

## Complex Numbers

A *complex number* has two parts, which are called the *real* and the *imaginary* part.
You can see it as a point in a plane: the real part says how far it is to the right, and the imaginary part how far it is up.

In J, complex numbers are ordinary numbers, and most verbs for arithmetic work with them.

### Writing complex numbers

A `j` separates the two parts, without any spaces:

```j
   3j4 + 1j1
4j5
   2 * 3j4
6j8
   3j4 - 0j6
3j_2
```

The number `0j1` is special, since its square is `_1`:

```j
   0j1 * 0j1
_1
```

For numbers with names, `j.` (complex) puts the two parts together:

```j
   right=: 3
   up=: 4
   right j. up
3j4
```

### Taking them apart

With one argument, `+.` (real and imaginary) gives a list with the two parts:

```j
   +. 3j4
3 4
```

`|` (magnitude) with one argument gives the distance from `0` to the point:

```j
   | 3j4
5
   | _5
5
```

So `| a - b` is the distance between the points `a` and `b`.

### Length and angle

There is another way to describe a point: how far away it is, and in which direction.
`*.` (length and angle) with one argument gives these two numbers:

```j
   *. 0j2
2 1.5708
```

The angle is in *radians*, and it is measured from the right, against the direction of a clock.
Half a turn is π, which is written `1p1` in J, so a quarter turn is `0.5p1`, or `1.5708`.
That is the angle of a point straight up, such as `0j2`.

`r.` (angle) makes the point with a certain angle and the length `1`:

```j
   r. 1
0.540302j0.841471
   | r. 1
1
```

Multiply it by a number to get a different length.

### Rotating

If you multiply two complex numbers, J multiplies their lengths, and *adds* their angles.
`r. angle` has the length `1`, so multiplying by it only turns a point around `0`:

```j
   *. 2 * r. 0.5
2 0.5
   *. (r. 0.25) * 2 * r. 0.5
2 0.75
```

### Small errors

Angles are not exact, so you will often see a very small number where you expect a zero:

```j
   3 * r. 1p1
_3j3.67394e_16
```

`3.67394e_16` means 3.67394 times 10 to the power of `_16`, which is almost `0`.
So this is `_3`, apart from a tiny error.
