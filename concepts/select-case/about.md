# About

[`select.`][ref-dict-select] compares one value with the values of several cases, and runs the first case that fits.
Like all control words, it can be used only in an explicit definition.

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
   wheels 'van'
4
   wheels 'boat'
0
```

Only one case runs.
There is no need for a `break`, as in C and Java.

## How a case is compared

J puts the value and the cases into [boxes][concept-boxes], if they are not in boxes already, and then looks for the value with `e.`.
Several things follow from this.

- The whole value is compared, with its shape.
- Each box in a `case.` is one possible value.
- `4 5` without a `;` is *one* value, a list of two numbers:

```j
describe=: monad define
  select. y
    case. 1 do. 'one'
    case. 2 ; 3 do. 'two or three'
    case. 4 5 do. 'a list'
    case. do. 'something else'
  end.
)
```

```j
   describe 3
two or three
   describe 4
something else
   describe 4 5
a list
```

### One character

`'S'` is an atom, but a string of length 1 that comes from other code may be a list.
They do not match, although they look the same:

```j
is_stand=: monad define
  select. y
    case. 'S' do. 1
    case. do. 0
  end.
)
```

```j
   is_stand 'S'
1
   is_stand , 'S'
0
```

If both can happen, turn the value into a list first, and write lists in the cases: `select. , y` with `case. , 'S' do.`.

## Falling through

`fcase.` is like `case.`, but afterwards the *next* case runs too, whether it fits or not:

```j
countdown=: monad define
  text=. ''
  select. y
    fcase. 3 do. text=. text , 'three '
    fcase. 2 do. text=. text , 'two '
    case. 1 do. text=. text , 'one '
  end.
  text , 'go'
)
```

```j
   countdown 3
three two one go
   countdown 1
one go
```

This is rarely useful.

## Conditions as cases

The cases can be calculated.
With `1` as the value, the first *condition* that is true is chosen:

```j
size=: monad define
  select. 1
    case. y < 3 do. 'small'
    case. y < 10 do. 'medium'
    case. do. 'large'
  end.
)
```

```j
   size 5
medium
```

An `if.` with `elseif.` does the same, and more people will understand it.

## Looking up values

If the cases only return values, a table is often better than code.
Keep the names in one list, and the values in another:

```j
   names=: 'car' ; 'bicycle' ; 'unicycle'
   counts=: 4 2 1 0
   (names i. < 'bicycle') { counts
2
   (names i. < 'boat') { counts
0
   (names i. 'car' ; 'unicycle' ; 'car') { counts
4 1 4
```

If `i.` does not find anything, it returns the length of `names`, so the last item of `counts` is the default.
This also works for many values at once, which `select.` cannot do.

To choose among verbs by an index, see the [Agenda concept][concept-agenda].

[concept-agenda]: https://exercism.org/tracks/j/concepts/agenda
[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[ref-dict-select]: https://www.jsoftware.com/help/dictionary/csel.htm
