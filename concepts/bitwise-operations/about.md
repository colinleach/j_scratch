# About

[Bitwise operations][wiki-bitwise] treat a whole number as a row of 64 bits.
They are needed for file formats, network protocols, checksums and encryption, and they are very fast.

## Seeing the bits

```j
   #: 10
1 0 1 0
   #. 1 0 1 0
10
   #: 1 2 10
0 0 0 1
0 0 1 0
1 0 1 0
```

For a list, [`#:` (antibase)][ref-dict-antibase] gives a table with one row for each number, all of the same length.
With a list on the left, you choose the number of bits yourself:

```j
   2 2 2 2 2 2 2 2 #: 10
0 0 0 0 1 0 1 0
   2 2 2 #: 10
0 1 0
```

If there are too few, the first bits are lost without an error.

Both verbs work with other bases too, and even with a mixture of them, such as hours, minutes and seconds:

```j
   24 60 60 #: 3725
1 2 5
   24 60 60 #. 1 2 5
3725
```

## Writing numbers in another base

A `b` between two parts of a number means "in base", with letters for the digits from 10:

```j
   2b1010
10
   16bff
255
   hfd 255
ff
```

`hfd` (hexadecimal from decimal), from the standard library, goes the other way, and `dfh` is its opposite.

## The verbs

| Verb    | Use                       | Name                              |
| ------- | ------------------------- | --------------------------------- |
| `17 b.` | `x (17 b.) y`             | and                               |
| `22 b.` | `x (22 b.) y`             | exclusive or                      |
| `23 b.` | `x (23 b.) y`             | or                                |
| `26 b.` | `26 b. y`                 | not                               |
| `32 b.` | `x (32 b.) y`             | rotate                            |
| `33 b.` | `x (33 b.) y`             | shift, filling with `0`           |
| `34 b.` | `x (34 b.) y`             | shift, keeping the sign           |

They are verbs like any other, so they also work with `/` (insert):

```j
   17 b./ 12 10 15
8
```

## Where the numbers come from

There are 16 ways to combine two bits, and [`b.` (boolean)][ref-dict-boolean] has all of them.
Write down the results for `0 0`, `0 1`, `1 0` and `1 1`, in this order.
For *and*, they are `0 0 0 1`, which is `1` in binary; add 16, and you have `17`.

```j
   16 + #. 0 0 0 1
17
   16 + #. 0 1 1 1
23
   16 + #. 0 1 1 0
22
```

Without the 16, the verbs work on the booleans `0` and `1` only, so `1 b.` does the same as `*.` from the [Booleans concept][concept-booleans]:

```j
   0 0 1 1 (1 b.) 0 1 0 1
0 0 0 1
```

## Negative numbers

Negative numbers are stored as the [two's complement][wiki-complement], so all the bits of `_1` are `1`, and `26 b. y` is `_1 - y`:

```j
   26 b. 5
_6
```

The two ways of shifting differ only for negative numbers:

```j
   _1 (34 b.) _40
_20
   _1 (33 b.) _40
9223372036854775788
```

For a 64-bit `long` in Java, `33 b.` is like `>>>`, and `34 b.` is like `>>`.
In J, one verb shifts in both directions, and the number of places is on the left.

`#:` with one argument does not show the 64 bits of a negative number:

```j
   #: _1
1
   #: _3
0 1
```

## Common mistakes

- `12 17 b. 10` is an error, because `12 17` is read as a list.
  Use a name or parentheses.
- `*.` and `+.` are not bitwise: for numbers other than `0` and `1`, they give the least common multiple and the greatest common divisor.

```j
   12 *. 10
60
   12 +. 10
2
```

- The arguments have to be whole numbers.
  Others are a *domain error*.

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[ref-dict-antibase]: https://www.jsoftware.com/help/dictionary/d402.htm
[ref-dict-boolean]: https://www.jsoftware.com/help/dictionary/dbdotn.htm
[wiki-bitwise]: https://en.wikipedia.org/wiki/Bitwise_operation
[wiki-complement]: https://en.wikipedia.org/wiki/Two%27s_complement
