# About

An error in J stops the sentence that is running, and all the verbs that called it, unless one of them catches it.
Other languages call this an *exception*.

## Messages

```j
   1 2 3 + 4 5
|length error, executing dyad +
|shapes 3 and 2 do not conform
|   1 2 3    +4 5
   undefined_name + 1
|value error: undefined_name
|       undefined_name+1
```

The wide space in the last line is just before the part that J was working on.
Everything on the *right* of it has already been evaluated.

In a verb with several lines, the message also gives the name of the verb.

## Numbers

Every kind of error has a number, and `9!:8` gives the list of their names.
Counting starts at 1, so the number is one more than the index.
Each name is in a box, from the [Boxes concept][concept-boxes]:

```j
   2 11 { 9!:8 ''
┌────────────┬─────────────────┐
│domain error│assertion failure│
└────────────┴─────────────────┘
```

| Number | Name           | Number | Name                |
| ------ | -------------- | ------ | ------------------- |
| 3      | *domain error* | 12     | *assertion failure* |
| 6      | *index error*  | 14     | *rank error*        |
| 9      | *length error* | 17     | *stack error*       |
| 10     | *limit error*  | 21     | *value error*       |

*J for C Programmers* explains the reasons for [many of them][ref-jforc-errors].

## Raising errors

[`13!:8`][ref-dict-debug] raises an error with any number.
Without a message on the left, J uses the name of the kind:

```j
   13!:8 (9)
|length error
|       13!:8(9)
   'one item is missing' 13!:8 (9)
|one item is missing
|   'one item is missing'    13!:8(9)
```

You can use other numbers, up to 255, for your own kinds of errors.

Use an existing kind if one fits, such as *domain error* for an argument that a verb cannot use.

## Assert

There are two forms:

- [`assert.`][ref-dict-assert] is a control word, for explicit definitions.
- `assert` is a verb from the standard library, which can also have a message on its left.

```j
   'the list is empty' assert 0 < # ''
|the list is empty: assert
|   'the list is empty'    assert 0<#''
   assert 1 1 1
```

Every number in the result has to be `1`.
If everything is right, `assert` shows nothing useful.

The tests on Exercism use `assert` too.

## Try and catch

[`try.`][ref-dict-try] runs a block, and `catch.` gives the block to run after an error:

```j
to_number=: monad define
  try. 10 % y catch. _1 end.
)
```

```j
   to_number 4
2.5
   to_number 'x'
_1
```

Keep the `try.` part small.
Otherwise it also hides errors that you did not think of, such as a misspelled name, which is a *value error*.

`13!:11 ''` is the number of the last error, and `13!:12 ''` its message.

### An error that you do not know

If you catch an error, but it is not one that you can deal with, raise it again:

```j
careful=: monad define
  try. y { 10 20 30
  catch.
    if. 6 = 13!:11 '' do. 0 return. end.
    (13!:12 '') 13!:8 (13!:11 '')
  end.
)
```

```j
   careful 7
0
```

`careful 'a'` raises the *domain error* again, with the old message inside the new one.

## Adverse

`::` ([adverse][ref-dict-adverse]) is the same idea for a verb, without `try.`.
If the verb on its left raises an error, the one on its right is used instead.
The right side may also be a noun:

```j
   divide=: 10&% :: 'not a number'
   divide 4
2.5
   divide 'x'
not a number
```

## Throw

[`throw.`][ref-dict-throw] leaves verbs without an error, until a `try.` with a `catcht.` receives it:

```j
find_large=: monad define
  if. y > 100 do. throw. end.
  y
)

search=: monad define
  try. find_large y catcht. 'too large' end.
)
```

```j
   search 5
5
   search 500
too large
```

This is a way to stop a long calculation from deep inside, and it is not for mistakes.

## Before you catch

Often you can check the argument first, with an `if.`.
That is clearer than an error that you cause and then catch.
Use `try.` where you cannot know in advance, for example when you read a file.

[ref-dict-adverse]: https://www.jsoftware.com/help/dictionary/d312.htm
[ref-dict-assert]: https://www.jsoftware.com/help/dictionary/cassert.htm
[ref-dict-debug]: https://www.jsoftware.com/help/dictionary/dx013.htm
[ref-jforc-errors]: https://www.jsoftware.com/help/jforc/error_messages.htm
[ref-dict-throw]: https://www.jsoftware.com/help/dictionary/cthrow.htm
[ref-dict-try]: https://www.jsoftware.com/help/dictionary/ctry.htm
