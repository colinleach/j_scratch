# Introduction

A *polynomial* is a sum of powers of a number, such as `6 - 5x + x²`.
In J, it is simply the list of its *coefficients*, which begins with the one for the lowest power:

```j
   poly=: 6 _5 1
```

If a power is missing, its coefficient is `0`, so `x² - 4` is `_4 0 1`.

## Values

`p.` (polynomial) with two arguments gives the value of the polynomial on its left for a number, or for each number of a list:

```j
   poly p. 5
6
   poly p. 0 1 2 3
6 2 0 0
```

For 5, this is `6 - 25 + 25`, calculated from left to right as in school.

## Roots

The *roots* are the numbers for which the value is `0`.
`p.` (roots) with one argument finds them:

```j
   p. poly
┌─┬───┐
│1│3 2│
└─┴───┘
```

The result has two boxes, which are places that can each hold a value of any shape.
The first holds the last coefficient, and the second the list of roots.
So `6 - 5x + x²` is the same as `1 × (x - 3) × (x - 2)`.

`{:` takes the last box, and `>` opens it, to get only the roots:

```j
   > {: p. poly
3 2
```

Going back is just as easy, with the same verb:

```j
   p. p. poly
6 _5 1
```

## Derivatives

`p..` (polynomial derivative) gives the coefficients of the derivative:

```j
   p.. poly
_5 2
```

This is `-5 + 2x`.
