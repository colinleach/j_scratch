# Instructions

In this exercise, you will write a simple calculator.
It can add, multiply and divide two numbers, and it returns a string such as `16 + 51 = 67`.

An operation is a single character: `+`, `*` or `/`.
The two numbers are always whole numbers that are not negative, in a list.

## 1. Find the operation

Define the monad `operation_index`.
Its argument `y` is a single character.
It returns `0` for `+`, `1` for `*` and `2` for `/`.
For every other character, it returns `3`.

```j
   operation_index '*'
1
   operation_index '?'
3
```

## 2. Calculate the result

Define the dyad `compute`, whose arguments are:

- `x`: one of the three operations;
- `y`: a list of two numbers.

It returns the result as an atom.
If the operation is `/`, the second number is never zero.

```j
   '+' compute 16 51
67
   '/' compute 512 4
128
```

## 3. Show the calculation

Define the dyad `show`, with the same arguments as `compute`.
It returns a string with the whole calculation.

```j
   '+' show 16 51
16 + 51 = 67
```

## 4. Compare two numbers

The calculator also has a button that compares numbers.

Define the dyad `compare`.
Both arguments are numbers.
It returns one of three strings: `less` if `x` is less than `y`, `equal` if they are equal, and `greater` if `x` is greater than `y`.

```j
   3 compare 8
less
   8 compare 8
equal
```

## 5. Find the problem

Not every calculation is possible.

Define the dyad `problem`, whose arguments are:

- `x`: a single character, which may be anything;
- `y`: a list of two numbers.

It returns a number as an atom:

- `0` if the calculation is possible;
- `1` if it is a division by zero;
- `2` if `x` is not one of the three operations.

```j
   '*' problem 32 6
0
   '/' problem 512 0
1
   '-' problem 5 0
2
```

## 6. Put it all together

Define the dyad `calculate`, with the same arguments as `problem`.
It returns a string:

- the whole calculation, if it is possible;
- `Division by zero is not allowed.`, if it is a division by zero;
- `Unknown operation.`, if `x` is not one of the three operations.

```j
   '*' calculate 32 6
32 * 6 = 192
   '/' calculate 512 0
Division by zero is not allowed.
   '-' calculate 100 10
Unknown operation.
```
