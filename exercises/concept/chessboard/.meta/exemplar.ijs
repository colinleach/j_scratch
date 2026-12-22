alphabet=: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'

NB. y: size of the board
ranks=: monad define
  1 + i. y
)

NB. y: size of the board
files=: monad define
  (i. y) { alphabet
)

NB. y: size of the board
ranks_from_top=: monad define
  |. ranks y
)

NB. x: first rank,  y: last rank
ranks_between=: dyad define
  x + i. 1 + y - x
)

NB. x: first file,  y: last file
files_between=: dyad define
  ((alphabet i. x) ranks_between alphabet i. y) { alphabet
)

NB. y: size of the board
dark_ranks=: monad define
  1 + 2 * i. >. y % 2
)
