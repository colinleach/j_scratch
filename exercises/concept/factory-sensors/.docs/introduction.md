# Introduction

## Errors

If J cannot run a sentence, it stops and reports an *error*.
Your own verbs can do the same, and they can also deal with errors in other verbs.

### Reading an error message

```j
   1 2 3 + 4 5
|length error, executing dyad +
|shapes 3 and 2 do not conform
|   1 2 3    +4 5
```

The first line says what kind of error it is.
The last line shows the sentence, with a wide space in front of the part that could not run.
After an error inside a verb, J may add the line `Press ENTER to inspect`, which you can ignore.

These are some common kinds, with their numbers:

| Number | Kind           | Usual reason                                  |
| ------ | -------------- | --------------------------------------------- |
| 3      | *domain error* | a verb cannot use this value                  |
| 6      | *index error*  | there is no item with this index              |
| 9      | *length error* | two lists have different lengths              |
| 10     | *limit error*  | something is larger than a limit in J         |
| 21     | *value error*  | a name has no value                           |

### Raising an error

If a verb gets an argument that makes no sense, it is better to stop than to return something wrong.
`13!:8` raises an error, with your message on the left, and the number of the kind on the right:

```j
half_price=: monad define
  if. y < 0 do. 'a price cannot be negative' 13!:8 (3) end.
  y % 2
)
```

```j
   half_price 10
5
   half_price _4
|a price cannot be negative: half_price
|   'a price cannot be negative'    13!:8(3)
```

`13!:8` is a verb with an unusual name.
The parentheses around `3` keep the two numbers apart.

Nothing after the error runs, so there is no result.

### Assert

`assert.` is a short way to say what must be true:

```j
half_price=: monad define
  assert. y >: 0
  y % 2
)
```

```j
   half_price _4
|assertion failure in half_price
|the result was expected to be all 1
|       y>:0
```

It always raises an *assertion failure*, and you cannot choose the message.

### Dealing with errors

`try.` runs some sentences.
If one of them raises an error, J does not stop, but continues after `catch.`:

```j
safe_half=: monad define
  try.
    half_price y
  catch.
    0
  end.
)
```

```j
   safe_half 10
5
   safe_half _4
0
```

If there is no error, the part after `catch.` does not run.

### Which error was it?

In the `catch.` part, `13!:11 ''` returns the number of the error.
With an `if.`, from the [Conditionals concept][concept-conditionals], you can treat each kind in its own way:

```j
describe=: monad define
  try.
    y { 10 20 30
  catch.
    if. 6 = 13!:11 '' do.
      'there is no such item'
    else.
      'this is not an index'
    end.
  end.
)
```

```j
   describe 1
20
   describe 7
there is no such item
   describe 'a'
this is not an index
```

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
