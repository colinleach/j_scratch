# Introduction

## Basics

J is an interpreted language for working with numbers and other data, in which short symbols do most of the work.

In the examples, a line that starts with three spaces is what you type in a J session, and the line below it is J's answer:

```j
   2 + 3
5
```

A line that only gives a name to something has no answer.
Code without the three spaces belongs in a file.

### Nouns and names

A piece of data, such as the number `5`, is called a *noun*.
`=:` gives a name to a noun, and you can read it as "is":

```j
   width=: 10
   width
10
   width + 5
15
```

Take care to type the colon: `=` alone does not define a name.

By convention, names on this track are in lower case, with underscores between words, as in `tile_count`.

### Verbs

What other languages call a function or an operator, J calls a *verb*.
`+`, `-` and `*` are verbs that add, subtract and multiply.

A negative number is written with an underscore, not a minus sign:

```j
   2 - 5
_3
```

### Right to left

J has no rule that multiplication comes before addition.
Instead, each verb takes everything on its right as its right argument.
On the left, it takes only the nearest value:

```j
   2 * 3 + 4
14
   10 - 3 - 2
9
```

The first of these means `2 * (3 + 4)`, and the second `10 - (3 - 2)`.
Use parentheses to get another order:

```j
   (2 * 3) + 4
10
   4 + 2 * 3
10
```

As the last example shows, you can often write the parts in another order instead.

### Defining a verb

A verb with one argument is called a *monad*.
The argument goes on the right of the verb, and inside the definition its name is always `y`:

```j
double=: monad define
  2 * y
)
```

A verb with two arguments is called a *dyad*.
One argument goes on each side of the verb: `x` is the one on the left, and `y` the one on the right.

```j
area=: dyad define
  x * y
)
```

The definition ends with a line that has only `)` on it.
There is no `return`: the value of the last line is the result.

```j
   double 5
10
   3 area 4
12
```

There are no parentheses or commas around the arguments.
Your own verbs follow the same rule as `+` and `*`, and take everything on their right:

```j
   double 5 + 1
12
   (double 5) + 1
11
```

A verb can use the names that you have given to nouns and to other verbs:

```j
border=: 2

framed_width=: monad define
  y + double border
)
```

```j
   framed_width 10
14
```

A short verb can also be written on one line, between `{{` and `}}`.
J sees from the use of `x` that this one is a dyad:

```j
area=: {{ x * y }}
```

### Local names

A definition can have several lines.
Inside it, `=.` gives a name to a value, and the name is *local*: it is forgotten when the verb has finished.

```j
framed_area=: dyad define
  width=. x + double border
  height=. y + double border
  width * height
)
```

```j
   10 framed_area 20
336
```

Use `=.` inside definitions, and `=:` outside them.

### Comments

A comment starts with `NB.` and runs to the end of the line:

```j
tiles=: 12  NB. along the longer wall
```

### The exercise files

At first, each verb in an exercise is only a placeholder:

```j
area=: dyad define
  'area is not implemented' 13!:8 (21)
)
```

The line in the middle stops the verb with an error, and the text in quotes is the message that you see in the test results.
Replace that line with your own code.
You do not need to know how the rest of it, `13!:8 (21)`, works.

In the tests, `expected=. 40` is a local name for the right answer, `-:` checks that two values are the same, and `assert` makes the test fail if they are not.
A failed test does not show the value that your verb returned, so call the verb in a J session to see it.
