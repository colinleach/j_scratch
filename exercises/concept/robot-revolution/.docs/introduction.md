# Introduction

## Matrix Algebra

In mathematics, a table of numbers is called a *matrix*.
Matrices are used to turn and move points, and to solve equations.

### The matrix product

`*` multiplies two tables number by number, as you have seen.
The *matrix product* is different, and J writes it as `+/ . *`:

```j
   a=: 2 2 $ 1 2 3 4
   b=: 2 2 $ 5 6 7 8
   a +/ . * b
19 22
43 50
```

For each number of the result, a row of `a` is multiplied by a column of `b`, and then the products are added up.
The first one is `(1 * 5) + 2 * 7`, which is `19`.

The space before the `.` is necessary, since `/.` means something else.
Without it, there is often no error, but a wrong result.

It is useful to give the matrix product a name:

```j
   mp=: +/ . *
   a mp b
19 22
43 50
   b mp a
23 34
31 46
```

As you see, the order matters.
The number of columns on the left has to be the same as the number of rows on the right.

One of the arguments can also be a list:

```j
   a mp 10 20
50 110
```

### The identity matrix

The *identity matrix* has a `1` where the row and the column have the same number, and a `0` everywhere else.
Multiplying by it changes nothing.

```j
   =/~ i. 3
1 0 0
0 1 0
0 0 1
   a mp =/~ i. 2
1 2
3 4
```

`=/~` compares each number of a list with each number of the same list.
This `/` is not insert: with two arguments, it makes a table of all the pairs, and the `~` uses the same list for both.
Here, the list is `0 1 2`.

### The inverse

`%.` (matrix inverse) with one argument gives the matrix that undoes the multiplication:

```j
   m=: 2 2 $ 2 1 1 1
   %. m
 1 _1
_1  2
   (%. m) mp m
1 0
0 1
```

With two arguments, `%.` (matrix divide) solves equations.
`y %. m` finds the value `z` for which `m mp z` is `y`.
`y` can be a list or a table:

```j
   10 7 %. m
3 4
   m mp 3 4
10 7
```

So 3 and 4 solve the two equations `(2 * p) + 1 * q` is `10` and `(1 * p) + 1 * q` is `7`.

### The determinant

`-/ . *` with one argument gives the *determinant*, a single number:

```j
   -/ . * m
1
   -/ . * 2 2 $ 1 2 2 4
0
```

If it is `0`, the matrix has no inverse.
`%.` then usually raises an error, but for some larger matrices the result is full of `_.` instead, which means "not a number".
So check the determinant first.

### Comparing matrices

`-:` (match) says whether two matrices are the same as a whole, with a single `0` or `1`:

```j
   (=/~ i. 2) -: (%. m) mp m
1
```
