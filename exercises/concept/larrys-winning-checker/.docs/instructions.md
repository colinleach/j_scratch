# Instructions

Larry is an alien who likes to write code to play games.
Today, Larry needs some verbs for a game that is a lot like tic-tac-toe.

The game is played on a board with 3 rows and 3 columns.
Two players take turns to put their mark, `X` or `O`, in an empty square.
A player wins with three marks in a line: in a row, in a column, or on a diagonal.

A board is a table of characters with 3 rows and 3 columns, where `.` is an empty square.

## 1. Make a board

Define the monad `make_board`.
Its argument `y` is a string of 9 characters, with the rows of the board one after the other.
It returns the board.

```j
   make_board 'XXXO.O...'
XXX
O.O
...
```

## 2. Count the marks in each row

Define the dyad `marks_in_rows`.
Its left argument `x` is a mark, `'X'` or `'O'`, and `y` is a board.
It returns a list of three numbers: how often the mark occurs in each row.

```j
   'O' marks_in_rows make_board 'XXXO.O...'
0 2 0
```

## 3. Check one line

Define the monad `is_winning_line`.
Its argument `y` is a string of three characters.
It returns `1` if all three are the same mark, and `0` otherwise.
Three empty squares are not a winning line.

```j
   is_winning_line 'OOO'
1
   is_winning_line 'XOX'
0
   is_winning_line '...'
0
```

## 4. Check the rows

Define the monad `winning_rows`.
Its argument `y` is a board.
It returns a list with `1` for each row that is a winning line, and `0` for each other row.

```j
   winning_rows make_board 'XXXO.O...'
1 0 0
```

## 5. Check the columns

Define the monad `winning_columns`.
Its argument `y` is a board.
It returns a list with `1` for each column that is a winning line, and `0` for each other column.

```j
   winning_columns make_board 'OX.OX..X.'
0 1 0
```

## 6. Find the diagonals

Define the monad `diagonals`.
Its argument `y` is a board.
It returns a table with 2 rows and 3 columns.
The first row is the diagonal from the top left to the bottom right, and the second is the one from the top right to the bottom left.

```j
   diagonals make_board 'XOXOX..OO'
XXO
XX.
```

## 7. Check the whole board

Define the monad `is_won`.
Its argument `y` is a board.
It returns `1` if there is at least one winning line in the rows, the columns or the diagonals, and `0` otherwise.

```j
   is_won make_board 'XXXO.O...'
1
   is_won make_board 'XOXOX..OO'
0
```

## 8. Check a whole tournament

Larry plays many games at the same time.

Define the monad `won_boards`.
Its argument `y` is an array with three dimensions, which holds several boards.
It returns a list with `1` for each board that is won, and `0` for each other board.

```j
   won_boards 2 3 3 $ 'XXXO.O...XOXOX..OO'
1 0
```
