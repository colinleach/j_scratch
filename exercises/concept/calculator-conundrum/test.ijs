load 'calculator-conundrum.ijs'

test_operation_index_test_01=: monad define
  Description=: 'the index of +'
  Task=: 1

  expected=. 0
  assert expected -: operation_index '+'
)

test_operation_index_test_02=: monad define
  Description=: 'the index of *'
  Task=: 1

  expected=. 1
  assert expected -: operation_index '*'
)

test_operation_index_test_03=: monad define
  Description=: 'the index of /'
  Task=: 1

  expected=. 2
  assert expected -: operation_index '/'
)

test_operation_index_test_04=: monad define
  Description=: 'an unknown character'
  Task=: 1

  expected=. 3
  assert expected -: operation_index '-'
)

test_compute_test_05=: monad define
  Description=: 'an addition'
  Task=: 2

  expected=. 67
  assert expected -: '+' compute 16 51
)

test_compute_test_06=: monad define
  Description=: 'a multiplication'
  Task=: 2

  expected=. 192
  assert expected -: '*' compute 32 6
)

test_compute_test_07=: monad define
  Description=: 'a division'
  Task=: 2

  expected=. 128
  assert expected -: '/' compute 512 4
)

test_compute_test_08=: monad define
  Description=: 'a division with a remainder'
  Task=: 2

  expected=. 3.5
  assert expected -: '/' compute 7 2
)

test_show_test_09=: monad define
  Description=: 'show an addition'
  Task=: 3

  expected=. '16 + 51 = 67'
  assert expected -: '+' show 16 51
)

test_show_test_10=: monad define
  Description=: 'show a multiplication'
  Task=: 3

  expected=. '32 * 6 = 192'
  assert expected -: '*' show 32 6
)

test_show_test_11=: monad define
  Description=: 'show a division'
  Task=: 3

  expected=. '7 / 2 = 3.5'
  assert expected -: '/' show 7 2
)

test_compare_test_12=: monad define
  Description=: 'the first number is less'
  Task=: 4

  expected=. 'less'
  assert expected -: 3 compare 8
)

test_compare_test_13=: monad define
  Description=: 'the numbers are equal'
  Task=: 4

  expected=. 'equal'
  assert expected -: 8 compare 8
)

test_compare_test_14=: monad define
  Description=: 'the first number is greater'
  Task=: 4

  expected=. 'greater'
  assert expected -: 8 compare 3
)

test_problem_test_15=: monad define
  Description=: 'a possible calculation'
  Task=: 5

  expected=. 0
  assert expected -: '*' problem 32 6
)

test_problem_test_16=: monad define
  Description=: 'a division by zero'
  Task=: 5

  expected=. 1
  assert expected -: '/' problem 512 0
)

test_problem_test_17=: monad define
  Description=: 'zero is the first number of a division'
  Task=: 5

  expected=. 0
  assert expected -: '/' problem 0 5
)

test_problem_test_18=: monad define
  Description=: 'a multiplication by zero'
  Task=: 5

  expected=. 0
  assert expected -: '*' problem 5 0
)

test_problem_test_19=: monad define
  Description=: 'an unknown operation'
  Task=: 5

  expected=. 2
  assert expected -: '-' problem 100 10
)

test_problem_test_20=: monad define
  Description=: 'an unknown operation with zero'
  Task=: 5

  expected=. 2
  assert expected -: '-' problem 5 0
)

test_calculate_test_21=: monad define
  Description=: 'calculate a multiplication'
  Task=: 6

  expected=. '32 * 6 = 192'
  assert expected -: '*' calculate 32 6
)

test_calculate_test_22=: monad define
  Description=: 'calculate zero divided by a number'
  Task=: 6

  expected=. '0 / 5 = 0'
  assert expected -: '/' calculate 0 5
)

test_calculate_test_23=: monad define
  Description=: 'refuse a division by zero'
  Task=: 6

  expected=. 'Division by zero is not allowed.'
  assert expected -: '/' calculate 512 0
)

test_calculate_test_24=: monad define
  Description=: 'refuse an unknown operation'
  Task=: 6

  expected=. 'Unknown operation.'
  assert expected -: '^' calculate 100 10
)
