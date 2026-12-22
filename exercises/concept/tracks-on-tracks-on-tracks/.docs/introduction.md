# Introduction

## Boxes

A list of [strings][concept-strings] is a problem: strings have different lengths, but all the rows of a table have the same length.
The answer is a *box*, which holds any value as a single atom.

### Making boxes

`;` (link) puts its arguments into boxes, unless the one on the right is boxed already, and joins them into a list:

```j
   animals=: 'cat' ; 'horse' ; 'ox'
   animals
┌───┬─────┬──┐
│cat│horse│ox│
└───┴─────┴──┘
   # animals
3
```

`<` with one argument is called *box*, and makes a single box:

```j
   < 'cat'
┌───┐
│cat│
└───┘
```

`< 'cat'` is an atom, and `, < 'cat'` is a list with one box, as in the [Lists concept][concept-lists].
Both look the same.

`;:` (words) cuts a sentence into words, and puts each word into a box:

```j
   ;: 'the quick fox'
┌───┬─────┬───┐
│the│quick│fox│
└───┴─────┴───┘
```

It follows J's own rules for words, so punctuation can give surprises: a period at the end of a word stays there.

### Opening boxes

`>` with one argument is called *open*, and gives the content of a box.
An item of a list of boxes is still a box, so there are two steps:

```j
   1 { animals
┌─────┐
│horse│
└─────┘
   > 1 { animals
horse
```

`{::` (fetch) does both at once:

```j
   1 {:: animals
horse
```

`;` with one argument (raze) opens all the boxes, and joins what is in them:

```j
   ; animals
cathorseox
```

### Lists of boxes

The verbs for [lists][concept-lists], such as `#`, `{.` and `,`, work on boxes too, because each box is one item.

Take care when you join: a box can only be joined with other boxes.
So put a string into a box first:

```j
   animals , < 'pig'
┌───┬─────┬──┬───┐
│cat│horse│ox│pig│
└───┴─────┴──┴───┘
```

### Comparing boxes

`=`, `e.` and `i.` compare whole boxes, with everything in them.
Again, both sides have to be boxes:

```j
   animals = < 'horse'
0 1 0
   (< 'horse') e. animals
1
   animals i. < 'ox'
2
```

Without the `<`, `e.` and `i.` give a wrong answer, but no error, since J looks for the five letters of `'horse'` by themselves.
`=` usually gives a *length error*.

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
