# About

J has classes and objects, built from *locales*, which are groups of names.
You will not need them for most programs, since values that never change are easier to work with.
They are useful for things that have a state over a long time, such as a window on the screen or a connection to a database.

## Locales

Every name belongs to a locale.
To use a name from another one, put the name of the locale between underscores after it:

```j
   price_shop_=: 100
   price_shop_
100
   tax_shop_=: {{ 1.2 * price }}
   tax_shop_ ''
120
```

The verb `tax` runs *in* the locale `shop`, so it finds the `price` that is there.

If J does not find a name in a locale, it looks in the locales of its [path][ref-learning-locales].
At the end of nearly every path is `z`, which has the names of the standard library:

```j
   copath 'base'
┌─┐
│z│
└─┘
```

`coname ''` tells you the current locale.

## Classes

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

`coclass` does the same as [`cocurrent`][ref-dict-locale]: it changes the current locale.
The other name only makes clear what you want.
The name of a class cannot have an underscore in it, because underscores have a meaning here.

If you forget `cocurrent 'base'` at the end, everything that follows also belongs to the class.

## Objects

An object is a locale with a *number* as its name, and `conew` returns this number in a [box][concept-boxes], which holds a value as a single atom:

```j
   clicks=: 1 conew 'counter'
   dozens=: 12 conew 'counter'
   dozens
┌─┐
│1│
└─┘
   increase__dozens ''
12
   show__dozens ''
count: 12
```

The class is in the path of the object.
So the object finds the verbs there, and its own values in itself.

If you copy the box, you do not copy the object:

```j
   same=: dozens
   increase__same ''
24
   count__dozens
24
```

You can also change a value from outside, as in `count__dozens=: 0`.
Nothing in J prevents that, so it is up to you to use only the verbs that are meant for it.

## Lists of objects

The boxes can be joined to a list.
A `for.` loop, from the [Loops concept][concept-loops], works well with them, because its name can be used after `__`:

```j
increase_all=: monad define
  for_object. y do. increase__object '' end.
  ''
)
```

```j
   # increase_all clicks , dozens
0
   count__clicks , count__dozens
1 36
```

## The end of an object

`codestroy` removes the current object with all its values.
After that, using it is a *locale error*:

```j
   destroy__dozens ''
1
   count__dozens
|locale error
|       count__dozens
```

Without `destroy`, objects stay until J ends.
`conl 1` lists all the numbered locales.

## Inheritance

`coinsert` puts another class into the path, so that its verbs can be used too.
Verbs with the same name replace them:

```j
coclass 'loud'
coinsert 'counter'

show=: monad define
  (toupper show_counter_ f. y) , '!'
)

cocurrent 'base'
```

```j
   shout=: 5 conew 'loud'
   increase__shout ''
5
   show__shout ''
COUNT: 5!
```

`show_counter_` is the verb of the other class.
With `f.`, it runs in the locale of this object, and not in that of the class.

## Other ways to keep a state

- Pass the state to a verb, and return the new one.
  This is the best way in most cases, and the [Power concept][concept-power] shows how to repeat it.
- Use a global name in `base`, if there will never be more than one.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-loops]: https://exercism.org/tracks/j/concepts/loops
[concept-power]: https://exercism.org/tracks/j/concepts/power
[ref-dict-locale]: https://www.jsoftware.com/help/dictionary/dx018.htm
[ref-learning-locales]: https://www.jsoftware.com/help/learning/24.htm
