# Introduction

## Composition

So far, you have written verbs with `monad define` or `{{ }}`, and with `y` as the name of the argument.
This is called an *explicit* definition.

J also has *tacit* definitions, which do not mention the arguments at all.
"Tacit" means "without saying so".

### Giving a name to a verb

A verb is a value that can have a name, like a number or a string:

```j
   total=: +/
   total 3 5 4
12
```

There is no `y` here, and there are no braces.
`total` is simply another name for `+/`.

### Keeping one argument fixed

`&` (bond) joins a verb with a noun, and makes a verb for *one* argument.
The noun may be on either side, and it stays on that side:

```j
   double=: 2&*
   double 5 8
10 16
   halve=: %&2
   halve 5 8
2.5 4
```

`2&*` means `2 * y`, and `%&2` means `y % 2`.

It works with strings too:

```j
   add_period=: ,&'.'
   add_period 'The end'
The end.
```

### One verb after another

`@:` (at) joins two verbs.
The one on the right is used first, and the one on the left gets its result:

```j
   total_doubled=: total @: double
   total_doubled 3 5 4
24
```

This is the same as `total double y`.
You can make a longer chain, and read it from right to left, like any sentence in J:

```j
   shout=: ,&'!' @: toupper @: dltb
   shout '  hello '
HELLO!
```

The first step is `dltb`, then comes `toupper`, and at the end `,&'!'` adds the exclamation mark.

### Parentheses

`@:` and `&` are conjunctions, and conjunctions are read from left to right, unlike verbs.
So put parentheses around a verb with `&` if there is an `@:` on its *left*:

```j
   total_with_tip=: total @: (1&+)
   total_with_tip 3 5 4
15
```

Without them, J tries to use `@:` with the number `1`, but `@:` needs a verb:

```j
   total @: 1&+
|domain error, executing conj @:
|right argument of this modifier must be a verb
|   total    @:1&+
```

One line with this mistake stops the whole file from loading, and then there are no test results at all.

At the start of a chain, it does not need them, as in `shout`.
If you are not sure, add them: they never do any harm.

### Replacing characters

The standard library verb `charsub` replaces characters.
Its left argument is a string with pairs: the old character and the new one.
With `&`, you can keep the pairs fixed:

```j
   '_ ' charsub 'my_first_name'
my first name
   spaces=: '_ '&charsub
   spaces 'my_first_name'
my first name
```
