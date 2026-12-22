# Instructions

A research organization has noticed that some of its younger researchers convert their results to ordinary numbers too early.
The older researchers prefer to calculate with fractions, which are exact.
They ask you for some verbs, so that they can compare the two ways.

An *exact* number in these tasks is a fraction such as `1r3`, or an exact whole number.
An *ordinary* number is what J uses if you do not ask for anything else.
J sees `1r4` and `0.25` as equal, so the tests also look at the kind of the result.

The researchers write their results in two lists of ordinary whole numbers.
In the first, each number says how often an experiment was successful, and in the second, how often it was tried.

## 1. Calculate the exact probabilities

Define the dyad `rationalize`, whose arguments are:

- `x`: a list of successes;
- `y`: a list of trials, with the same length.

It returns a list of exact numbers: the successes, divided by the trials.

```j
   1 2 3 rationalize 4 5 6
1r4 2r5 1r2
```

## 2. Calculate the ordinary probabilities

Define the dyad `probabilities`, with the same arguments as `rationalize`.
It returns the same probabilities as ordinary numbers.

```j
   1 2 3 probabilities 4 5 6
0.25 0.4 0.5
```

## 3. Find the exact mean

Define the dyad `exact_mean`, with the same arguments as `rationalize`.
It returns the mean of the probabilities, as an exact number.

```j
   6 5 9 8 9 exact_mean 21 19 13 25 22
1873629r4754750
```

## 4. Find the exact chance for all of them

The chance that several independent things *all* happen is the product of their probabilities.

Define the dyad `exact_chance`, with the same arguments as `rationalize`.
It returns the product of the probabilities, as an exact number.

```j
   9 8 5 4 3 exact_chance 22 14 19 25 18
12r7315
```

## 5. Count the possible results

If you throw 2 dice with 6 sides each, there are 36 possible results.
With many dice, this number becomes too large for an ordinary whole number.

Define the dyad `count_results`, whose arguments are:

- `x`: the number of sides of each die, an ordinary whole number;
- `y`: the number of dice, an ordinary whole number.

It returns the number of possible results, as an exact number.

```j
   6 count_results 30
221073919720733357899776
```

## 6. Write a report

A report should show the ordinary number.

Define the monad `to_ordinary`.
Its argument `y` is an exact number, or a list of them.
It returns the same as ordinary numbers.

```j
   to_ordinary 1873629r4754750
0.394054
```
