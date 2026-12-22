load 'pipers-pie.ijs'

test_factorial_test_01=: monad define
  Description=: 'the factorial of 0'
  Task=: 1

  expected=. 1
  assert expected -: factorial 0
)

test_factorial_test_02=: monad define
  Description=: 'the factorial of 1'
  Task=: 1

  expected=. 1
  assert expected -: factorial 1
)

test_factorial_test_03=: monad define
  Description=: 'the factorial of 4'
  Task=: 1

  expected=. 24
  assert expected -: factorial 4
)

test_factorial_test_04=: monad define
  Description=: 'the factorial of 10'
  Task=: 1

  expected=. 3628800
  assert expected -: factorial 10
)

test_double_factorial_test_05=: monad define
  Description=: 'the double factorial of 0'
  Task=: 2

  expected=. 1
  assert expected -: double_factorial 0
)

test_double_factorial_test_06=: monad define
  Description=: 'the double factorial of 1'
  Task=: 2

  expected=. 1
  assert expected -: double_factorial 1
)

test_double_factorial_test_07=: monad define
  Description=: 'the double factorial of 2'
  Task=: 2

  expected=. 2
  assert expected -: double_factorial 2
)

test_double_factorial_test_08=: monad define
  Description=: 'the double factorial of 5'
  Task=: 2

  expected=. 15
  assert expected -: double_factorial 5
)

test_double_factorial_test_09=: monad define
  Description=: 'the double factorial of 6'
  Task=: 2

  expected=. 48
  assert expected -: double_factorial 6
)

test_double_factorial_test_10=: monad define
  Description=: 'the double factorial of 13'
  Task=: 2

  expected=. 135135
  assert expected -: double_factorial 13
)

test_pie_part_test_11=: monad define
  Description=: 'the first part'
  Task=: 3

  expected=. 1
  assert expected -: pie_part 0
)

test_pie_part_test_12=: monad define
  Description=: 'part 2'
  Task=: 3

  expected=. 2 % 15
  assert expected -: pie_part 2
)

test_pie_part_test_13=: monad define
  Description=: 'part 5'
  Task=: 3

  expected=. 120 % 10395
  assert expected -: pie_part 5
)

test_pipers_pi_test_14=: monad define
  Description=: 'only the first part'
  Task=: 4

  expected=. 2
  assert expected -: pipers_pi 0
)

test_pipers_pi_test_15=: monad define
  Description=: 'the first two parts'
  Task=: 4

  expected=. 8 % 3
  assert expected -: pipers_pi 1
)

test_pipers_pi_test_16=: monad define
  Description=: 'the first five parts'
  Task=: 4

  expected=. 2 * 1 + (1 % 3) + (2 % 15) + (6 % 105) + 24 % 945
  assert expected -: pipers_pi 4
)

test_pipers_pi_test_17=: monad define
  Description=: 'enough parts for all the digits'
  Task=: 4

  NB. 1p1 is pi
  expected=. 1p1
  assert expected -: pipers_pi 60
)

test_largest_pie_test_18=: monad define
  Description=: 'the largest pie is in the middle'
  Task=: 5

  expected=. 30
  assert expected -: largest_pie 24 30 28
)

test_largest_pie_test_19=: monad define
  Description=: 'the largest pie is the first'
  Task=: 5

  expected=. 31
  assert expected -: largest_pie 31 24 30 28
)

test_largest_pie_test_20=: monad define
  Description=: 'the largest pie is the last'
  Task=: 5

  expected=. 30.5
  assert expected -: largest_pie 24 28 30.5
)

test_largest_pie_test_21=: monad define
  Description=: 'only one pie'
  Task=: 5

  expected=. 26
  assert expected -: largest_pie , 26
)

test_largest_pie_test_22=: monad define
  Description=: 'two pies of the same size'
  Task=: 5

  expected=. 28
  assert expected -: largest_pie 28 28
)
