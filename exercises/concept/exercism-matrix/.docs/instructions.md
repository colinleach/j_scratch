# Instructions

A dot matrix is an image made of dots.
It can be stored as a table of numbers, where `0` is an empty place, and any other number is a dot.

In this exercise, you will build the Exercism logo as a dot matrix, and then play with it.
This is what it looks like at the end, with `X` for a dot and `.` for an empty place:

```text
..XX..........XX..
.X..............X.
.X...X......X...X.
.X..X.X....X.X..X.
.X..............X.
X................X
.X....X....X....X.
.X.....X..X.....X.
.X......XX......X.
.X..............X.
..XX..........XX..
```

The right half is the mirror image of the left half.
So the noun `pixels`, which is already defined for you, holds only the left half.
It is a string of 99 characters, with the 11 rows of 9 characters one after the other.

All the tables in tasks 2 to 7 are arguments with the name `y`.
Your verbs should work for tables of other sizes too, unless a task says something else.

## 1. Define the left half of the logo

Define the noun `left_half`.
It is a table with 11 rows and 9 columns, with `1` for each `X` in `pixels`, and `0` for each `.`.

```j
   0 1 2 { left_half
0 0 1 1 0 0 0 0 0
0 1 0 0 0 0 0 0 0
0 1 0 0 0 1 0 0 0
```

## 2. Make a mirror image

Define the monad `mirror`.
It returns the table with its columns in the opposite order.

```j
   mirror 2 3 $ 1 2 3 4 5 6
3 2 1
6 5 4
```

## 3. Complete the logo

Define the monad `add_mirror_image`.
It returns a table with twice as many columns: the argument on the left, and its mirror image on the right.

```j
   add_mirror_image 2 3 $ 1 2 3 4 5 6
1 2 3 3 2 1
4 5 6 6 5 4
```

## 4. Make the logo frown

The mouth of the logo is in the rows with the indexes 6, 7 and 8.
If these three rows are in the opposite order, the smile becomes a frown.

Define the monad `frown`.
Its argument is a table with 11 rows.
It returns the table with rows 6, 7 and 8 in the opposite order, and the other rows unchanged.

```j
   6 7 8 { frown left_half
0 1 0 0 0 0 0 0 1
0 1 0 0 0 0 0 1 0
0 1 0 0 0 0 1 0 0
```

## 5. Count the dots in each column

Dots do not have to be `1`, so they can carry other information.

Define the monad `count_pixels`.
Its argument is a table in which every dot is `1`.
It returns a table of the same shape, in which every dot is the number of dots in its column.

```j
   count_pixels 3 2 $ 1 0 1 1 0 1
2 0
2 2
0 2
```

## 6. Make a sticker wall

Define the monad `sticker_wall`.
Its argument is a table with 11 rows.
It returns a larger table with four stickers.
The two at the top are the argument on the left, and its frowning version on the right.
Then there is one row in which every number is `1`.
The two at the bottom are the frowning version on the left, and the argument on the right.

```j
   $ sticker_wall left_half
23 18
```

## 7. Render the image

Define the monad `render`.
It returns a table of characters of the same shape, with `X` for each dot, and `.` for each `0`.
Remember that a dot can be any number except `0`.

```j
   render 3 2 $ 2 0 2 2 0 2
X.
XX
.X
```

Now you can look at your work with `render add_mirror_image left_half`, or with `render sticker_wall add_mirror_image left_half`.
