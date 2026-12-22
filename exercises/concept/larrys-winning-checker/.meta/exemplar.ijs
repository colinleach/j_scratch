NB. y: string of 9 characters
make_board=: monad define
  3 3 $ y
)

NB. x: mark,  y: board
marks_in_rows=: dyad define
  +/"1 x = y
)

NB. y: string of 3 characters
is_winning_line=: monad define
  (*./ y = {. y) *. '.' ~: {. y
)

NB. y: board
winning_rows=: monad define
  is_winning_line"1 y
)

NB. y: board
winning_columns=: monad define
  winning_rows |: y
)

NB. y: board
diagonals=: monad define
  (2 3 $ 0 4 8 2 4 6) { , y
)

NB. y: board
is_won=: monad define
  +./ winning_rows y , (|: y) , diagonals y
)

NB. y: array of boards
won_boards=: monad define
  is_won"2 y
)
