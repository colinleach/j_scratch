load 'bird-watcher.ijs'

test_total_count_test_01=: monad define
  Description=: 'total of six days'
  Task=: 1

  expected=. 19
  assert expected -: total_count 2 5 0 7 4 1
)

test_total_count_test_02=: monad define
  Description=: 'total of one day'
  Task=: 1

  expected=. 8
  assert expected -: total_count , 8
)

test_total_count_test_03=: monad define
  Description=: 'total without any birds'
  Task=: 1

  expected=. 0
  assert expected -: total_count 0 0 0
)

test_count_for_first_days_test_04=: monad define
  Description=: 'total of the first four days'
  Task=: 2

  expected=. 14
  assert expected -: 4 count_for_first_days 2 5 0 7 4 1
)

test_count_for_first_days_test_05=: monad define
  Description=: 'total of the first day'
  Task=: 2

  expected=. 2
  assert expected -: 1 count_for_first_days 2 5 0 7 4 1
)

test_count_for_first_days_test_06=: monad define
  Description=: 'total of all the days'
  Task=: 2

  expected=. 19
  assert expected -: 6 count_for_first_days 2 5 0 7 4 1
)

test_highest_count_test_07=: monad define
  Description=: 'the busiest day is in the middle'
  Task=: 3

  expected=. 7
  assert expected -: highest_count 2 5 0 7 4 1
)

test_highest_count_test_08=: monad define
  Description=: 'the busiest day is the first'
  Task=: 3

  expected=. 12
  assert expected -: highest_count 12 5 0 7
)

test_highest_count_test_09=: monad define
  Description=: 'the busiest day of only one'
  Task=: 3

  expected=. 3
  assert expected -: highest_count , 3
)

test_has_day_without_birds_test_10=: monad define
  Description=: 'one day without birds'
  Task=: 4

  expected=. 1
  assert expected -: has_day_without_birds 2 5 0 7 4 1
)

test_has_day_without_birds_test_11=: monad define
  Description=: 'no day without birds'
  Task=: 4

  expected=. 0
  assert expected -: has_day_without_birds 5 5 1 4 5 6
)

test_has_day_without_birds_test_12=: monad define
  Description=: 'several days without birds'
  Task=: 4

  expected=. 1
  assert expected -: has_day_without_birds 0 3 0 0
)

test_has_day_without_birds_test_13=: monad define
  Description=: 'only one day, without birds'
  Task=: 4

  expected=. 1
  assert expected -: has_day_without_birds , 0
)

test_busy_days_test_14=: monad define
  Description=: 'two busy days'
  Task=: 5

  expected=. 2
  assert expected -: busy_days 2 5 0 7 4 1
)

test_busy_days_test_15=: monad define
  Description=: 'a day with four birds is not busy'
  Task=: 5

  expected=. 0
  assert expected -: busy_days 4 4 4
)

test_busy_days_test_16=: monad define
  Description=: 'every day is a busy day'
  Task=: 5

  expected=. 3
  assert expected -: busy_days 5 9 12
)

test_always_busy_test_17=: monad define
  Description=: 'some days are not busy'
  Task=: 6

  expected=. 0
  assert expected -: always_busy 2 5 0 7 4 1
)

test_always_busy_test_18=: monad define
  Description=: 'all days are busy'
  Task=: 6

  expected=. 1
  assert expected -: always_busy 5 9 12
)

test_always_busy_test_19=: monad define
  Description=: 'no day is busy'
  Task=: 6

  expected=. 0
  assert expected -: always_busy 4 0 1
)

test_running_total_test_20=: monad define
  Description=: 'running total of six days'
  Task=: 7

  expected=. 2 7 7 14 18 19
  assert expected -: running_total 2 5 0 7 4 1
)

test_running_total_test_21=: monad define
  Description=: 'running total of seven days'
  Task=: 7

  expected=. 7 13 18 22 25 27 28
  assert expected -: running_total 7 6 5 4 3 2 1
)

test_running_total_test_22=: monad define
  Description=: 'running total of one day'
  Task=: 7

  expected=. , 4
  assert expected -: running_total , 4
)

test_record_so_far_test_23=: monad define
  Description=: 'the record is broken twice'
  Task=: 8

  expected=. 2 5 5 7 7 7
  assert expected -: record_so_far 2 5 0 7 4 1
)

test_record_so_far_test_24=: monad define
  Description=: 'the record is never broken'
  Task=: 8

  expected=. 7 7 7 7
  assert expected -: record_so_far 7 6 7 4
)

test_record_so_far_test_25=: monad define
  Description=: 'the record is broken every day'
  Task=: 8

  expected=. 1 2 3 4
  assert expected -: record_so_far 1 2 3 4
)
