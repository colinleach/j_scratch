# Introduction

## Booleans

J has no special values for true and false.
It uses numbers: `1` means true, and `0` means false.

Three verbs combine these values.

`*.` (and) gives `1` if both arguments are `1`:

```j
   1 *. 1
1
   1 *. 0
0
```

`+.` (or) gives `1` if at least one argument is `1`:

```j
   0 +. 1
1
   0 +. 0
0
```

`-.` (not) takes one argument, and swaps `1` and `0`:

```j
   -. 1
0
   -. 0
1
```

The `.` is part of each name: `*` and `*.` are different verbs.

### Right to left

These verbs follow the same rule as all others: a verb takes everything on its right.
There is no precedence, so take care with `-.` in particular.

```j
   raining=: 1
   windy=: 1
   -. raining +. windy
0
   (-. raining) +. windy
1
```

The first sentence means "not (raining or windy)".
The second means "(not raining) or windy", and needs the parentheses.

If the part with `-.` is on the right, it needs no parentheses:

```j
   windy +. -. raining
1
```
