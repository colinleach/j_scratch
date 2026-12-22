# Introduction

## Numbers

J has whole numbers, such as `42`, and *floating-point numbers*, such as `3.14`.
You can mix the two freely, and J changes from one kind to the other when it needs to.

A negative number starts with an underscore, as in `_3` or `_0.5`.

### Arithmetic

The [Basics concept][concept-basics] introduced `+`, `-` and `*`.
Here are five more verbs:

| Verb | Name    | Example    | Result |
| ---- | ------- | ---------- | ------ |
| `%`  | divide  | `7 % 2`    | `3.5`  |
| `^`  | power   | `2 ^ 10`   | `1024` |
| `\|` | residue | `3 \| 7`   | `1`    |
| `<.` | floor   | `<. 3.7`   | `3`    |
| `>.` | ceiling | `>. 3.2`   | `4`    |

Division is `%`, not `/`, and it does not round the result.

`|` (residue) gives the remainder of a division.
Its arguments are in the opposite order from `%`, with the divisor on the left:

```j
   7 % 2
3.5
   2 | 7
1
```

`<.` (floor) rounds down to a whole number, and `>.` (ceiling) rounds up.
Here they have one argument.

As always, evaluation goes from right to left, so `<.` rounds the result of everything on its right:

```j
   <. 7 % 2
3
   100 * 1 + 0.5
150
```

### Whole lists at once

Arithmetic works on [lists][concept-lists] without a loop.
With a list and an atom, the atom is used with every item:

```j
   10 20 30 % 4
2.5 5 7.5
   <. 2.5 5 7.5
2 5 7
```

With two lists of the same length, the first items go together, then the second items, and so on:

```j
   10 20 30 * 1 2 3
10 40 90
```

Lists of different lengths are a *length error*.

A verb that you define with these verbs works on lists as well, and you do not have to do anything special.

[concept-basics]: https://exercism.org/tracks/j/concepts/basics
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
