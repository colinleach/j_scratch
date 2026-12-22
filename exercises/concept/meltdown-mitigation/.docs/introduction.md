# Introduction

## Comparison

Six verbs compare two numbers.
The result is `1` for true or `0` for false, as in the [Booleans concept][concept-booleans]:

| Verb | Name             | Example   | Result |
| ---- | ---------------- | --------- | ------ |
| `=`  | equal            | `3 = 4`   | `0`    |
| `~:` | not equal        | `3 ~: 4`  | `1`    |
| `<`  | less than        | `3 < 4`   | `1`    |
| `>`  | larger than      | `3 > 4`   | `0`    |
| `<:` | less or equal    | `4 <: 4`  | `1`    |
| `>:` | larger or equal  | `3 >: 4`  | `0`    |

Take care: the second character is a colon.
`<=` and `>=` do not exist in J, but they give a wrong answer instead of an error:

```j
   3 <= 5
0
   3 <: 5
1
```

Comparisons ignore the tiny errors of floating-point arithmetic, so `1100 = 1000 * 1.1` is `1`.

### Combining comparisons

A comparison takes everything on its right, so a comparison on the left of another verb needs parentheses:

```j
   age=: 15
   (age >: 13) *. age <: 19
1
```

Do not write `13 <: age <: 19`.
J would first work out `age <: 19`, which is `1`, and then compare `13` with that.

### Comparing lists

Comparisons work item by item, as arithmetic does in the [Numbers concept][concept-numbers].
The result is a list of `0` and `1`:

```j
   3 8 5 7 > 5
0 1 0 1
   3 8 5 7 = 3 9 5 7
1 0 1 1
```

`-:` (match) compares two values as a whole, and always gives a single `1` or `0`.
The lists may have different lengths:

```j
   3 8 5 -: 3 8 5
1
   3 8 5 -: 3 8
0
```

### Calculating with the result

`0` and `1` are ordinary numbers, so you can use a comparison in arithmetic:

```j
   10 + 5 * age > 12
15
   (age > 12) + age > 17
1
```

The second sentence counts how many of the two comparisons are true.

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-numbers]: https://exercism.org/tracks/j/concepts/numbers
