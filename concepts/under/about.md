# About

Many calculations have the same form: prepare the data, do something, and undo the preparation.
J has a conjunction for this pattern, because it knows the inverses of many verbs.

## The inverse

[`^:_1`][ref-dict-power] gives the inverse of a verb.
It works for many primitives, and for verbs that are built from them with a bond or with `@:`:

```j
   to_fahrenheit=: (32&+) @: (1.8&*)
   to_fahrenheit 100
212
   to_fahrenheit^:_1 (212)
100
   >:^:_1 (3)
2
   *:^:_1 (16)
4
```

With `b. _1`, J shows the inverse that it would use:

```j
   *: b. _1
%:
   2&* b. _1
0.5&*
   10&^ b. _1
10&^.
```

Some inverses are:

| Verb     | Meaning              | Inverse   |
| -------- | -------------------- | --------- |
| `>:`     | add one              | `<:`      |
| `*:`     | square               | `%:`      |
| `^`      | exponential          | `^.`      |
| `n&+`    | add `n`              | `-&n`     |
| `n&*`    | multiply by `n`      | `%&n`     |
| `\|.`    | reverse              | `\|.`     |
| `>`      | open                 | `<`       |
| `":`     | number to string     | `".`      |
| `#:`     | number to binary     | `#.`      |
| `+/\`    | running total        | differences |

`+/\` shows that an inverse may be quite a different calculation:

```j
   +/\ 3 1 2
3 4 6
   +/\^:_1 (3 4 6)
3 1 2
```

If a verb loses information, there is no inverse, for example for `+/`.
You get a *domain error*:

```j
   +/^:_1 (3)
|domain error, executing monad +/^:_1
|       +/^:_1(3)
```

An inverse may also give a different value, if several arguments have the same result.
`*:` gives `16` for `4` and for `_4`, but its inverse returns `4`.

## Under

[`f&.g y`][ref-dict-under] is the same as `g^:_1 f g y`:

```j
   hours_to_minutes=: 60&*
   (15&+)&.hours_to_minutes 1.5
1.75
   |.&.": 1234
4321
   <.&.(10&*) 2.57
2.5
```

The last one rounds down to one decimal: multiply by 10, round down, divide by 10.

With two arguments, both are prepared: `x f&.g y` is `g^:_1 (g x) f (g y)`.
With `^.` (logarithm), a multiplication becomes an addition, which is how a slide rule works:

```j
   3 +&.^. 4
12
```

## Each is under

`&.>`, from the [Each concept][concept-each], is nothing special.
The preparation is `>`, which opens a box, and its inverse is `<`, which closes it again.

## On the whole argument

`&.` works on one cell of `g` at a time, like `@`.
If `g` has rank 0, as arithmetic has, `f` gets single numbers, which is wrong for a verb such as `+/`.

[`&.:`][ref-dict-under-inf] uses `g` on the whole argument:

```j
   +/&.*: 3 4
3 4
   +/&.:*: 3 4
5
```

The second line is the length of the long side of a right triangle: square, add, and take the square root.
This difference is the same as for `@` and `@:`, in the [Composition concept][concept-composition].

## Your own inverse

[`:.` (obverse)][ref-dict-obverse] gives a verb an inverse:

```j
   swap_case=: toupper :. tolower
   swap_case 'j'
J
   swap_case^:_1 'J'
j
```

J does not check whether the second verb really undoes the first one.
This can be useful, since the "inverse" may do any work that is needed at the end, such as closing a file.

## Where it helps

- Units: write each conversion once, in one direction.
- Rounding to a number of decimals, or to a multiple of something.
- Working with the digits of a number, or with its binary form.
- Times and dates: convert to minutes or days, calculate, and convert back.

[concept-composition]: https://exercism.org/tracks/j/concepts/composition
[concept-each]: https://exercism.org/tracks/j/concepts/each
[ref-dict-obverse]: https://www.jsoftware.com/help/dictionary/d311.htm
[ref-dict-power]: https://www.jsoftware.com/help/dictionary/d202n.htm
[ref-dict-under]: https://www.jsoftware.com/help/dictionary/d631.htm
[ref-dict-under-inf]: https://www.jsoftware.com/help/dictionary/d631c.htm
