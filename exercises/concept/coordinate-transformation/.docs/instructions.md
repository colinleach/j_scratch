# Instructions

Your design company makes web pages with moving pictures.
You want to use J to calculate the positions, with verbs that you can reuse.

A point is a list of two numbers: the first says how far it is to the right, and the second how far it is up.

Tasks 1 to 5 ask for an adverb or a conjunction that *makes* a verb.
This verb is a monad, and its argument is a point.
All of them return a point.

## 1. Move a point

Define the conjunction `translate`.
Both of its arguments are numbers: the distance to the right, and the distance up.
The new verb moves a point by these distances.

```j
   move_right=: 2 translate 0
   move_right 4 8
6 8
```

## 2. Stretch a point

Define the conjunction `scale`.
Both of its arguments are numbers.
The new verb multiplies the first number of a point by the left argument, and the second number by the right argument.

```j
   stretch=: 2 scale 3
   stretch 6 _3
12 _9
```

## 3. Make everything larger

Often, both numbers of a point are multiplied by the same number.

Define the adverb `enlarge`.
Its argument is a number.
The new verb multiplies both numbers of a point by it.

```j
   triple=: 3 enlarge
   triple 4 3
12 9
```

## 4. Join two transformations

Define the conjunction `then`.
Both of its arguments are verbs that transform a point.
The new verb uses the *left* one first, and then the right one on its result.

```j
   move_and_stretch=: (2 translate 0) then (2 scale 2)
   move_and_stretch 0 1
4 2
```

## 5. Work with swapped numbers

A designer wants to work with points in which the two numbers are the other way round: first up, and then to the right.

Define the adverb `on_swapped`.
Its argument is a verb that transforms a point.
The new verb swaps the two numbers of its argument, uses the transformation, and swaps the two numbers of the result.

`|.` (reverse) turns a list around, so `|. 4 8` is `8 4`.

```j
   move_up=: (2 translate 0) on_swapped
   move_up 4 8
4 10
```

## 6. Make a transformation

Define the *verb* `zoom`, with the help of the earlier tasks.
Its argument `y` is a point.
It moves the point by `_10` to the right and `_20` up, then makes it 3 times larger, and then moves it by `10` to the right and `20` up.

```j
   zoom 11 22
13 26
```
