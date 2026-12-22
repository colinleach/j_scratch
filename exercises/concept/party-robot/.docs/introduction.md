# Introduction

## Formatting

### Numbers to strings

A number and a [string][concept-strings] cannot be joined directly.
`":` (format) turns a number into a string first:

```j
   ": 42
42
   # ": 42
2
   'Room ' , ": 42
Room 42
   (": 42) , ' rooms'
42 rooms
```

It looks the same on the screen, but the tally shows that it is now a list of two characters.

With a list of numbers, `":` puts spaces between them:

```j
   'Winners: ' , ": 7 12 30
Winners: 7 12 30
```

### Choosing the format

A left argument chooses the width and the number of decimals, with a `j` between them.
The number is rounded, and spaces are added on the left:

```j
   8j2 ": 3.14159
    3.14
```

With `0` as the width, the string is just as long as it needs to be:

```j
   0j2 ": 3.14159
3.14
   0j2 ": 5
5.00
```

### Filling up with zeros

J has no format for this, but the verbs for [lists][concept-lists] can do it.
Put enough zeros in front, and take the characters that you need from the end.
With a negative number on the left, `{.` (take) takes items from the end:

```j
   '0000' , ": 42
000042
   _5 {. '0000' , ": 42
00042
```

### Strings to numbers

`".` (numbers) with a left argument reads numbers from a string.
The left argument is the value to use for anything that is not a number:

```j
   0 ". '42'
42
   1 + 0 ". '10 20 30'
11 21 31
   0 ". '10 x 30'
10 0 30
```

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
