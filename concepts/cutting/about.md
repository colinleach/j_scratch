# About

The conjunction [`;.` (cut)][ref-dict-cut] divides a list into parts, and uses a verb on each one.
The verb is on its left, and on its right is a number that says how to cut:

| Cut    | The separator is | The separator is in the parts |
| ------ | ---------------- | ----------------------------- |
| `;.1`  | the first item   | yes, at the start             |
| `;._1` | the first item   | no                            |
| `;.2`  | the last item    | yes, at the end               |
| `;._2` | the last item    | no                            |

```j
   <;.1 ',red,green'
┌────┬──────┐
│,red│,green│
└────┴──────┘
   <;._1 ',red,green'
┌───┬─────┐
│red│green│
└───┴─────┘
   <;.2 'red,green,'
┌────┬──────┐
│red,│green,│
└────┴──────┘
   <;._2 'red,green,'
┌───┬─────┐
│red│green│
└───┴─────┘
```

## Adding the separator

If the separator is only between the parts, put one in front and use `;._1`.
This way you can also be sure which character it is:

```j
   <;._1 '-' , '2026-12-31'
┌────┬──┬──┐
│2026│12│31│
└────┴──┴──┘
```

If you forget it, J takes whatever comes first, which is `2` here.
The result is strange, but there is no error:

```j
   <;._1 '2026-12-31'
┌─┬───┬───┐
│0│6-1│-31│
└─┴───┴───┘
```

Two separators next to each other have an empty part between them:

```j
   #;._1 ',a,,bc'
1 0 2
```

That is right for a table of data, where a field may be empty.
For words with several spaces between them, remove the empty parts, or remove the extra spaces first with `deb`, from the [Strings concept][concept-strings]:

```j
   <;._1 ' ' , deb '  the   quick fox '
┌───┬─────┬───┐
│the│quick│fox│
└───┴─────┴───┘
```

## Lines

A text file usually has a line feed, `LF`, after every line, so `<;._2` cuts it into lines:

```j
   text=: 'one' , LF , 'two' , LF
   <;._2 text
┌───┬───┐
│one│two│
└───┴───┘
```

Files from Windows have `CR` before each `LF`.
`text -. CR` removes these, with `-.` (less) from the [Sets concept][concept-sets].

If the verb returns lists, the results are the rows of a table, filled up where necessary.
`];._2` is a common way to write a table of characters in a script.
`]` returns its argument unchanged, so each part becomes a row:

```j
   ];._2 '3 1 4,2 7 1,'
3 1 4
2 7 1
```

## Any verb

The verb gets each part without a box:

```j
   colors=: 'red,green,blue'
   #;._1 ',' , colors
3 5 4
   {.;._1 ',' , colors
rgb
```

To read numbers from a string, use `".` from the [Formatting concept][concept-formatting].
Here `0 ".` needs both arguments, so it goes into a definition:

```j
   {{ +/ 0 ". y }};._1 ',1 2 3,40 50'
6 90
```

## Lists of other kinds

Cutting works for any list, and not only for strings:

```j
   +/;._1 (0 5 6 0 7 0 8 9)
11 7 17
```

## Cutting where you want

With two arguments, the left one is a mask, with `1` where a new part begins.
So the separator does not have to be a single character, or to exist at all:

```j
   1 0 0 1 0 <;.1 'abcde'
┌───┬──┐
│abc│de│
└───┴──┘
   word=: 'myFirstName'
   (1 , }. word ~: tolower word) <;.1 word
┌──┬─────┬────┐
│my│First│Name│
└──┴─────┴────┘
```

With `;.2`, a `1` marks the end of a part.

## Joining

`;` joins the contents of the boxes.
To put a separator between them, add one to each part, and remove the extra one:

```j
   parts=: 'red' ; 'green' ; 'blue'
   }. ; (< '-') ,&.> parts
red-green-blue
```

`,&.>` comes from the [Each concept][concept-each].

## Library verbs

The standard library has verbs for the common cases:

```j
   ', ' splitstring 'red, green, blue'
┌───┬─────┬────┐
│red│green│blue│
└───┴─────┴────┘
   '-' joinstring parts
red-green-blue
   cut 'the  quick fox'
┌───┬─────┬───┐
│the│quick│fox│
└───┴─────┴───┘
```

- `splitstring` can use a separator with several characters.
- `cut` with one argument cuts at spaces, and leaves out empty parts.
- `cutopen` cuts a string into lines, and leaves a list of boxes as it is.

[concept-each]: https://exercism.org/tracks/j/concepts/each
[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[concept-sets]: https://exercism.org/tracks/j/concepts/sets
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[ref-dict-cut]: https://www.jsoftware.com/help/dictionary/d331.htm
