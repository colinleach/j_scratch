# About

[Recursion][wiki-recursion] means that a verb uses itself for a smaller part of the same problem.

In J, it is less common than in languages such as Haskell or Scheme, because operations on whole lists do most of the work.
It is still the best way for data with parts inside parts, such as [boxes][concept-boxes] in boxes, and for problems that are split into two or more smaller ones.

## Base case and recursive case

```j
total=: monad define
  if. 0 = # y do. 0 return. end.
  ({. y) + total }. y
)
```

```j
   total 7 1 4
12
```

This only shows how it works: `+/ y` is shorter, and much faster.

Without an `if.`, both parts would always be evaluated, and the recursion would never end.
So the ways to choose without `if.`, such as arithmetic with the result of a test, do not help here.

## Several calls

A verb may call itself more than once.
The classic example is the sequence of [Fibonacci numbers][wiki-fibonacci]:

```j
fibonacci=: monad define
  if. y < 2 do. y return. end.
  (fibonacci y - 1) + fibonacci y - 2
)
```

```j
   fibonacci 15
610
```

This is slow for larger numbers, since the same values are calculated again and again.
`M.` (memo) after the definition makes the verb remember its results:

```j
fast_fibonacci=: monad define M.
  if. y < 2 do. y return. end.
  (fast_fibonacci y - 1) + fast_fibonacci y - 2
)
```

```j
   fast_fibonacci 60
1548008755920
```

## Tacit recursion

In a tacit definition, [`$:` (self-reference)][ref-dict-self] stands for the whole verb.
It needs a way to stop, which is usually `@.`, from the [Agenda concept][concept-agenda]:

```j
   factorial=: 1:`(* $:@<:)@.*
   factorial 5
120
```

In words: if `y` is `0`, `1:` returns `1`; otherwise, `(* $:@<:)` multiplies `y` by the factorial of `y - 1`.
`*` with one argument is `0` for zero and `1` for a positive number, and `<:` subtracts 1.

In an explicit definition, use the name of the verb.
`$:` would not mean what you expect there.

## Depth

Each call that has not finished needs some memory.
J gives a *stack error* if there are too many, usually after some thousands of calls.

Some languages, such as Scheme, do not need more memory if the recursive call is the very last step, which is called *tail recursion*.
J does not do this, so for many steps use a loop, from the [Loops concept][concept-loops], or `^:` from the [Power concept][concept-power].

## A second argument

Sometimes a verb needs to carry a value along, such as a total so far.
A dyad can do this, with the value on the left:

```j
total_from=: dyad define
  if. 0 = # y do. x return. end.
  (x + {. y) total_from }. y
)
```

```j
   0 total_from 7 1 4
12
```

## Without recursion

Many recursive definitions in mathematics have a primitive in J:

```j
   ! 5
120
   */ 1 + i. 5
120
   12 +. 18
6
```

`!` is the factorial, and `+.` between two numbers is their greatest common divisor.
With only one argument, `+.` means something else.

[concept-agenda]: https://exercism.org/tracks/j/concepts/agenda
[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-loops]: https://exercism.org/tracks/j/concepts/loops
[concept-power]: https://exercism.org/tracks/j/concepts/power
[ref-dict-self]: https://www.jsoftware.com/help/dictionary/d212.htm
[wiki-fibonacci]: https://en.wikipedia.org/wiki/Fibonacci_sequence
[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
