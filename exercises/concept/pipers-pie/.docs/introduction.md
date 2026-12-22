# Introduction

## Recursion

A verb can use itself.
This is called *recursion*, and it is useful if a problem has a smaller problem of the same kind inside it.

### A verb that calls itself

The sum of the numbers from 1 to 5 is 5, plus the sum of the numbers from 1 to 4:

```j
sum_to=: monad define
  if. y = 0 do.
    0
  else.
    y + sum_to y - 1
  end.
)
```

```j
   sum_to 5
15
```

Every recursive verb needs two parts:

- The *base case* is so simple that the answer is known.
  Here it is `0`, for which the sum is `0`.
- The *recursive case* makes the problem smaller, and uses the verb again.
  Here the smaller problem is `y - 1`.

This is what J calculates:

```text
sum_to 3
3 + sum_to 2
3 + 2 + sum_to 1
3 + 2 + 1 + sum_to 0
3 + 2 + 1 + 0
```

Remember that J works from right to left, so `sum_to y - 1` is `sum_to (y - 1)`.
If the recursive call is on the *left* of another verb, it needs parentheses.

### Recursion on a list

A list has a first item, `{.`, and a rest, `}.`.
The rest is a shorter list, so the empty list is the base case:

```j
total=: monad define
  if. 0 = # y do. 0 return. end.
  ({. y) + total }. y
)
```

```j
   total 7 1 4
12
```

With `return.`, from the [Conditionals concept][concept-conditionals], the base case can be a line at the top.

### If it does not end

If the base case is missing, or if the calls never get there, the verb calls itself again and again.
J stops this with a *stack error*:

```j
endless=: monad define
  y + endless y + 1
)
```

```j
   endless 1
|stack error: endless
|   y+    endless y+1
```

A verb that works, but needs too many calls, gives the same error.
A few thousand calls are possible.

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
