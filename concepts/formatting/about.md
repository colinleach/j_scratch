# About

A J session shows a value as text, but the value itself is still a number.
To put a number into a [string][concept-strings], you have to format it yourself.

## Format

[`":` (format)][ref-dict-format] with one argument gives the characters that J would show:

```j
   ": 42
42
   'Room ' , ": 42
Room 42
   ": _1.5
_1.5
```

A table, from the [Tables concept][concept-tables], gives a table of characters.
A string stays as it is, so using `":` on something that may be a string or a number is safe.

`":` shows at most 6 significant digits of a floating-point number, like the session:

```j
   ": 1234567.891
1.23457e6
```

A number after `":` with `!.`, as in `":!.10`, asks for more:

```j
   ":!.10 (1234567.891)
1234567.891
```

## Width and decimals

The left argument has the form `width j decimals`, written without spaces:

```j
   10j3 ": 3.14159
     3.142
   0j3 ": 3.14159
3.142
   6 ": 42
    42
```

- A width of 0 means "as wide as necessary".
- Without `j`, the number is rounded to a whole number.
- If the number does not fit into the width, you see stars.

```j
   4 ": 123456
****
```

A list on the left has a format for each column, which is the way to line up a [table][concept-tables].
Here, `2 2 $` makes a table with two rows and two columns:

```j
   prices=: 2 2 $ 10 2.5 12 0.333
   4 8j2 ": prices
  10    2.50
  12    0.33
```

## Negative numbers

Formatted numbers use J's own sign, the underscore:

```j
   0j2 ": _1.5
_1.50
```

For text that people will read, replace it with a minus sign.
`rplc`, from the standard library, replaces one text with another, and `;` is part of the [Boxes concept][concept-boxes]:

```j
   (0j2 ": _1.5) rplc '_';'-'
-1.50
```

[`8!:2`][ref-dict-format-foreign] is another verb for formatting, which writes the minus sign itself.
Its left argument is a string with the format, in which `c` puts commas between the thousands:

```j
   'c0.2' 8!:2 ] 1234567.891
1,234,567.89
   '0.1' 8!:2 ] _5
-5.0
```

The `]` keeps the `2` apart from the number that follows, since `2 1234567.891` would be a list.

## Filling up

`{.` fills a string with spaces, on the right or on the left:

```j
   (8 {. 'tea') , '|'
tea     |
   '|' , _8 {. 'tea'
|     tea
```

For other characters, put enough of them in front, and take what you need from the end:

```j
   _5 {. '0000' , ": 42
00042
```

If the number has more than five digits, this cuts off the first ones.

## Reading numbers

[`".`][ref-dict-numbers] with two arguments reads numbers from a string:

```j
   0 ". '10 20.5 x'
10 20.5 0
   0 ". '-5 _5'
_5 _5
```

The left argument is used for anything that is not a number, so you can choose something that cannot occur in the data, such as `_1`, to find mistakes.
Both `-5` and `_5` are understood.

The result is an atom if there is one number, and a list if there are several.
An empty string gives an empty list.

### Execute

With one argument, `".` is [*execute*][ref-dict-numbers]: it runs the string as a sentence of J.

```j
   ". '2 + 3'
5
```

Never use this for text that comes from somewhere else, since it can run any code at all, and can also delete files.
`0 ". text` is safe, because it only reads numbers.

## Showing values

`echo` from the standard library shows a value on the screen, which is useful inside a verb, where nothing is shown otherwise:

```j
   echo 'The answer is ' , ": 6 * 7
The answer is 42
```

On the Exercism website, you cannot see this output, but it works in a J session on your own computer.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[ref-dict-format]: https://www.jsoftware.com/help/dictionary/d602.htm
[ref-dict-format-foreign]: https://www.jsoftware.com/help/dictionary/dx008.htm
[ref-dict-numbers]: https://www.jsoftware.com/help/dictionary/d601.htm
