# Introduction

## Characters

Every character has a number, its *code*.
`a.` (alphabet) is a noun that holds all 256 characters of J, in the order of their codes.

So the index of a character in `a.` is its code, and `i.` (index of) finds it:

```j
   a. i. 'A'
65
   a. i. 'Cab'
67 97 98
```

To go the other way, use the codes as indexes:

```j
   67 97 98 { a.
Cab
```

The capital letters have the codes 65 to 90, and the small letters 97 to 122.
A small letter is always 32 higher than its capital.

### Calculating with characters

Characters cannot be used in arithmetic, but their codes can.
Turn the characters into codes, calculate, and turn the result back:

```j
   (1 + a. i. 'HAL') { a.
IBM
```

A [range][concept-ranges] of codes gives a range of characters:

```j
   (97 + i. 6) { a.
abcdef
```

### Kinds of characters

`e.` (member) tells you for each character whether it is one of a kind:

```j
   'Room 101' e. '0123456789'
0 0 0 0 0 1 1 1
```

`-.` with two arguments is *less*.
It removes from the left side every character that is on the right side:

```j
   'Room 101' -. '0123456789 '
Room
```

### Changing only some characters

The answers from `e.` or `=` are the numbers `0` and `1`, so you can calculate with them.
Multiplying by such a list changes only the places where it has a `1`:

```j
   word=: 'hello'
   word = 'l'
0 0 1 1 0
   ((a. i. word) + 3 * word = 'l') { a.
heooo
```

Here `3` is added to the code of each `l`, and `0` to all the others.

To change the character *after* each match, move the list of `0` and `1` one place to the right.
Add a `0` in front, and leave out the last item:

```j
   0 , 1 0 0 1
0 1 0 0 1
   }: 0 , 1 0 0 1
0 1 0 0
```

[concept-ranges]: https://exercism.org/tracks/j/concepts/ranges
