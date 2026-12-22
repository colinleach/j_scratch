# About

`if.` belongs to the [control words][ref-dict-if], which can be used only in explicit definitions.
They all end with a period: `if.`, `do.`, `else.`, `elseif.`, `end.` and `return.`.

Experienced J programmers do not need them often, because a calculation on a whole list often makes a choice unnecessary.
They are useful for special cases, and for steps that must not run at all in some situations.

## The parts of an `if.`

```j
ticket_price=: monad define
  if. y < 6 do.
    0
  elseif. y < 18 do.
    5
  else.
    12
  end.
)
```

- `if.` and `elseif.` need a test and a `do.`.
- `elseif.` and `else.` are optional.
- There is only one `end.`, for the whole `if.`.

Line breaks are allowed after every control word, but they are not necessary:

```j
ticket_price=: {{ if. y < 18 do. 5 else. 12 end. }}
```

An `else.` after an `elseif.` is allowed in current versions of J.
In older code, you may see `elseif. do.`, with an empty test, in place of `else.`.

## The result

The result of a verb is the result of the last sentence that ran, not counting the tests.
If no sentence ran, the result is an empty list with a strange shape:

```j
nothing=: {{ if. y > 3 do. 'big' end. }}
```

```j
   $ nothing 2
0 0
```

So a verb should have a result in every case.

Also take care that the last sentence is the right one:

```j
wrong=: monad define
  price=. 12 * y
  if. y > 3 do. price=. price - 10 end.
)
```

It seems to work, but it relies on the assignment being the last sentence.
A line with only `price` at the end makes this clear.

## What counts as true

J looks at the *first* item of the test, and at nothing else:

- `0` is false, and every other number is true;
- an *empty* test is true;
- text is true as well.

```j
check=: {{ if. y do. 'true' else. 'false' end. }}
```

```j
   check 0 1 1
false
   check 7
true
   check ''
true
```

An empty test is a common surprise, for example if you compare with an empty list.

To ask about a whole list, make one value from it.
`-:` (match) does this, and so do `*./` (all) and `+./` (any), from the [Insert and Scan concept][concept-insert-and-scan]:

```j
all_positive=: {{ if. *./ y > 0 do. 'yes' else. 'no' end. }}
```

```j
   all_positive 3 0 5
no
```

## Both sides are always evaluated

`*.` (and) does not stop if its first argument is false.
In Python and JavaScript, `and` and `&&` do.

So this test does not protect the second part from the case that the first part looks for:

```j
starts_with_five=: {{ if. (0 < # y) *. 5 = {. y do. 'yes' else. 'no' end. }}
```

Here it does no harm, since `{.` of an empty list gives a fill value (`0`, or a space for `''`), but with other verbs you get an error.
If the second test must not run, use an `if.` inside another `if.`, or `return.` before it.

## Local and global names

`=.` in a definition makes a local name, and `=:` a global one, which other verbs can see and change.
Global names make a program harder to understand, so use `=.` unless you need the other.

Several names in quotes unpack a list:

```j
area=: monad define
  'width height'=. y
  width * height
)
```

```j
   area 3 5
15
```

## Choosing without `if.`

A test gives a number, which has several uses that also work for whole lists.

*Arithmetic*: multiply by the result of a test.

```j
   prices=: 5 20 12
   prices - 3 * prices > 10
5 17 9
```

*Indexing*: use the result of a test as the index.

```j
   (prices > 10) { 100 200
100 200 200
```

*Limits*: `<.` (lesser of) and `>.` (larger of) keep a number in a range.

```j
   0 >. 10 <. _3 7 15
0 7 10
```

*Intervals*: `I.` (interval index) with two arguments finds the position of a number between limits.
Here, up to `5` is `0`, up to `17` is `1`, and so on:

```j
   5 17 64 I. 3 5 6 17 40 70
0 0 1 1 2 3
   (5 17 64 I. 3 6 40 70) { 0 5 12 8
0 5 12 8
```

For a choice between verbs, see the [Agenda concept][concept-agenda], and for many values of one thing, see the [Select Case concept][concept-select-case].

[concept-agenda]: https://exercism.org/tracks/j/concepts/agenda
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-select-case]: https://exercism.org/tracks/j/concepts/select-case
[ref-dict-if]: https://www.jsoftware.com/help/dictionary/cif.htm
