# About

[`^:` (power)][ref-dict-power] repeats a verb, and each step works on the result of the step before.
It replaces many loops of the kind "start with a value, and change it again and again".

## The right argument

| Form         | Meaning                                              |
| ------------ | ---------------------------------------------------- |
| `f^:3 y`     | `f f f y`                                            |
| `f^:0 y`     | `y`                                                  |
| `f^:1 3 5 y` | the results for each of these numbers                |
| `f^:_ y`     | until the result does not change any more            |
| `f^:a: y`    | the same, with every step on the way                 |
| `f^:_1 y`    | the inverse, from the [Under concept][concept-under] |

In real code, a number and `y` need something between them, such as parentheses:

```j
   double=: 2&*
   double^:3 (5)
40
   double^:(i. 5) 5
5 10 20 40 80
   double^:_1 (40)
20
```

With a left argument, `x f^:n y` uses the same `x` every time:

```j
   2 *^:3 (5)
40
```

## Until nothing changes

`f^:_` looks for a *fixed point*, a value that the verb does not change.
Many numerical methods work in this way.
For example, this verb comes closer and closer to the square root of its left argument, a method that is called [Newton's method][wiki-newton]:

```j
   better=: {{ (y + x % y) % 2 }}
   2 better^:(i. 5) 1
1 1.5 1.41667 1.41422 1.41421
   2 better^:_ (1)
1.41421
```

J stops when two results are equal, apart from the tiny difference that `=` also allows.

`a:` keeps all the steps, so you can see how it gets there:

```j
   # 2 better^:a: 1
6
```

If there is no fixed point, `f^:_` runs for ever.
On the Exercism website, the tests then stop with a timeout.

## A test

With `0` or `1` on the right, `^:` is a conditional.
The right side may also be a *verb*, which gets the same argument and returns the number of times:

```j
   is_small=: <&10
   double^:is_small 7
14
   double^:is_small 12
12
```

Together with `^:_`, this makes a loop with a condition, like `while` in other languages.
The form is `f^:g^:_ y`: use `f` as long as `g` returns `1`.

```j
   double^:is_small^:_ (3)
12
```

## A list as the state

If a step needs several values, keep them in a list:

```j
   count_down=: {{ ((0 { y) - 1) , +/ y }}
   count_down^:4 (4 0)
0 10
```

With several numbers of times, the states are the rows of a [table][concept-tables]:

```j
   count_down^:(i. 5) 4 0
4  0
3  4
2  7
1  9
0 10
```

If the values are of different kinds, use [boxes][concept-boxes].

## When not to use it

- For a step that does not depend on the one before, work on the whole list at once.
- For running totals and similar things, `/\` from the [Insert and Scan concept][concept-insert-and-scan] is enough.
- If a step has many parts, or has to stop in the middle, a loop from the [Loops concept][concept-loops] may be easier to read.
- If each step takes the next item of a list, see the [Folds concept][concept-folds].

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-folds]: https://exercism.org/tracks/j/concepts/folds
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-loops]: https://exercism.org/tracks/j/concepts/loops
[concept-tables]: https://exercism.org/tracks/j/concepts/tables
[concept-under]: https://exercism.org/tracks/j/concepts/under
[ref-dict-power]: https://www.jsoftware.com/help/dictionary/d202n.htm
[wiki-newton]: https://en.wikipedia.org/wiki/Newton%27s_method
