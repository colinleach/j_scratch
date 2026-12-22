# Introduction

## Cutting

Text often has several parts, with a *separator* between them, such as a comma or a hyphen.
`;.` (cut) divides a list into such parts, and uses a verb on each of them.

### The separator comes first

`;._1` takes the *first* item of the list as the separator:

```j
   <;._1 ',red,green,blue'
┌───┬─────┬────┐
│red│green│blue│
└───┴─────┴────┘
```

The verb on the left is `<` (box), so every part gets its own [box][concept-boxes].
The separators are not in the result.

Most strings do not start with the separator, so add it yourself:

```j
   colors=: 'red,green,blue'
   <;._1 ',' , colors
┌───┬─────┬────┐
│red│green│blue│
└───┴─────┴────┘
```

There is an underscore in the name, because the number is negative one, `_1`.

### The separator comes last

`;._2` takes the *last* item as the separator.
This is the right one for text in which every part *ends* with the separator, such as the lines of a file:

```j
   <;._2 'red;green;blue;'
┌───┬─────┬────┐
│red│green│blue│
└───┴─────┴────┘
```

The standard library has the name `LF` for the line feed, the character at the end of each line.
`<;._2` gives the lines of a text in boxes, if the last line ends with `LF` too:

```j
   text=: 'one' , LF , 'two' , LF
   <;._2 text
┌───┬───┐
│one│two│
└───┴───┘
```

### Other verbs

You can use any verb instead of `<`.
Then it gets each part, without a box:

```j
   #;._1 ',' , colors
3 5 4
```

A verb of your own works as well:

```j
is_short=: monad define
  4 > # y
)
```

```j
   is_short;._1 ',' , colors
1 0 0
```

So there is no need to make boxes first, if you only want one number for each part.

### Joining again

`;` with one argument (raze) opens the boxes and joins what is in them:

```j
   ; <;._1 ',' , colors
redgreenblue
```

You can also take the parts one at a time with `{::` (fetch), and put them together in a new way:

```j
   parts=: <;._1 ',' , colors
   (2 {:: parts) , ' and ' , 0 {:: parts
blue and red
```

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
