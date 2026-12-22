load 'chessboard.ijs'

test_ranks_test_01=: monad define
  Description=: 'the ranks of a normal board'
  Task=: 1

  expected=. 1 2 3 4 5 6 7 8
  assert expected -: ranks 8
)

test_ranks_test_02=: monad define
  Description=: 'the ranks of a small board'
  Task=: 1

  expected=. 1 2 3
  assert expected -: ranks 3
)

test_ranks_test_03=: monad define
  Description=: 'the only rank of a tiny board'
  Task=: 1

  expected=. , 1
  assert expected -: ranks 1
)

test_files_test_04=: monad define
  Description=: 'the files of a normal board'
  Task=: 2

  expected=. 'ABCDEFGH'
  assert expected -: files 8
)

test_files_test_05=: monad define
  Description=: 'the files of a large board'
  Task=: 2

  expected=. 'ABCDEFGHIJKL'
  assert expected -: files 12
)

test_files_test_06=: monad define
  Description=: 'the only file of a tiny board'
  Task=: 2

  expected=. , 'A'
  assert expected -: files 1
)

test_files_test_07=: monad define
  Description=: 'the files of the largest board'
  Task=: 2

  expected=. 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  assert expected -: files 26
)

test_ranks_from_top_test_08=: monad define
  Description=: 'the ranks of a normal board, from the top'
  Task=: 3

  expected=. 8 7 6 5 4 3 2 1
  assert expected -: ranks_from_top 8
)

test_ranks_from_top_test_09=: monad define
  Description=: 'the ranks of a small board, from the top'
  Task=: 3

  expected=. 4 3 2 1
  assert expected -: ranks_from_top 4
)

test_ranks_from_top_test_10=: monad define
  Description=: 'the only rank of a tiny board, from the top'
  Task=: 3

  expected=. , 1
  assert expected -: ranks_from_top 1
)

test_ranks_between_test_11=: monad define
  Description=: 'a move over four ranks'
  Task=: 4

  expected=. 3 4 5 6
  assert expected -: 3 ranks_between 6
)

test_ranks_between_test_12=: monad define
  Description=: 'a move over the whole board'
  Task=: 4

  expected=. 1 2 3 4 5 6 7 8
  assert expected -: 1 ranks_between 8
)

test_ranks_between_test_13=: monad define
  Description=: 'no move at all'
  Task=: 4

  expected=. , 5
  assert expected -: 5 ranks_between 5
)

test_files_between_test_14=: monad define
  Description=: 'a move over four files'
  Task=: 5

  expected=. 'CDEF'
  assert expected -: 'C' files_between 'F'
)

test_files_between_test_15=: monad define
  Description=: 'a move to the next file'
  Task=: 5

  expected=. 'YZ'
  assert expected -: 'Y' files_between 'Z'
)

test_files_between_test_16=: monad define
  Description=: 'no move to another file'
  Task=: 5

  expected=. , 'A'
  assert expected -: 'A' files_between 'A'
)

test_dark_ranks_test_17=: monad define
  Description=: 'the dark ranks of a normal board'
  Task=: 6

  expected=. 1 3 5 7
  assert expected -: dark_ranks 8
)

test_dark_ranks_test_18=: monad define
  Description=: 'the dark ranks when the size is odd'
  Task=: 6

  expected=. 1 3 5
  assert expected -: dark_ranks 5
)

test_dark_ranks_test_19=: monad define
  Description=: 'the only dark rank of a tiny board'
  Task=: 6

  expected=. , 1
  assert expected -: dark_ranks 1
)
