# Introduction

## Trains

With `@:`, one verb gets the result of another.
Often you need something else: two results from the *same* argument, which are then put together.
In J, you write three verbs next to each other for that.

### The fork

The mean of a list is its total, divided by its tally:

```j
   mean=: +/ % #
   mean 3 5 4 8
5
```

This is a *fork*.
The verbs on the left and on the right both get the argument, and the verb in the middle gets the two results.
So `mean y` is the same as `(+/ y) % (# y)`.

With two arguments, both outer verbs get both of them:

```j
   8 (+ , -) 3
11 5
```

Without a name, a fork needs parentheses.
`+/ % # 3 5 4 8` would be an ordinary sentence, which J reads from right to left.

### The argument itself

`]` is a verb that returns its argument unchanged.
In a fork, it stands for `y`:

```j
   add_tax=: ] + 0.2&*
   add_tax 50 100
60 120
```

This is `y + 0.2 * y`.

With two arguments, `[` is the left one and `]` is the right one:

```j
   8 ([ , ]) 3
8 3
   weekly=: 7&*@:[ + ]
   2 weekly 3
17
```

`weekly` calculates `(7 * x) + y`.
`@:` and `&` are used before the verbs are put together to a fork, so `7&*@:[` is one part of it.

### Longer trains

A longer row of verbs is called a *train*.
J takes the last three verbs as a fork, and then uses it as the right part of the next fork:

```j
   overview=: # , <./ , >./
   overview 3 5 4 8
4 3 8
```

You can read this as `(# y) , (<./ y) , (>./ y)`.

### The hook

With only *two* verbs, you get a *hook*.
The right verb gets the argument, and the left one gets the argument *and* this result:

```j
   above_lowest=: - <./
   above_lowest 3 5 4 8
0 2 1 5
```

So `above_lowest y` is `y - (<./ y)`.

### Cap

Sometimes you want one verb after another in a train, as with `@:`.
`[:` (cap) at the left of a fork says that there is no left part:

```j
   total_doubled=: [: +/ 2&*
   total_doubled 3 5 4
24
```

This is `+/ 2 * y`, and means the same as `+/ @: (2&*)`.

If you forget the `[:`, you have a hook, which gives a different answer but no error:

```j
   (+/ 2&*) 1 2 3
3 5 7
4 6 8
5 7 9
```

### A noun in a fork

The left part of a fork may also be a noun, which stays the same for every argument:

```j
   greeting=: 'Hello, ' , toupper
   greeting 'Ann'
Hello, ANN
```

The right part cannot be a noun.
