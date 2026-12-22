# Introduction

## Ranges

`i.` with one argument is called *integers*.
It gives a list of whole numbers that starts at 0:

```j
   i. 5
0 1 2 3 4
```

The argument is the number of items, not the last item.
`i. 0` is an empty list.

With two arguments, `i.` is a different verb, index of, from the [Filtering concept][concept-filtering].

### Other starts and steps

Arithmetic works on a whole list, so you can change the start by adding, and the step by multiplying:

```j
   100 + i. 5
100 101 102 103 104
   10 * i. 5
0 10 20 30 40
   100 + 10 * i. 5
100 110 120 130 140
```

`i.` takes everything on its right as its argument, like any other verb, so you can calculate the number of items:

```j
   i. 2 * 3
0 1 2 3 4 5
```

### Going down

`|.` (reverse) puts the items of a list in the opposite order:

```j
   |. i. 5
4 3 2 1 0
   |. 'stressed'
desserts
```

A negative number after `i.` also counts down to 0:

```j
   i. _5
4 3 2 1 0
```

### Characters

There is no range of characters, but you can use a list of numbers as indexes into a string:

```j
   digits=: '0123456789'
   (3 + i. 4) { digits
3456
```

To go the other way, from a character to its index, use `i.` with two arguments:

```j
   digits i. '7'
7
```
