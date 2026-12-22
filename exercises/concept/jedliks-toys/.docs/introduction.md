# Introduction

## Objects

Most verbs in J get values, and return new ones.
An *object* is different: it has values of its own, which it remembers and changes from one call to the next.

### Locales

J keeps names in groups, which are called *locales*.
Everything that you have defined so far is in the locale `base`.
The same name can be in several locales, and mean something else in each.

An object is a locale too, and its values are the names in it.

### A class

A *class* is a locale with the verbs that its objects have in common.
`coclass` starts it: all the definitions that follow belong to this class.

```j
coclass 'counter'

create=: monad define
  step=: y
  count=: 0
)

increase=: monad define
  count=: count + step
)

show=: monad define
  'count: ' , ": count
)

destroy=: codestroy

cocurrent 'base'
```

`cocurrent 'base'` ends the class, and goes back to the ordinary locale.

- `create` runs once for each new object, and sets its first values.
- `=:` stores a value *in the object*.
  A name with `=.` is still forgotten when the verb has finished.
- `destroy` removes an object that you do not need any more.
  For this, you always write `destroy=: codestroy`.

### Making and using objects

`conew` makes an object.
The name of the class is on its right, and the argument for `create` on its left:

```j
   clicks=: 1 conew 'counter'
   dozens=: 12 conew 'counter'
```

To use a name in an object, write the name, two underscores, and the name of the object:

```j
   increase__dozens ''
12
   increase__dozens ''
24
   count__dozens
24
   show__clicks ''
count: 0
```

Each object has a `count` of its own.
`clicks` itself is only a reference to the object, which J shows as a number in a box.

The name of an object cannot have an underscore in it: `show__my_clicks` would be an *ill-formed name*.

A verb always needs an argument, so `''` is used if there is nothing to say.

### Objects inside a verb

You can use objects in your own verbs, also with a local name:

```j
count_to_three=: monad define
  counter=. 1 conew 'counter'
  increase__counter ''
  increase__counter ''
  increase__counter ''
  result=. show__counter ''
  destroy__counter ''
  result
)
```

```j
   count_to_three ''
count: 3
```

The part after the two underscores is always a *name*, and never a calculation.
Objects are not removed when a verb ends, so destroy them when you are done.
