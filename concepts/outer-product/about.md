# About

Using a verb on every item of one list with every item of another is called an [*outer product*][wiki-outer-product].
In other languages, it takes two loops, one inside the other.

## Table

The adverb [`/`][ref-dict-table] has two meanings.
With one argument, `+/ y` is insert, from the [Insert and Scan concept][concept-insert-and-scan].
With two, `x +/ y` is *table*:

```j
   1 2 3 */ 10 20 30 40
10 20 30  40
20 40 60  80
30 60 90 120
```

The shape of the result is the shape of `x`, followed by the shape of `y`:

```j
   $ 1 2 3 */ 10 20 30 40
3 4
```

If one of the arguments is an atom, the result is only a list, and the `/` makes no difference.

## A list with itself

`~` with one argument uses it on both sides, as the [Sorting concept][concept-sorting] explains.
Together, `/~` makes a table of a list with itself:

```j
   */~ 1 2 3 4
1 2  3  4
2 4  6  8
3 6  9 12
4 8 12 16
   =/~ i. 3
1 0 0
0 1 0
0 0 1
   <:/~ i. 4
1 1 1 1
0 1 1 1
0 0 1 1
0 0 0 1
```

The second of these is the identity matrix, which the [Matrix Algebra concept][concept-matrix-algebra] uses.

## Asking about all the pairs

A comparison gives a table of `0` and `1`, and the usual verbs can sum it up.
Here are the prices of three products, and the budgets of three customers:

```j
   prices=: 5 9 12
   budgets=: 4 10 20
   prices <:/ budgets
0 1 1
0 1 1
0 0 1
   +/ prices <:/ budgets
0 2 3
   +/ , prices <:/ budgets
5
```

The totals of the columns say how many products each customer can afford, and the last result counts all the pairs.

To find *which* pairs have a `1`, use the indexes in the list, and calculate the row and the column from them:

```j
   places=: I. , prices <:/ budgets
   places
1 2 4 5 8
   <. places % 3
0 0 1 1 2
   3 | places
1 2 1 2 2
```

## Verbs that work on whole lists

`*`, `+` and the comparisons work on single numbers, so `/` gives them one number from each side.
A verb such as `,` works on whole lists, and `/` then has nothing to do:

```j
   1 2 */ 10 20
10 20
20 40
   1 2 ,/ 10 20
1 2 10 20
```

The same is true of the verbs that you define yourself, even if they only calculate with numbers:

```j
   weighted=: {{ x + 10 * y }}
   1 2 weighted 3 4
31 42
   1 2 weighted/ 3 4
31 42
```

This is a common surprise.
To make such a verb work on single numbers, add `"0`, which the [Rank concept][concept-rank] explains:

```j
   1 2 weighted"0/ 3 4
31 41
32 42
```

## Size

The result has as many numbers as the product of the two lengths, so a table of two long lists can need a lot of memory.
For example, two lists with 100 000 numbers would give a table of 10 000 000 000 numbers.
To look values up, `i.` and `e.`, from the [Filtering concept][concept-filtering], are much faster than a table of comparisons.

## Polynomials

Multiplying two polynomials also starts with such a table, as the [Polynomials concept][concept-polynomials] shows.

[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-matrix-algebra]: https://exercism.org/tracks/j/concepts/matrix-algebra
[concept-polynomials]: https://exercism.org/tracks/j/concepts/polynomials
[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[ref-dict-table]: https://www.jsoftware.com/help/dictionary/d420.htm
[wiki-outer-product]: https://en.wikipedia.org/wiki/Outer_product
