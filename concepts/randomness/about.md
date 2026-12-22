# About

`?` gives random numbers, and it is one of the few verbs in J that do not always return the same result for the same argument.

## Roll

`?` (roll) works on each number of its argument:

- for a positive whole number `n`, the result is a whole number from `0` to `n - 1`;
- for `0`, it is a fraction from `0` up to, but not including, `1`.

```j
   ? 100
62
   ? 6 6 6
1 5 0
   ? 0 0
0.38662 0.338598
```

Other numbers, such as `1.5` or `_3`, are a *domain error*.

To get many random numbers, make a list or a table with `$` (reshape) first:

```j
   ? 5 $ 100
9 60 28 92 29
   ? 2 3 $ 0
0.417604 0.687686 0.837773
0.792088 0.465073 0.605581
```

A common mistake is `5 $ ? 100`, which rolls only once, and repeats the same number five times:

```j
   5 $ ? 100
19 19 19 19 19
```

## Ranges

| Range                                      | Expression              |
| ------------------------------------------ | ----------------------- |
| whole numbers from 0 to 9                  | `? 10`                  |
| whole numbers from 5 to 15, with both ends | `5 + ? 11`              |
| fractions from 5 to 15                     | `5 + 10 * ? 0`          |
| numbers from 0 to 1 with one decimal place | `(? 11) % 10`           |

From 5 to 15 there are 11 whole numbers, and not 10.

## Deal

`x ? y` (deal) gives `x` different whole numbers below `y`, in a random order:

```j
   3 ? 10
7 1 6
   5 ? 5
4 3 0 1 2
```

`x` must not be larger than `y`.

If you deal *all* the numbers, you get a random order, which shuffles a list:

```j
   shuffle=: {{ ((# y) ? # y) { y }}
   shuffle 'stardate'
etardats
```

With a smaller number on the left, you get a random sample instead.

## Seeds

The numbers are not really random, but are calculated from a starting value, the *seed*.
In J, it is always the same at the beginning of a session.
So a program gives the same results in every run, unless you change it.

`9!:0 ''` shows how the generator was started, and `9!:1` sets another seed.
Here, `z` only keeps the empty result from being shown, and `]` separates the two numbers, since `1 42` would be a list:

```j
   z=: 9!:1 ] 42
   ? 100 100 100
25 13 25
   z=: 9!:1 ] 42
   ? 100 100 100
25 13 25
```

For different numbers in every run, use the time as the seed, as in `9!:1 ] <. 1e6 * {: 6!:0 ''`.

[`?.`][ref-dict-roll-fixed] has a seed of its own, which it uses again every time:

```j
   ?. 100 100 100
94 56 8
   ?. 100 100 100
94 56 8
```

## Tests for random results

A test cannot know which number will come.
Check instead what is true for *every* result, such as its range or the length of a list, and do this many times.
This checks that a thousand rolls are all from 0 to 5, and that each of them comes at least once:

```j
   rolls=: ? 1000 $ 6
   (i. 6) -: /:~ ~. rolls
1
```

`~.` removes the duplicates, as in the [Sets concept][concept-sets], and `/:~` sorts what is left, as in the [Sorting concept][concept-sorting].

## Secrets

Do not use `?` for passwords or keys.
Its numbers are good enough for games and statistics, but they can be predicted by someone who has seen enough of them.

[concept-sets]: https://exercism.org/tracks/j/concepts/sets
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[ref-dict-roll-fixed]: https://www.jsoftware.com/help/dictionary/d641.htm
