# Introduction

## Boxes

A list of [strings][concept-strings] is a problem: strings have different lengths, but all the rows of a table have the same length.
The answer is a *box*, which holds any value as a single atom.

### Making boxes

`;` (link) puts each of its arguments into a box, and joins the boxes into a list:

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

`;:` (words) cuts a sentence into words, and puts each word into a box:

```j
   ;: 'the quick fox'
┌───┬─────┬───┐
│the│quick│fox│
└───┴─────┴───┘
```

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

The verbs for [lists][concept-lists], such as `#`, `{.`, `|.` and `,`, work on boxes too, because each box is one item.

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

Without the `<`, the answer is wrong, but there is no error.
J would look for the five letters of `'horse'` by themselves.

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
