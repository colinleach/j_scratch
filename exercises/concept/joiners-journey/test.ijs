load 'joiners-journey.ijs'

test_with_kerf_test_01=: monad define
  Description=: 'a board of 100 centimeters'
  Task=: 1

  expected=. 102
  assert expected -: with_kerf 100
)

test_with_kerf_test_02=: monad define
  Description=: 'a board of 250 centimeters'
  Task=: 1

  expected=. 255
  assert expected -: with_kerf 250
)

test_with_kerf_test_03=: monad define
  Description=: 'a length with a fraction'
  Task=: 1

  expected=. 12.75
  assert expected -: with_kerf 12.5
)

test_kerf_and_finish_test_04=: monad define
  Description=: 'allowances for 100 centimeters'
  Task=: 2

  expected=. 2 5
  assert expected -: kerf_and_finish 100
)

test_kerf_and_finish_test_05=: monad define
  Description=: 'allowances for 50 centimeters'
  Task=: 2

  expected=. 1 2.5
  assert expected -: kerf_and_finish 50
)

test_cut_card_test_06=: monad define
  Description=: 'a card for 100 centimeters'
  Task=: 3

  expected=. 100 2 5
  assert expected -: cut_card 100
)

test_cut_card_test_07=: monad define
  Description=: 'a card for 240 centimeters'
  Task=: 3

  expected=. 240 4.8 12
  assert expected -: cut_card 240
)

test_per_piece_test_08=: monad define
  Description=: 'two pieces from 100 centimeters'
  Task=: 4

  expected=. 51
  assert expected -: 2 per_piece 100
)

test_per_piece_test_09=: monad define
  Description=: 'four pieces from 100 centimeters'
  Task=: 4

  expected=. 25.5
  assert expected -: 4 per_piece 100
)

test_per_piece_test_10=: monad define
  Description=: 'only one piece'
  Task=: 4

  expected=. 204
  assert expected -: 1 per_piece 200
)

test_compare_boards_test_11=: monad define
  Description=: 'boards of 50 and 100 centimeters'
  Task=: 5

  expected=. 1 2
  assert expected -: 50 compare_boards 100
)

test_compare_boards_test_12=: monad define
  Description=: 'the longer board is first'
  Task=: 5

  expected=. 6 3
  assert expected -: 300 compare_boards 150
)

test_total_kerf_test_13=: monad define
  Description=: 'three boards'
  Task=: 6

  expected=. 7
  assert expected -: total_kerf 50 100 200
)

test_total_kerf_test_14=: monad define
  Description=: 'one board'
  Task=: 6

  expected=. 4
  assert expected -: total_kerf , 200
)

test_shares_test_15=: monad define
  Description=: 'three customers'
  Task=: 7

  expected=. 0.125 0.25 0.625
  assert expected -: shares 50 100 250
)

test_shares_test_16=: monad define
  Description=: 'two equal lengths'
  Task=: 7

  expected=. 0.5 0.5
  assert expected -: shares 80 80
)

test_shares_test_17=: monad define
  Description=: 'only one customer'
  Task=: 7

  expected=. , 1
  assert expected -: shares , 120
)

test_label_test_18=: monad define
  Description=: 'a whole number'
  Task=: 8

  expected=. 'Length: 100'
  assert expected -: label 100
)

test_label_test_19=: monad define
  Description=: 'a number with a fraction'
  Task=: 8

  expected=. 'Length: 25.5'
  assert expected -: label 25.5
)
