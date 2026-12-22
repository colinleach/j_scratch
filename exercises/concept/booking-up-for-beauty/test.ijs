load 'booking-up-for-beauty.ijs'

test_schedule_test_01=: monad define
  Description=: 'read an appointment'
  Task=: 1

  expected=. 2023 7 25 13 45
  assert expected -: schedule '07/25/2023 13:45'
)

test_schedule_test_02=: monad define
  Description=: 'the month comes first'
  Task=: 1

  expected=. 2024 2 3 9 5
  assert expected -: schedule '02/03/2024 09:05'
)

test_schedule_test_03=: monad define
  Description=: 'midnight on the last day of a year'
  Task=: 1

  expected=. 1999 12 31 0 0
  assert expected -: schedule '12/31/1999 00:00'
)

test_has_passed_test_04=: monad define
  Description=: 'a long time ago'
  Task=: 2

  expected=. 1
  assert expected -: has_passed 1999 12 31 9 0
)

test_has_passed_test_05=: monad define
  Description=: 'far in the future'
  Task=: 2

  expected=. 0
  assert expected -: has_passed 2999 1 1 9 0
)

test_has_passed_test_06=: monad define
  Description=: 'yesterday'
  Task=: 2

  yesterday=. todate (todayno 3 {. 6!:0 '') - 1
  assert 1 -: has_passed yesterday , 23 59
)

test_has_passed_test_07=: monad define
  Description=: 'early today'
  Task=: 2

  today=. 3 {. 6!:0 ''
  assert 0 -: has_passed today , 0 0
)

test_has_passed_test_08=: monad define
  Description=: 'tomorrow'
  Task=: 2

  tomorrow=. todate 1 + todayno 3 {. 6!:0 ''
  assert 0 -: has_passed tomorrow , 0 0
)

test_is_afternoon_test_09=: monad define
  Description=: 'in the afternoon'
  Task=: 3

  expected=. 1
  assert expected -: is_afternoon 2023 3 29 15 0
)

test_is_afternoon_test_10=: monad define
  Description=: 'exactly at noon'
  Task=: 3

  expected=. 1
  assert expected -: is_afternoon 2023 3 29 12 0
)

test_is_afternoon_test_11=: monad define
  Description=: 'one minute before noon'
  Task=: 3

  expected=. 0
  assert expected -: is_afternoon 2023 3 29 11 59
)

test_is_afternoon_test_12=: monad define
  Description=: 'one minute before the evening'
  Task=: 3

  expected=. 1
  assert expected -: is_afternoon 2023 3 29 17 59
)

test_is_afternoon_test_13=: monad define
  Description=: 'the beginning of the evening'
  Task=: 3

  expected=. 0
  assert expected -: is_afternoon 2023 3 29 18 0
)

test_is_open_test_14=: monad define
  Description=: 'a Wednesday'
  Task=: 4

  expected=. 1
  assert expected -: is_open 2023 3 29 15 0
)

test_is_open_test_15=: monad define
  Description=: 'a Sunday'
  Task=: 4

  expected=. 0
  assert expected -: is_open 2023 4 2 15 0
)

test_is_open_test_16=: monad define
  Description=: 'a Saturday'
  Task=: 4

  expected=. 1
  assert expected -: is_open 2023 4 1 15 0
)

test_postpone_test_17=: monad define
  Description=: 'one week later'
  Task=: 5

  expected=. 2023 4 5 15 0
  assert expected -: 7 postpone 2023 3 29 15 0
)

test_postpone_test_18=: monad define
  Description=: 'one day later in a leap year'
  Task=: 5

  expected=. 2024 2 29 9 30
  assert expected -: 1 postpone 2024 2 28 9 30
)

test_postpone_test_19=: monad define
  Description=: 'into the next year'
  Task=: 5

  expected=. 2024 1 10 18 15
  assert expected -: 10 postpone 2023 12 31 18 15
)

test_postpone_test_20=: monad define
  Description=: 'no days'
  Task=: 5

  expected=. 2023 3 29 15 0
  assert expected -: 0 postpone 2023 3 29 15 0
)

test_postpone_test_21=: monad define
  Description=: 'a negative number of days'
  Task=: 5

  expected=. 2023 2 28 9 30
  assert expected -: _1 postpone 2023 3 1 9 30
)

test_describe_test_22=: monad define
  Description=: 'zeros in the time'
  Task=: 6

  expected=. 'You have an appointment on Wednesday, March 29, 2023 at 09:05'
  assert expected -: describe 2023 3 29 9 5
)

test_describe_test_23=: monad define
  Description=: 'two digits in the time'
  Task=: 6

  expected=. 'You have an appointment on Thursday, February 29, 2024 at 15:30'
  assert expected -: describe 2024 2 29 15 30
)

test_describe_test_24=: monad define
  Description=: 'the first day of a year'
  Task=: 6

  expected=. 'You have an appointment on Saturday, January 1, 2000 at 00:00'
  assert expected -: describe 2000 1 1 0 0
)

test_anniversary_test_25=: monad define
  Description=: 'the anniversary in this year'
  Task=: 7

  year=. {. 6!:0 ''
  assert (year , 9 15) -: anniversary ''
)
