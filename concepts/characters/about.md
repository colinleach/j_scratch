# About

A string is a list of characters, and a character in J is one byte.
There are 256 different ones, with the codes 0 to 255.

## The alphabet

[`a.` (alphabet)][ref-dict-alphabet] is a noun with all of them, in the order of their codes:

```j
   # a.
256
   a. i. 'AZaz09'
65 90 97 122 48 57
   72 105 33 { a.
Hi!
```

The first 128 are the characters of [ASCII][wiki-ascii]:

| Codes     | Characters              |
| --------- | ----------------------- |
| 0 to 31   | control characters      |
| 32        | the space               |
| 48 to 57  | the digits `0` to `9`   |
| 65 to 90  | the capital letters     |
| 97 to 122 | the small letters       |

`LF`, `CR` and `TAB` are names for the characters 10, 13 and 9.

## Ranges of characters

A [range][concept-ranges] of codes picks a range of characters:

```j
   capitals=: (65 + i. 26) { a.
   capitals
ABCDEFGHIJKLMNOPQRSTUVWXYZ
```

It is worth giving names to the ranges that you use often.

## Calculating with codes

Arithmetic on characters is a *domain error*.
It needs three steps: from characters to codes, the calculation, and back again.

```j
   'A' + 1
|domain error, executing dyad +
|x is character
|   'A'    +1
   (1 + a. i. 'HAL') { a.
IBM
```

This is a common way to write a [Caesar cipher][wiki-caesar], with the help of `|` to start again after `Z`:

```j
   capitals=: (65 + i. 26) { a.
   (26 | 3 + capitals i. 'XYZ') { capitals
ABC
```

If a string of the characters in question is at hand, as in this example, `a.` is not needed.

The value of a digit is its position among the digits:

```j
   '0123456789' i. '2027'
2 0 2 7
```

## Choosing between two characters

The result of a test is a list of `0` and `1`, and there are several ways to use it.

With arithmetic, change the codes only where the test gives `1`:

```j
   word=: 'hello'
   ((a. i. word) - 32 * word e. 'aeiou') { a.
hEllO
```

With a translation table, look up every character in one string, and pick the answer from another.
The extra item at the end is for characters that are not found:

```j
   ('+-*/' i. '3-4') { 'pmtd?'
?m?
```

## Removing characters

[`-.` (less)][ref-dict-less] removes all the items on the right from the list on the left:

```j
   'Room 101' -. '0123456789 '
Room
```

To *keep* only certain characters, use `e.` as a mask, or use `-.` twice:

```j
   ('Room 101' e. '0123456789') # 'Room 101'
101
   'Room 101' -. 'Room 101' -. '0123456789'
101
```

`-.` works on lists of any kind, and the [Sets concept][concept-sets] uses it for boxes.

## Looking at the neighbours

Sometimes the change depends on the character before.
Moving a mask by one place puts the answer about each character next to the one after it:

```j
   text=: 'to be or not'
   ' ' = text
0 0 1 0 0 1 0 0 1 0 0 0
   start=: 1 , }: ' ' = text
   start # text
tbon
```

Here, `start` marks the first letter of every word.

## Beyond ASCII

There are far more than 256 characters in the world.
In J strings, others are written in [UTF-8][wiki-utf-8], with two to four bytes for each one:

```j
   # 'é'
2
   a. i. 'é'
195 169
```

So the verbs above see two characters here, and reversing or cutting such a string can destroy the letter.

[`u:` (unicode)][ref-dict-unicode] converts between UTF-8 and characters that each stand for a whole code point:

```j
   # 7 u: 'é'
1
   3 u: 7 u: 'é'
233
```

`7 u: y` makes a string of wide characters if there is anything outside ASCII, `3 u: y` gives the numbers, and `8 u: y` goes back to UTF-8:

```j
   8 u: |. 7 u: 'été!'
!été
```

[concept-ranges]: https://exercism.org/tracks/j/concepts/ranges
[concept-sets]: https://exercism.org/tracks/j/concepts/sets
[ref-dict-alphabet]: https://www.jsoftware.com/help/dictionary/dadot.htm
[ref-dict-less]: https://www.jsoftware.com/help/dictionary/d121.htm
[ref-dict-unicode]: https://www.jsoftware.com/help/dictionary/duco.htm
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-caesar]: https://en.wikipedia.org/wiki/Caesar_cipher
[wiki-utf-8]: https://en.wikipedia.org/wiki/UTF-8
