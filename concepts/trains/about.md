# About

A *train* is a row of verbs without an argument, such as `+/ % #`.
It is a verb itself, and it needs no symbol to hold the parts together: standing next to each other is enough.

## Fork and hook

There are only two rules, for [three verbs and for two][ref-dict-trains]:

| Train   | Name | With one argument | With two arguments      |
| ------- | ---- | ----------------- | ----------------------- |
| `f g h` | fork | `(f y) g (h y)`   | `(x f y) g (x h y)`     |
| `g h`   | hook | `y g (h y)`       | `x g (h y)`             |

```j
   mean=: +/ % #
   mean 3 5 4 8
5
   8 (+ , -) 3
11 5
   (- <./) 3 5 4 8
0 2 1 5
   10 (- <./) 3 5 4 8
7
```

A longer train is divided from the right.
With an odd number of verbs, it is a fork in a fork: `a b c d e` is `a b (c d e)`.
With an even number, there is a hook at the start: `a b c d` is `a (b c d)`.

```j
   (# , <./ , >./) 3 5 4 8
4 3 8
```

If you add one verb to a train, the meaning of *all* parts may change, so count them.

## Seeing the structure

If you enter the name of a train, J shows the train again.
`5!:2` draws its structure, with a box for each part:

```j
   overview=: # , <./ , >./
   overview
# , <./ , >./
   5!:2 < 'mean'
┌─────┬─┬─┐
│┌─┬─┐│%│#│
││+│/││ │ │
│└─┴─┘│ │ │
└─────┴─┴─┘
```

This is a *foreign*, one of the services that J offers under a number.
Its argument is the name, as a string in a box.

## The arguments themselves

`]` and `[` are often called *right* and *left*.
With two arguments, they return one of them, and with one argument, both return it:

```j
   8 ([ , ]) 3
8 3
   (] , |.) 'abc'
abccba
```

Together with `~`, a hook can swap its parts, which saves the `]`:

```j
   (] % +/) 1 2 5
0.125 0.25 0.625
   (% +/) 1 2 5
0.125 0.25 0.625
   (+/ %~ ]) 1 2 5
0.125 0.25 0.625
```

## Cap

A fork `[: g h` is just `g (h y)`.
[`[:` (cap)][ref-dict-cap] cannot do anything else: it is an error to use it as an ordinary verb.

```j
   ([: +/ *:) 1 2 3
14
   (+/ @: *:) 1 2 3
14
```

Which one you use is a matter of taste.
In a long train, `[:` often saves parentheses.

If you forget it, you have a hook, which is a very common mistake:

```j
   (+/ *:) 1 2 3
2 5 10
3 6 11
4 7 12
```

## Nouns

A noun is allowed only as the left part of a fork:

```j
   (2 * +/) 1 2 3
12
   ('<' , ] , '>') 'tag'
|syntax error, unexecutable fragment (noun noun)
|to concatenate nouns use a verb such as ,
|       ('<',],'>')'tag'
```

In other places, use a bond, or make a verb from the noun that always returns it, with `"_`:

```j
   ('<' , ,&'>') 'tag'
<tag>
   ('<' , ] , '>'"_) 'tag'
<tag>
```

## Parentheses

A train ends where the parentheses end, or at the end of the definition.
This is why it works without parentheses only if you give it a name:

```j
   (+/ % #) 3 5 4 8
5
   +/ % # 3 5 4 8
0.25
```

The second line is an ordinary sentence.
From right to left, `#` gives `4`, then `%` with one argument gives `0.25`, and `+/` of this is `0.25`.

Conjunctions and adverbs are used first, before a train is built.
So `(+/ % #)\` needs its parentheses, to make moving averages as in the [Infixes concept][concept-infixes]:

```j
   2 (+/ % #)\ 3 5 4 8
4 4.5 6
```

## Common trains

| Train         | Meaning                                       |
| ------------- | --------------------------------------------- |
| `+/ % #`      | the mean                                      |
| `>./ - <./`   | the difference between the highest and lowest |
| `% +/`        | the share of each item in the total           |
| `-: \|.`      | is it a palindrome?                           |
| `= <.`        | is it a whole number?                         |
| `~. ; #/.~`   | the different items, and how often they occur |

```j
   (-: |.) 'level'
1
   (= <.) 3 3.5
1 0
```

## When explicit code is clearer

Trains are good for one short thought.
If you have to count verbs to understand one, give names to the parts, or use an explicit definition:

- if an argument is used in more than two or three places;
- if there are several `[`, `]` and `@:` in one line;
- if the reader is new to J.

[concept-infixes]: https://exercism.org/tracks/j/concepts/infixes
[ref-dict-cap]: https://www.jsoftware.com/help/dictionary/d502.htm
[ref-dict-trains]: https://www.jsoftware.com/help/dictionary/dictf.htm
