# Introduction

## Bitwise Operations

A computer stores a whole number as a row of *bits*, each of which is `0` or `1`.
J has verbs to see these bits, and to change them.

### Seeing the bits

`#:` (antibase) with one argument gives the bits of a number, and `#.` (base) makes a number from its bits:

```j
   #: 10
1 0 1 0
   #. 1 0 1 0
10
```

The last bit counts for 1, the one before it for 2, then 4, 8 and so on, so `1 0 1 0` is `8 + 2`.

`#: y` gives only as many bits as the number needs.
For a fixed number of bits, put a `2` for each of them on the left:

```j
   2 2 2 2 2 2 #: 10
0 0 1 0 1 0
```

### Combining two numbers

`b.` with a number on its left makes a verb that combines two numbers bit by bit:

| Verb    | Name           | A bit of the result is `1` if        |
| ------- | -------------- | ------------------------------------ |
| `17 b.` | *and*          | the bit is `1` in both numbers       |
| `23 b.` | *or*           | the bit is `1` in at least one       |
| `22 b.` | *exclusive or* | the bit is `1` in exactly one        |

These numbers are hard to remember, so give the verbs a name:

```j
   bit_and=: 17 b.
   bit_or=: 23 b.
   bit_xor=: 22 b.
   12 bit_and 10
8
   12 bit_or 10
14
   12 bit_xor 10
6
```

Write the numbers under each other to see why:

```text
12           1 1 0 0
10           1 0 1 0
and          1 0 0 0
or           1 1 1 0
exclusive or 0 1 1 0
```

Without a name, the verb needs parentheses, as in `12 (17 b.) 10`.

One of the two numbers is often called a *mask*, because it chooses the bits that something happens to.
The order of the arguments does not matter for these three verbs.

### Turning all the bits around

`26 b.` (not) has only one argument, and changes every `0` to `1`, and every `1` to `0`:

```j
   bit_not=: 26 b.
   bit_not 10
_11
```

The result is negative, since the number has 64 bits, and all the zeros in front of it have changed too.
This is useful together with `bit_and`:

```j
   15 bit_and bit_not 10
5
```

### Shifting

`33 b.` (shift) moves all the bits.
The number of places is on the left: positive numbers move the bits to the left, and negative numbers to the right.

```j
   shift=: 33 b.
   2 shift 5
20
   _2 shift 20
5
   _1 shift 5
2
```

If the number of places has a name, change its sign with `-`, as in the [Numbers concept][concept-numbers]:

```j
   places=: 2
   (- places) shift 20
5
```

The `_` belongs only to a written number: `_places` is an *ill-formed number*, and stops the whole file from loading.

The new places are filled with `0`, and bits that fall off at the end are lost.

All these verbs work with lists too:

```j
   12 bit_and 1 4 10
0 4 8
```
