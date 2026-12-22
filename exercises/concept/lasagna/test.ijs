load 'lasagna.ijs'

test_expected_minutes_in_oven_test_01=: monad define
  Description=: 'expected minutes in the oven'
  Task=: 1

  expected=. 40
  assert expected -: expected_minutes_in_oven
)

test_remaining_minutes_in_oven_test_02=: monad define
  Description=: 'remaining minutes after 25 minutes'
  Task=: 2

  expected=. 15
  assert expected -: remaining_minutes_in_oven 25
)

test_remaining_minutes_in_oven_test_03=: monad define
  Description=: 'remaining minutes after 30 minutes'
  Task=: 2

  expected=. 10
  assert expected -: remaining_minutes_in_oven 30
)

test_remaining_minutes_in_oven_test_04=: monad define
  Description=: 'remaining minutes before baking starts'
  Task=: 2

  expected=. 40
  assert expected -: remaining_minutes_in_oven 0
)

test_remaining_minutes_in_oven_test_05=: monad define
  Description=: 'no remaining minutes when the lasagna is done'
  Task=: 2

  expected=. 0
  assert expected -: remaining_minutes_in_oven 40
)

test_preparation_time_in_minutes_test_06=: monad define
  Description=: 'preparation time for one layer'
  Task=: 3

  expected=. 2
  assert expected -: preparation_time_in_minutes 1
)

test_preparation_time_in_minutes_test_07=: monad define
  Description=: 'preparation time for two layers'
  Task=: 3

  expected=. 4
  assert expected -: preparation_time_in_minutes 2
)

test_preparation_time_in_minutes_test_08=: monad define
  Description=: 'preparation time for four layers'
  Task=: 3

  expected=. 8
  assert expected -: preparation_time_in_minutes 4
)

test_preparation_time_in_minutes_test_09=: monad define
  Description=: 'preparation time for no layers'
  Task=: 3

  expected=. 0
  assert expected -: preparation_time_in_minutes 0
)

test_total_time_in_minutes_test_10=: monad define
  Description=: 'total time for one layer after 30 minutes'
  Task=: 4

  expected=. 32
  assert expected -: 1 total_time_in_minutes 30
)

test_total_time_in_minutes_test_11=: monad define
  Description=: 'total time for three layers after 20 minutes'
  Task=: 4

  expected=. 26
  assert expected -: 3 total_time_in_minutes 20
)

test_total_time_in_minutes_test_12=: monad define
  Description=: 'total time for four layers after 8 minutes'
  Task=: 4

  expected=. 16
  assert expected -: 4 total_time_in_minutes 8
)

test_total_time_in_minutes_test_13=: monad define
  Description=: 'total time before baking starts'
  Task=: 4

  expected=. 6
  assert expected -: 3 total_time_in_minutes 0
)
