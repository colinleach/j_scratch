# Introduction

## Each

A verb does not look inside a box by itself.
`|.` (reverse) puts the items of a list in the opposite order.
Turning a list of boxes around with it gives the boxes in another order, but the words in them stay the same:

```j
   animals=: 'cat' ; 'horse' ; 'ox'
   |. animals
┌──┬─────┬───┐
│ox│horse│cat│
└──┴─────┴───┘
```

### Every box, one at a time

With `&.>` after a verb, J does three things for each box: it opens the box, uses the verb on the content, and puts the result into a box again.

```j
   |.&.> animals
┌───┬─────┬──┐
│tac│esroh│xo│
└───┴─────┴──┘
```

The standard library has the name `each` for `&.>`.
Since it is a name, it needs a space between it and another name:

```j
   |. each animals
┌───┬─────┬──┐
│tac│esroh│xo│
└───┴─────┴──┘
```

The results may have any length, since every one of them gets its own box.

### Results without boxes

If the verb gives a number for each box, a plain list is more useful than boxes.
`&>` opens the boxes, but does not make new ones:

```j
   #&> animals
3 5 2
```

The library name for `&>` is `every`.

### Two arguments

With two lists of boxes, the first box goes with the first one, the second with the second one, and so on:

```j
   ('black ' ; 'white ' ; 'old ') ,&.> animals
┌─────────┬───────────┬──────┐
│black cat│white horse│old ox│
└─────────┴───────────┴──────┘
```

A single box is used for all of them:

```j
   animals ,&.> < 's'
┌────┬──────┬───┐
│cats│horses│oxs│
└────┴──────┴───┘
```

If you forget the box, J uses the letters one by one.
That is a *length error*, or a wrong answer without an error if there happen to be as many letters as boxes:

```j
   'un' ,&.> 'happy' ; 'kind'
┌──────┬─────┐
│uhappy│nkind│
└──────┴─────┘
```

Numbers do not need a box.
Here, one item is dropped from the end of each word:

```j
   _1 }.&.> animals
┌──┬────┬─┐
│ca│hors│o│
└──┴────┴─┘
```

With a list of numbers, there is one for each box:

```j
   1 2 1 }.&.> animals
┌──┬───┬─┐
│at│rse│x│
└──┴───┴─┘
```

### Your own verbs

`&.>` works with any verb, including those that you have defined yourself:

```j
shout=: monad define
  (toupper y) , '!'
)
```

```j
   shout&.> animals
┌────┬──────┬───┐
│CAT!│HORSE!│OX!│
└────┴──────┴───┘
```

So first write a verb for a single word, and test it.
Then use it on every box.

### When you do not need it

Arithmetic on a list of numbers already works item by item, and verbs such as `=` and `e.` compare whole boxes.
Use `&.>` only if a verb has to see what is *in* the boxes.
