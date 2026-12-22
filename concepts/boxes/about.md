# About

The items of a list must all be of the same kind and shape: only numbers, or only characters, or only rows of the same length.
A *box* gets round this.
It is an atom that can hold anything, so a list of boxes can hold values that have nothing in common.

Other languages use lists of references, tuples or records for this.

## Making boxes

[`<` (box)][ref-dict-box] puts a value into a box, and [`;` (link)][ref-dict-link] makes a list of boxes:

```j
   < 1 2 3
┌─────┐
│1 2 3│
└─────┘
   'cat' ; 5 ; 1 2 3
┌───┬─┬─────┐
│cat│5│1 2 3│
└───┴─┴─────┘
```

`x ; y` puts `x` into a box, and joins it to `y`.
`y` gets a box only if it does not have one already, which is why a long chain of `;` gives one flat list.
It also means that `;` can add a value at the front of a list of boxes:

```j
   'dog' ; 'cat' ; 'horse'
┌───┬───┬─────┐
│dog│cat│horse│
└───┴───┴─────┘
```

At the end of a list, `;` would do something else, because the list on the left is put into one box of its own.
Use `,` with a box:

```j
   animals=: 'cat' ; 'horse' ; 'ox'
   animals , < 'dog'
┌───┬─────┬──┬───┐
│cat│horse│ox│dog│
└───┴─────┴──┴───┘
   animals ; 'dog'
┌──────────────┬───┐
│┌───┬─────┬──┐│dog│
││cat│horse│ox││   │
│└───┴─────┴──┘│   │
└──────────────┴───┘
```

[`;:` (words)][ref-dict-words] cuts a string into the words of J, which is fine for simple text.
It follows the rules of the language, though, so punctuation, numbers and apostrophes can surprise you.
To cut at a particular character, see the [Cutting concept][concept-cutting].

## Opening boxes

[`>` (open)][ref-dict-open] takes a value out of its box, and [`{::` (fetch)][ref-dict-fetch] picks a box and opens it:

```j
   > 1 { animals
horse
   1 {:: animals
horse
```

On a list of boxes, `>` opens all of them at once.
The results have to fit into one array, so shorter ones are filled up with spaces or zeros:

```j
   > 1 2 ; 3 ; 4 5 6
1 2 0
3 0 0
4 5 6
   $ > animals
3 5
```

[`;` (raze)][ref-dict-link] with one argument joins the contents into one list, without filling up:

```j
   ; animals
cathorseox
   ; 1 2 ; 3 ; 4 5
1 2 3 4 5
```

## Working with boxes

Boxes are atoms, so the verbs for lists work on them: `#`, `{`, `{.`, `|.`, `,`, `#` with a mask, `/:~` from the [Sorting concept][concept-sorting], and others.

Arithmetic does not look inside:

```j
   1 + < 5
|domain error, executing dyad +
|y is boxed
|   1    +<5
```

Open the box first, or use the conjunction from the [Each concept][concept-each], which opens every box, uses a verb on the content, and puts the result back into a box.

## Comparing boxes

Two boxes are equal if their contents match, in shape as well as in value:

```j
   animals = < 'horse'
0 1 0
   animals i. 'ox' ; 'cow'
2 3
```

If you forget the `<` with `e.` or `i.`, there is no error, because a character can be compared with a box.
They are just never equal.
`=` pairs the letters with the boxes, so it gives a *length error*, unless there happen to be as many letters as boxes:

```j
   'horse' e. animals
0 0 0 0 0
```

### Strings with one letter

`'C'` is an atom, not a list, as the [Strings concept][concept-strings] explains.
Verbs such as `;:`, and `<;._1` from the [Cutting concept][concept-cutting], always give lists, so one-letter strings may not match although they look the same:

```j
   ('C' ; 'J') = ;: 'C J'
0 0
   ((, 'C') ; , 'J') = ;: 'C J'
1 1
```

If a comparison of boxes gives a strange answer, look for this first.

## Empty boxes

`a:` ([ace][ref-dict-ace]) is a box that holds an empty list.
It is useful for finding or removing empty strings:

```j
   words=: 'one' ; '' ; 'two'
   words = a:
0 1 0
   (words ~: a:) # words
┌───┬───┐
│one│two│
└───┴───┘
```

A box with nothing in it is still an item.
A list with no boxes at all can be written as `0 $ a:`.

## Boxes in boxes

A box can hold a list of boxes, and so on.
`L.` tells you how deep they go:

```j
   orders=: ('Ann' ; 3 5) ; < 'Bob' ; 2
   orders
┌─────────┬───────┐
│┌───┬───┐│┌───┬─┐│
││Ann│3 5│││Bob│2││
│└───┴───┘│└───┴─┘│
└─────────┴───────┘
   L. orders
2
```

`{::` can follow a path of indexes, each in its own box:

```j
   (1 ; 0) {:: orders
Bob
```

## Several arguments

Boxes are a good way to give a verb arguments of different kinds, or to return several results.
Names in quotes unpack the boxes, and open them:

```j
greet=: monad define
  'name age'=. y
  name , ' is ' , ": age
)
```

```j
   greet 'Ann' ; 42
Ann is 42
```

`=.` belongs to the [Amend concept][concept-amend], and `":` to the [Formatting concept][concept-formatting].

[concept-amend]: https://exercism.org/tracks/j/concepts/amend
[concept-cutting]: https://exercism.org/tracks/j/concepts/cutting
[concept-each]: https://exercism.org/tracks/j/concepts/each
[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[ref-dict-ace]: https://www.jsoftware.com/help/dictionary/dadot.htm
[ref-dict-box]: https://www.jsoftware.com/help/dictionary/d010.htm
[ref-dict-fetch]: https://www.jsoftware.com/help/dictionary/d523.htm
[ref-dict-link]: https://www.jsoftware.com/help/dictionary/d330.htm
[ref-dict-open]: https://www.jsoftware.com/help/dictionary/d020.htm
[ref-dict-words]: https://www.jsoftware.com/help/dictionary/d332.htm
