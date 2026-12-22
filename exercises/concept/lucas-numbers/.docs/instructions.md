# Instructions

You have just seen a video about the *Lucas numbers*, and now you want to calculate them yourself.

The first two Lucas numbers are `2` and `1`.
After that, each number is the sum of the two numbers before it:

```text
2 1 3 4 7 11 18 29 ...
```

## 1. Take one step

To find the next number, you only need the last two.

Define the monad `next_pair`.
Its argument `y` is a list of two neighbors in the sequence.
It returns the next two neighbors: the second number of `y`, and the sum of both.

```j
   next_pair 2 1
1 3
   next_pair 3 4
4 7
```

## 2. Find one Lucas number

Define the monad `lucas_number`.
Its argument `y` is an index, which is `0` for the first number of the sequence.
It returns the Lucas number with this index, as an atom.

```j
   lucas_number 0
2
   lucas_number 6
18
```

## 3. Generate the sequence

Define the monad `generate`.
Its argument `y` is a whole number that is at least 1.
It returns a list with the first `y` Lucas numbers.

```j
   generate 8
2 1 3 4 7 11 18 29
```

## 4. Look at the ratios

If you divide a Lucas number by the one before it, you get a *ratio*.
There is a rule that gives the next ratio directly: divide 1 by the ratio, and add 1.

Define the monad `next_ratio`.
Its argument `y` is a ratio.
It returns the next ratio.

```j
   next_ratio 2
1.5
```

## 5. List the ratios

You can start with any ratio, and you want to see where this goes.

Define the dyad `ratios`, whose arguments are:

- `x`: the number of ratios, which is at least 1;
- `y`: the first ratio.

It returns a list with `x` ratios, beginning with the first one.

```j
   6 ratios 1
1 2 1.5 1.66667 1.6 1.625
```

## 6. Find the final ratio

After many steps, the ratio does not change any more.

Define the monad `final_ratio`.
Its argument `y` is the first ratio, which is greater than 0.
It returns the ratio that no longer changes.

```j
   final_ratio 1
1.61803
```

This number is called the *golden ratio*.

## 7. Take a step only if there is room

Define the dyad `limited_step`, whose arguments are:

- `x`: a limit;
- `y`: a list of two neighbors in the sequence.

It returns the next two neighbors if both of them are at most `x`.
Otherwise it returns `y` unchanged.

```j
   10 limited_step 3 4
4 7
   10 limited_step 4 7
4 7
```

## 8. Find the largest number within a limit

Define the monad `largest_lucas`.
Its argument `y` is a limit, which is at least 3.
It returns the largest Lucas number that is at most `y`, as an atom.

```j
   largest_lucas 10
7
```
