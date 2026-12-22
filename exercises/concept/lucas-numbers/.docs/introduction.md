# Introduction

## Power

`^:` (power) uses a verb several times.
Each time, the verb gets the result of the time before.

### A number of times

The number on the right of `^:` says how often:

```j
   double=: 2&*
   double double double 5
40
   double^:3 (5)
40
```

The parentheses keep `3` and `5` apart, since `3 5` would be a list.
Without them, there is no error: J only shows the verb `double^:3 5`, and no result.
A name does the same, so inside a definition you often do not need them:

```j
   after_days=: {{ double^:y 5 }}
   after_days 3
40
```

With two arguments, the left one is the same every time:

```j
   2 *^:3 (5)
40
```

### Every step

If you give a *list* of numbers, you get the result for each of them.

`i.` with one argument makes a list of whole numbers that starts at `0`.
With it, you can see every step from the start:

```j
   i. 5
0 1 2 3 4
   double^:(i. 5) 5
5 10 20 40 80
```

The first result is for zero times, which is the argument itself.

### If something is true

Comparisons give `0` or `1`, and these are also numbers of times.
So `^:` with a test uses the verb once, or not at all:

```j
   double_if_small=: {{ double^:(y < 10) y }}
   double_if_small 7
14
   double_if_small 12
12
```

### Until nothing changes

`_` alone, without a digit after it, means infinity.
With it, J uses the verb until the result does not change any more:

```j
   double_if_small^:_ (3)
12
```

This goes from `3` to `6` and `12`, and then `12` stays `12`.

Take care: if the result never stops changing, neither does J.
In a session, you can interrupt it with the `Ctrl` and `C` keys.

### More than one value

The verb has only one argument that changes, but this can be a list.
Here, the first number counts down, and the second one adds up all the numbers on the way:

```j
   count_down=: {{ ((0 { y) - 1) , +/ y }}
   count_down 4 0
3 4
   count_down^:4 (4 0)
0 10
```

The list is called the *state*.
At the end, take what you need from it.

With a *list* of times, such a state gives a table, with one row for each time.
Tables come later, so use a single number of times here.
