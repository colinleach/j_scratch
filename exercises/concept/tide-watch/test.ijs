load 'tide-watch.ijs'

test_changes_test_01=: monad define
  Description=: 'changes between five readings'
  Task=: 1

  expected=. 30 _5 0 35
  assert expected -: changes 120 150 145 145 180
)

test_changes_test_02=: monad define
  Description=: 'the water falls all the time'
  Task=: 1

  expected=. _10 _20 _30
  assert expected -: changes 100 90 70 40
)

test_changes_test_03=: monad define
  Description=: 'only two readings'
  Task=: 1

  expected=. , 5
  assert expected -: changes 80 85
)

test_is_rising_test_04=: monad define
  Description=: 'the water rises twice'
  Task=: 2

  expected=. 1 0 0 1
  assert expected -: is_rising 120 150 145 145 180
)

test_is_rising_test_05=: monad define
  Description=: 'the water never rises'
  Task=: 2

  expected=. 0 0 0
  assert expected -: is_rising 100 90 90 40
)

test_is_rising_test_06=: monad define
  Description=: 'only two readings, and the water rises'
  Task=: 2

  expected=. , 1
  assert expected -: is_rising 80 85
)

test_moving_average_test_07=: monad define
  Description=: 'averages of two readings'
  Task=: 3

  expected=. 135 147.5 145 162.5
  assert expected -: 2 moving_average 120 150 145 145 180
)

test_moving_average_test_08=: monad define
  Description=: 'averages of four readings'
  Task=: 3

  expected=. 140 155
  assert expected -: 4 moving_average 120 150 145 145 180
)

test_moving_average_test_09=: monad define
  Description=: 'averages of one reading'
  Task=: 3

  expected=. 120 150 145 145 180
  assert expected -: 1 moving_average 120 150 145 145 180
)

test_moving_average_test_10=: monad define
  Description=: 'one average of all the readings'
  Task=: 3

  expected=. , 148
  assert expected -: 5 moving_average 120 150 145 145 180
)

test_safe_depth_test_11=: monad define
  Description=: 'a stay of three readings'
  Task=: 4

  expected=. 120 145 145
  assert expected -: 3 safe_depth 120 150 145 145 180
)

test_safe_depth_test_12=: monad define
  Description=: 'a stay of two readings'
  Task=: 4

  expected=. 120 145 145 145
  assert expected -: 2 safe_depth 120 150 145 145 180
)

test_safe_depth_test_13=: monad define
  Description=: 'a stay for the whole time'
  Task=: 4

  expected=. , 120
  assert expected -: 5 safe_depth 120 150 145 145 180
)

test_daily_high_test_14=: monad define
  Description=: 'two complete days and a part of the next'
  Task=: 5

  expected=. 150 180 160
  assert expected -: 3 daily_high 120 150 145 145 180 170 160
)

test_daily_high_test_15=: monad define
  Description=: 'two complete days'
  Task=: 5

  expected=. 150 180
  assert expected -: 3 daily_high 120 150 145 145 180 170
)

test_daily_high_test_16=: monad define
  Description=: 'days with two readings'
  Task=: 5

  expected=. 150 145 180 160
  assert expected -: 2 daily_high 120 150 145 145 180 170 160
)

test_daily_high_test_17=: monad define
  Description=: 'one day that is not complete'
  Task=: 5

  expected=. , 150
  assert expected -: 4 daily_high 120 150 145
)

test_count_high_tides_test_18=: monad define
  Description=: 'two high tides'
  Task=: 6

  expected=. 2
  assert expected -: count_high_tides 120 150 145 145 180 170 160
)

test_count_high_tides_test_19=: monad define
  Description=: 'the first and the last reading do not count'
  Task=: 6

  expected=. 0
  assert expected -: count_high_tides 200 150 145 190
)

test_count_high_tides_test_20=: monad define
  Description=: 'two equal readings are not a high tide'
  Task=: 6

  expected=. 0
  assert expected -: count_high_tides 100 150 150 100
)

test_count_high_tides_test_21=: monad define
  Description=: 'three high tides'
  Task=: 6

  expected=. 3
  assert expected -: count_high_tides 1 5 2 6 3 7 4
)
