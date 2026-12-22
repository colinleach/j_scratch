# Introduction

## Select Case

If you compare one value with many others, an `if.` with many `elseif.` becomes long.
`select.` is made for this:

```j
wheels=: monad define
  select. y
    case. 'car' do. 4
    case. 'bicycle' do. 2
    case. 'unicycle' do. 1
  end.
)
```

```j
   wheels 'bicycle'
2
```

`select.` is followed by the value, and each `case.` by something to compare it with.
J looks for the first `case.` that is equal, runs its sentences, and then continues after the `end.`.
As with `if.`, the last sentence that ran gives the result.

Strings are compared as a whole, so you do not need `-:`.

### Several values in one case

If several values belong to the same case, join them with `;`:

```j
wheels=: monad define
  select. y
    case. 'car' ; 'bus' ; 'van' do. 4
    case. 'bicycle' ; 'motorcycle' do. 2
  end.
)
```

```j
   wheels 'van'
4
   wheels 'motorcycle'
2
```

The `;` is needed because strings of different lengths cannot be in an ordinary list.
It puts each string into a container of its own, which is called a *box*.
For now, you only need to know how to write such a list.

### Everything else

A `case.` with nothing before the `do.` is for all the other values.
Put it last, since J does not look at the cases after it:

```j
wheels=: monad define
  select. y
    case. 'car' ; 'bus' ; 'van' do. 4
    case. 'bicycle' ; 'motorcycle' do. 2
    case. do. 0
  end.
)
```

```j
   wheels 'boat'
0
```

Without it, the result is an empty value if nothing fits, and J shows nothing.

### Numbers

`select.` works with numbers too, and here `;` also separates the values:

```j
days_in_month=: monad define
  select. y
    case. 2 do. 28
    case. 4 ; 6 ; 9 ; 11 do. 30
    case. do. 31
  end.
)
```

```j
   days_in_month 6
30
   days_in_month 12
31
```

The `;` is necessary here too.
`case. 4 6 9 11 do.` is accepted without an error, but it compares `y` with the whole list, so it never fits a single number.

There is no short way to write "from 4 to 20" in a `case.`.
For ranges, use `if.`, from the [Conditionals concept][concept-conditionals].
You can have an `if.` inside a case, or a `select.` inside an `if.`.

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
