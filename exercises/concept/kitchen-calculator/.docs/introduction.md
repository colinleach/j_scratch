# Introduction

## Under

Many things that you do can also be undone: you open a door and close it, or you convert an amount to another currency and back.
J knows how to undo many of its verbs.

### The inverse

`^:_1` after a verb gives its *inverse*, the verb that undoes it:

```j
   hours_to_minutes=: 60&*
   hours_to_minutes 2
120
   hours_to_minutes^:_1 (120)
2
```

The parentheses keep `_1` and `120` apart, since `_1 120` would be a list.
Without them, there is no error: J only shows the verb `hours_to_minutes^:_1 120`, and no result.
If you give the inverse a name, you do not need them:

```j
   to_hours=: hours_to_minutes^:_1
   to_hours 90
1.5
```

J also finds the inverse of a chain, if it can undo every step:

```j
   to_fahrenheit=: (32&+) @: (1.8&*)
   to_fahrenheit 100
212
   to_celsius=: to_fahrenheit^:_1
   to_celsius 212 32
100 0
```

So you write each formula only once.

### Under

Often you want to go somewhere, do something there, and come back.
For example, how many hours are 1.5 hours and 15 minutes?
You convert to minutes, add 15, and convert back to hours.

`&.` (under) does all this:

```j
   add_quarter=: (15&+)&.hours_to_minutes
   add_quarter 1.5
1.75
```

`f&.g y` uses `g` first, then `f`, and then the inverse of `g`.
You can read it as "`f`, under the conversion `g`".

This is useful for more than numbers.
`":` (format) turns a number into a string, and its inverse makes a number again.
Between the two, `|.` (reverse) puts the digits in the opposite order:

```j
   |.&.": 1234
4321
```

### Your own inverse

J cannot undo every verb.
An explicit definition is too difficult for it:

```j
   next=: {{ y + 1 }}
   next^:_1 (5)
|domain error, executing monad next^:_1
|       next^:_1(5)
```

With `:.` (obverse), you can tell J the inverse.
The verb is on the left, and the verb that undoes it is on the right:

```j
   next=: {{ y + 1 }} :. {{ y - 1 }}
   next 5
6
   next^:_1 (5)
4
```

After that, `^:_1` and `&.` work with it, as with any other verb.
