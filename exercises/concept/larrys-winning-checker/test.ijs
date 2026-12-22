load 'larrys-winning-checker.ijs'

test_make_board_test_01=: monad define
  Description=: 'make a board during a game'
  Task=: 1

  expected=. 3 3 $ 'XXXO.O...'
  assert expected -: make_board 'XXXO.O...'
)

test_make_board_test_02=: monad define
  Description=: 'make an empty board'
  Task=: 1

  expected=. 3 3 $ '.........'
  assert expected -: make_board '.........'
)

test_marks_in_rows_test_03=: monad define
  Description=: 'count O in each row'
  Task=: 2

  expected=. 0 2 0
  assert expected -: 'O' marks_in_rows 3 3 $ 'XXXO.O...'
)

test_marks_in_rows_test_04=: monad define
  Description=: 'count X in each row'
  Task=: 2

  expected=. 2 2 0
  assert expected -: 'X' marks_in_rows 3 3 $ 'XOXXX.OOO'
)

test_marks_in_rows_test_05=: monad define
  Description=: 'count marks on an empty board'
  Task=: 2

  expected=. 0 0 0
  assert expected -: 'X' marks_in_rows 3 3 $ '.........'
)

test_is_winning_line_test_06=: monad define
  Description=: 'three marks O'
  Task=: 3

  expected=. 1
  assert expected -: is_winning_line 'OOO'
)

test_is_winning_line_test_07=: monad define
  Description=: 'three marks X'
  Task=: 3

  expected=. 1
  assert expected -: is_winning_line 'XXX'
)

test_is_winning_line_test_08=: monad define
  Description=: 'two marks X and one O'
  Task=: 3

  expected=. 0
  assert expected -: is_winning_line 'XOX'
)

test_is_winning_line_test_09=: monad define
  Description=: 'two marks X and an empty square'
  Task=: 3

  expected=. 0
  assert expected -: is_winning_line 'XX.'
)

test_is_winning_line_test_10=: monad define
  Description=: 'three empty squares'
  Task=: 3

  expected=. 0
  assert expected -: is_winning_line '...'
)

test_winning_rows_test_11=: monad define
  Description=: 'the first row wins'
  Task=: 4

  expected=. 1 0 0
  assert expected -: winning_rows 3 3 $ 'XXXO.O...'
)

test_winning_rows_test_12=: monad define
  Description=: 'two rows win'
  Task=: 4

  expected=. 1 0 1
  assert expected -: winning_rows 3 3 $ 'OOO.X.XXX'
)

test_winning_rows_test_13=: monad define
  Description=: 'no row wins'
  Task=: 4

  expected=. 0 0 0
  assert expected -: winning_rows 3 3 $ 'OX.OX..X.'
)

test_winning_columns_test_14=: monad define
  Description=: 'the middle column wins'
  Task=: 5

  expected=. 0 1 0
  assert expected -: winning_columns 3 3 $ 'OX.OX..X.'
)

test_winning_columns_test_15=: monad define
  Description=: 'the last column wins'
  Task=: 5

  expected=. 0 0 1
  assert expected -: winning_columns 3 3 $ 'X.OXXOO.O'
)

test_winning_columns_test_16=: monad define
  Description=: 'no column wins'
  Task=: 5

  expected=. 0 0 0
  assert expected -: winning_columns 3 3 $ 'XXXO.O...'
)

test_diagonals_test_17=: monad define
  Description=: 'the diagonals of a board with letters'
  Task=: 6

  expected=. 2 3 $ 'aeiceg'
  assert expected -: diagonals 3 3 $ 'abcdefghi'
)

test_diagonals_test_18=: monad define
  Description=: 'the diagonals of a board during a game'
  Task=: 6

  expected=. 2 3 $ 'XXOXX.'
  assert expected -: diagonals 3 3 $ 'XOXOX..OO'
)

test_is_won_test_19=: monad define
  Description=: 'won with a row'
  Task=: 7

  expected=. 1
  assert expected -: is_won 3 3 $ 'XXXO.O...'
)

test_is_won_test_20=: monad define
  Description=: 'won with a column'
  Task=: 7

  expected=. 1
  assert expected -: is_won 3 3 $ 'OX.OX..X.'
)

test_is_won_test_21=: monad define
  Description=: 'won with the first diagonal'
  Task=: 7

  expected=. 1
  assert expected -: is_won 3 3 $ 'O.X.OXX.O'
)

test_is_won_test_22=: monad define
  Description=: 'won with the second diagonal'
  Task=: 7

  expected=. 1
  assert expected -: is_won 3 3 $ 'O.X.XOX.O'
)

test_is_won_test_23=: monad define
  Description=: 'not won yet'
  Task=: 7

  expected=. 0
  assert expected -: is_won 3 3 $ 'XOXOX..OO'
)

test_is_won_test_24=: monad define
  Description=: 'an empty board is not won'
  Task=: 7

  expected=. 0
  assert expected -: is_won 3 3 $ '.........'
)

test_is_won_test_25=: monad define
  Description=: 'a full board without a winner'
  Task=: 7

  expected=. 0
  assert expected -: is_won 3 3 $ 'XOXXOOOXX'
)

test_won_boards_test_26=: monad define
  Description=: 'the first of two boards is won'
  Task=: 8

  expected=. 1 0
  assert expected -: won_boards 2 3 3 $ 'XXXO.O...XOXOX..OO'
)

test_won_boards_test_27=: monad define
  Description=: 'two of three boards are won'
  Task=: 8

  expected=. 0 1 1
  assert expected -: won_boards 3 3 3 $ 'XOXOX..OOOX.OX..X.O.X.XOX.O'
)

test_won_boards_test_28=: monad define
  Description=: 'a tournament with one board'
  Task=: 8

  expected=. , 0
  assert expected -: won_boards 1 3 3 $ '.'
)
