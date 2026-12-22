# Instructions

As a chess enthusiast, you would like to write your own version of the game.
There are plenty of chess programs already, but yours will be unique: it will have boards of any size.

Before you can let your imagination run wild, you need to take care of the basics.
Each square of a chessboard is identified by a letter and a number.
The columns of squares, called *files*, have the letters A, B, C, and so on.
The rows of squares, called *ranks*, have the numbers 1, 2, 3, and so on.
A normal board has 8 files, from A to H, and 8 ranks.

The size of a board is a whole number from 1 to 26.
The noun `alphabet`, with the capital letters, is already defined for you.

## 1. List the ranks

Define the monad `ranks`.
Its argument `y` is the size of the board.
It returns a list with the numbers of the ranks, from 1 up.

```j
   ranks 8
1 2 3 4 5 6 7 8
```

## 2. List the files

Define the monad `files`.
Its argument `y` is the size of the board.
It returns a string with the letters of the files, from `A` on.

```j
   files 8
ABCDEFGH
```

## 3. List the ranks from the top

On the screen, rank 1 is at the bottom, so your program has to draw the highest rank first.

Define the monad `ranks_from_top`.
Its argument `y` is the size of the board.
It returns a list with the numbers of the ranks, from the highest down to 1.

```j
   ranks_from_top 8
8 7 6 5 4 3 2 1
```

## 4. List the ranks of a move

When a rook moves up a file, it passes over several ranks.

Define the dyad `ranks_between`, whose arguments are:

- `x`: the rank where the rook starts;
- `y`: the rank where it stops, which is not lower than `x`.

It returns a list with every rank from the first to the last, with both ends.

```j
   3 ranks_between 6
3 4 5 6
```

## 5. List the files of a move

Define the dyad `files_between`, whose arguments are:

- `x`: the letter of the file where the rook starts;
- `y`: the letter of the file where it stops, which does not come before `x` in the alphabet.

It returns a string with every file from the first to the last, with both ends.

```j
   'C' files_between 'F'
CDEF
```

## 6. Find the dark squares

The square A1 is always dark, and then light and dark squares take turns.
So in file A, the squares on ranks 1, 3, 5, and so on are dark.

Define the monad `dark_ranks`.
Its argument `y` is the size of the board.
It returns a list with the ranks of the dark squares in file A.

```j
   dark_ranks 8
1 3 5 7
   dark_ranks 5
1 3 5
```
