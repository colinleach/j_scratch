# Introduction

## Modifiers

You already use *modifiers*: symbols that take a verb or a noun, and make a new verb from it.

- An *adverb* has one argument, on its left, such as `/` in `+/`.
- A *conjunction* has two, one on each side, such as `&` in `2&*`.

You can also write your own.

### Adverbs

Inside `{{ }}`, `u` is the verb on the left of an adverb:

```j
   twice=: {{ u u y }}
   double=: 2&*
   double twice 5
20
```

`double twice` is a verb, and `y` is the argument of this new verb.
You can give it a name:

```j
   quadruple=: double twice
   quadruple 5
20
```

If the argument is a *noun*, use the name `m` instead of `u`:

```j
   times=: {{ m * y }}
   triple=: 3 times
   triple 4 5
12 15
```

J sees from the names in the definition what you want: with `u` or `m`, `{{ }}` defines an adverb, and not a verb.
With `v` or `n` in it, it defines a conjunction, as in the next section.

### Conjunctions

A conjunction has a second argument, on its right.
It is called `v` if it is a verb, and `n` if it is a noun:

```j
   between=: {{ (m < y) *. y < n }}
   is_teenager=: 12 between 20
   is_teenager 9 15 20
0 1 0
```

This makes a verb with *two* fixed values, `12` and `20`.
A verb alone could not do that, because it has room for only two arguments, `x` and `y`.

With verbs on both sides, a conjunction can put them together in a new way:

```j
   difference=: {{ (u y) - v y }}
   range=: >./ difference (<./)
   range 3 9 4
6
```

### Order and parentheses

Modifiers are used before verbs, and from left to right.

- If the right side has more than one symbol, it needs parentheses, as `(<./)` does above.
- Without a name, put the new verb into parentheses if a noun follows a noun:

```j
   (12 between 20) 15
1
```

Without the parentheses, `20 15` would be a list.
There is no error then: J only shows a verb, and no result.

### Longer definitions

For more than one line, write `adverb define` or `conjunction define`, and end the definition with a parenthesis, as with `monad define`:

```j
between=: conjunction define
  (m < y) *. y < n
)
```
