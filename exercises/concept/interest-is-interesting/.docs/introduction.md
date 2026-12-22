# Introduction

## Loops

Loops are rare in J.
Arithmetic already works on whole lists, so a loop over the items is usually not necessary.

But sometimes each step needs the result of the step before, and you do not know how many steps there will be.
Then a loop is a clear solution.

### While

`while.` repeats some sentences as long as a test is true:

```j
halvings=: monad define
  count=. 0
  while. y > 1 do.
    y=. y % 2
    count=. count + 1
  end.
  count
)
```

```j
   halvings 10
4
```

`y` goes from `10` to `5`, `2.5`, `1.25` and `0.625`, and then the test is false.

The words are like those of `if.`, in the [Conditionals concept][concept-conditionals]: a test, `do.`, the sentences, and `end.`.
`=.` gives a new value to a local name, and this also works for `y` itself.

Three things are easy to forget:

- Give the names a value *before* the loop.
- Change something *in* the loop that makes the test false in the end, or the loop will never stop.
- Put the name with the result on the last line.

### For

`for_name.` goes through the items of a list.
You choose the name, which holds a different item in each step:

```j
total_with_tax=: monad define
  total=. 0
  for_price. y do.
    total=. total + 1.2 * price
  end.
  total
)
```

```j
   total_with_tax 10 20 5
42
```

The name is written directly after `for_`, and it is followed by a period.
Within the loop, use it without the period.

There is a second name, which ends with `_index`.
In this example, `price_index` is the position of the item, starting at `0`.
Here, the first item is free, the second costs its price, the third twice its price, and so on:

```j
rising_total=: monad define
  total=. 0
  for_price. y do.
    total=. total + price * price_index
  end.
  total
)
```

```j
   rising_total 10 20 5
30
```

### Repeating a number of times

`i.` (integers), from the [Ranges concept][concept-ranges], makes a list of whole numbers from `0`.
With it, a `for.` loop runs a certain number of times:

```j
powers_of_two=: monad define
  value=. 1
  result=. ''
  for_step. i. y do.
    value=. 2 * value
    result=. result , value
  end.
  result
)
```

```j
   i. 5
0 1 2 3 4
   powers_of_two 5
2 4 8 16 32
```

The result starts as an empty list, and each step adds one item.

### Leaving a loop

`break.` ends the loop at once, and `continue.` goes on with the next item.
Both are usually inside an `if.`:

```j
total_until_zero=: monad define
  total=. 0
  for_n. y do.
    if. n = 0 do. break. end.
    if. n < 0 do. continue. end.
    total=. total + n
  end.
  total
)
```

```j
   total_until_zero 5 _3 4 0 100
9
```

`return.` leaves the whole verb, also from inside a loop.

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
[concept-ranges]: https://exercism.org/tracks/j/concepts/ranges
