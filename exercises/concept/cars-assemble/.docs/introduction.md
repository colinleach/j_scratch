# Introduction

## Conditionals

Inside a definition, `if.` chooses which sentences J runs.

### If and else

`if.` is followed by a test, then `do.`, and then the sentences to run if the test is true.
`else.` starts the sentences for the other case, and `end.` closes the whole `if.`:

```j
ticket_price=: monad define
  if. y < 18 do.
    5
  else.
    12
  end.
)
```

```j
   ticket_price 15
5
   ticket_price 40
12
```

All these words end with a period, and they work only inside a definition.

The result of the verb is the result of the last sentence that J has run, not counting the tests.
Here, that is either `5` or `12`.

### More than two cases

`elseif.` adds another test, and it needs its own `do.`:

```j
ticket_price=: monad define
  if. y < 6 do.
    0
  elseif. y < 18 do.
    5
  elseif. y >: 65 do.
    8
  else.
    12
  end.
)
```

```j
   ticket_price 3
0
   ticket_price 70
8
```

J looks at the tests from top to bottom, and uses the first one that is true.
So `y < 18` does not have to say that `y` is at least `6`.

### Changing a local name

An `if.` can also change a local name, which is made with `=.`, as in the [Basics concept][concept-basics]:

```j
family_price=: monad define
  price=. 12 * y
  if. y > 3 do.
    price=. price - 10
  end.
  price
)
```

```j
   family_price 2
24
   family_price 4
38
```

`price=. price - 10` gives the name a new value.
If the test is not true, and there is no `else.`, nothing happens.

The last line, with only the name, makes `price` the result.
Always end like this after an `if.` that only changes a local name.

### Leaving early

`return.` ends the verb at once.
The result is the sentence before it:

```j
first_or_zero=: monad define
  if. 0 = # y do. 0 return. end.
  {. y
)
```

```j
   first_or_zero 7 8 9
7
   first_or_zero ''
0
```

A short `if.` can be on one line, as here.
This is useful for special cases, such as an empty list, at the start of a verb.

### One test, one answer

The test should give a single `0` or `1`.
If you give it a list, J looks only at the *first* item:

```j
is_large=: monad define
  if. y > 100 do. 1 else. 0 end.
)
```

```j
   is_large 5 500 500
0
```

So `if.` does not work item by item, as arithmetic does.

An empty list counts as true.
If `y` can be empty, test for that first, with `0 = # y`.
