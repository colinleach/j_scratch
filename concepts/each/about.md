# About

[Boxes][concept-boxes] hold values of different lengths, but most verbs do not look into them.
*Each* is the way to use a verb on the content of every box.

## Each

[`&.>`][ref-dict-under] opens a box, uses a verb on the content, and closes the box again:

```j
   animals=: 'cat' ; 'horse' ; 'ox'
   |.&.> animals
┌───┬─────┬──┐
│tac│esroh│xo│
└───┴─────┴──┘
```

It is not one symbol, but a conjunction, `&.` (under), with `>` (open) on its right.
The [Under concept][concept-under] explains how this works, and what else `&.` can do.

The standard library defines the adverbs `each` as `&.>`, and `every` as `&>`:

```j
   # every animals
3 5 2
```

Because they are names, they need a space between them and another name, as in `# every animals`.

## Every

`&>` opens the boxes, and leaves the results as they are:

```j
   #&> animals
3 5 2
   {.&> animals
cho
```

The results are put together into one array.
If they have different shapes, J fills up the smaller ones, as it does for `>` itself:

```j
   i.&> 1 2 3
0 0 0
0 1 0
0 1 2
```

Use `&.>` if that is not what you want.

## Two arguments

If both sides have the same number of boxes, they are used in pairs.
If one side is a single box or a single number, it is used every time:

```j
   1 2 1 {.&.> animals
┌─┬──┬─┐
│c│ho│o│
└─┴──┴─┘
   (< 'un') ,&.> 'happy' ; 'kind'
┌───────┬──────┐
│unhappy│unkind│
└───────┴──────┘
```

Opening something that is not in a box does nothing, so numbers can be used without boxes.
A string without a box is a list of characters, and each one of them is an item.
That gives a *length error*, or a wrong answer if the lengths happen to be the same:

```j
   'un' ,&.> 'happy' ; 'kind'
┌──────┬─────┐
│uhappy│nkind│
└──────┴─────┘
```

Keeping one argument fixed is so common that you will often see it with `&` (bond), from the [Composition concept][concept-composition]:

```j
   ('un'&,)&.> 'happy' ; 'kind'
┌───────┬──────┐
│unhappy│unkind│
└───────┴──────┘
```

## Filtering a list of boxes

`&>` with a test gives a mask, which `#` can use:

```j
   (3 < #&> animals) # animals
┌─────┐
│horse│
└─────┘
```

## Together with insert

`&.>` makes a verb for boxes, and `/` can put that verb between the items of a list:

```j
   +/&.> 1 2 ; 3 4 5
┌─┬──┐
│3│12│
└─┴──┘
   ,&.>/ 'ab' ; 'cd' ; 'ef'
┌──────┐
│abcdef│
└──────┘
```

The first adds up the numbers in each box.
The second joins the contents of all the boxes, two at a time, and the result is one box.

## Boxes in boxes

`&.>` goes one level down.
Use it twice for boxes in boxes, or use [`L:0`][ref-dict-level], which goes to the deepest level, wherever that is:

```j
   |. L:0 ('ab' ; 'cd') ; 'xyz'
┌───────┬───┐
│┌──┬──┐│zyx│
││ba│dc││   │
│└──┴──┘│   │
└───────┴───┘
```

## Is it necessary?

Each call of the verb has a cost, so `&.>` is slower than a verb that works on one large array.
Before you use it, ask whether the data could be a list or a table without boxes.

You do not need `&.>`:

- for arithmetic, which works on every number anyway;
- for the rows of a table, where the [Rank concept][concept-rank] helps;
- for comparing, sorting or removing whole boxes.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-composition]: https://exercism.org/tracks/j/concepts/composition
[concept-rank]: https://exercism.org/tracks/j/concepts/rank
[concept-under]: https://exercism.org/tracks/j/concepts/under
[ref-dict-level]: https://www.jsoftware.com/help/dictionary/dlcapco.htm
[ref-dict-under]: https://www.jsoftware.com/help/dictionary/d631.htm
