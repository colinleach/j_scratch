load 'lucas-numbers.ijs'

test_next_pair_test_01=: monad define
  Description=: 'the pair after the first one'
  Task=: 1

  expected=. 1 3
  assert expected -: next_pair 2 1
)

test_next_pair_test_02=: monad define
  Description=: 'the pair after 3 and 4'
  Task=: 1

  expected=. 4 7
  assert expected -: next_pair 3 4
)

test_next_pair_test_03=: monad define
  Description=: 'a pair of larger numbers'
  Task=: 1

  expected=. 47 76
  assert expected -: next_pair 29 47
)

test_lucas_number_test_04=: monad define
  Description=: 'the first number'
  Task=: 2

  expected=. 2
  assert expected -: lucas_number 0
)

test_lucas_number_test_05=: monad define
  Description=: 'the second number'
  Task=: 2

  expected=. 1
  assert expected -: lucas_number 1
)

test_lucas_number_test_06=: monad define
  Description=: 'the number with index 6'
  Task=: 2

  expected=. 18
  assert expected -: lucas_number 6
)

test_lucas_number_test_07=: monad define
  Description=: 'the number with index 40'
  Task=: 2

  expected=. 228826127
  assert expected -: lucas_number 40
)

test_generate_test_08=: monad define
  Description=: 'only one number'
  Task=: 3

  expected=. , 2
  assert expected -: generate 1
)

test_generate_test_09=: monad define
  Description=: 'two numbers'
  Task=: 3

  expected=. 2 1
  assert expected -: generate 2
)

test_generate_test_10=: monad define
  Description=: 'three numbers'
  Task=: 3

  expected=. 2 1 3
  assert expected -: generate 3
)

test_generate_test_11=: monad define
  Description=: 'eight numbers'
  Task=: 3

  expected=. 2 1 3 4 7 11 18 29
  assert expected -: generate 8
)

test_next_ratio_test_12=: monad define
  Description=: 'the ratio after 2'
  Task=: 4

  expected=. 1.5
  assert expected -: next_ratio 2
)

test_next_ratio_test_13=: monad define
  Description=: 'the ratio after 0.5'
  Task=: 4

  expected=. 3
  assert expected -: next_ratio 0.5
)

test_ratios_test_14=: monad define
  Description=: 'six ratios, starting with 1'
  Task=: 5

  expected=. 1 2 , (3 % 2) , (5 % 3) , (8 % 5) , 13 % 8
  assert expected -: 6 ratios 1
)

test_ratios_test_15=: monad define
  Description=: 'three ratios, starting with 0.5'
  Task=: 5

  expected=. 0.5 3 , 4 % 3
  assert expected -: 3 ratios 0.5
)

test_ratios_test_16=: monad define
  Description=: 'only one ratio'
  Task=: 5

  expected=. , 7
  assert expected -: 1 ratios 7
)

test_final_ratio_test_17=: monad define
  Description=: 'start with 1'
  Task=: 6

  NB. %: is the square root
  expected=. (1 + %: 5) % 2
  assert expected -: final_ratio 1
)

test_final_ratio_test_18=: monad define
  Description=: 'start with a large ratio'
  Task=: 6

  NB. %: is the square root
  expected=. (1 + %: 5) % 2
  assert expected -: final_ratio 1000
)

test_limited_step_test_19=: monad define
  Description=: 'there is room'
  Task=: 7

  expected=. 4 7
  assert expected -: 10 limited_step 3 4
)

test_limited_step_test_20=: monad define
  Description=: 'there is no room'
  Task=: 7

  expected=. 4 7
  assert expected -: 10 limited_step 4 7
)

test_limited_step_test_21=: monad define
  Description=: 'the sum is exactly the limit'
  Task=: 7

  expected=. 7 11
  assert expected -: 11 limited_step 4 7
)

test_largest_lucas_test_22=: monad define
  Description=: 'a limit between two numbers'
  Task=: 8

  expected=. 7
  assert expected -: largest_lucas 10
)

test_largest_lucas_test_23=: monad define
  Description=: 'the limit is a Lucas number'
  Task=: 8

  expected=. 11
  assert expected -: largest_lucas 11
)

test_largest_lucas_test_24=: monad define
  Description=: 'the smallest limit'
  Task=: 8

  expected=. 3
  assert expected -: largest_lucas 3
)

test_largest_lucas_test_25=: monad define
  Description=: 'a large limit'
  Task=: 8

  expected=. 710647
  assert expected -: largest_lucas 1000000
)
