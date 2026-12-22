load 'problematic-probabilities.ijs'

test_rationalize_test_01=: monad define
  Description=: 'three probabilities'
  Task=: 1

  expected=. 1r4 2r5 1r2
  assert expected -: 1 2 3 rationalize 4 5 6
)

test_rationalize_test_02=: monad define
  Description=: 'five probabilities'
  Task=: 1

  expected=. 9r22 2r11 7r11 8r17 1r2
  assert expected -: 9 4 7 8 6 rationalize 22 22 11 17 12
)

test_rationalize_test_03=: monad define
  Description=: 'only one probability'
  Task=: 1

  expected=. , 1r3
  assert expected -: (, 5) rationalize , 15
)

test_rationalize_test_04=: monad define
  Description=: 'the probabilities are exact'
  Task=: 1

  expected=. 'rational'
  assert expected -: datatype 1 2 3 rationalize 4 5 6
)

test_rationalize_test_05=: monad define
  Description=: 'probabilities with large numbers'
  Task=: 1

  expected=. 1234567r7654321 2r3
  assert expected -: 1234567 2 rationalize 7654321 3
)

test_probabilities_test_06=: monad define
  Description=: 'three ordinary probabilities'
  Task=: 2

  expected=. 0.25 0.4 0.5
  assert expected -: 1 2 3 probabilities 4 5 6
)

test_probabilities_test_07=: monad define
  Description=: 'the probabilities are ordinary numbers'
  Task=: 2

  expected=. 'floating'
  assert expected -: datatype 1 2 3 probabilities 4 5 6
)

test_exact_mean_test_08=: monad define
  Description=: 'the mean of five probabilities'
  Task=: 3

  expected=. 1873629r4754750
  assert expected -: 6 5 9 8 9 exact_mean 21 19 13 25 22
)

test_exact_mean_test_09=: monad define
  Description=: 'the mean of two probabilities'
  Task=: 3

  expected=. 5r12
  assert expected -: 1 1 exact_mean 2 3
)

test_exact_mean_test_10=: monad define
  Description=: 'the mean is exact'
  Task=: 3

  expected=. 'rational'
  assert expected -: datatype 6 5 9 8 9 exact_mean 21 19 13 25 22
)

test_exact_mean_test_11=: monad define
  Description=: 'the mean with large numbers'
  Task=: 3

  expected=. 19012343r45925926
  assert expected -: 1234567 2 exact_mean 7654321 3
)

test_exact_chance_test_12=: monad define
  Description=: 'the chance for five things'
  Task=: 4

  expected=. 12r7315
  assert expected -: 9 8 5 4 3 exact_chance 22 14 19 25 18
)

test_exact_chance_test_13=: monad define
  Description=: 'the chance for two things'
  Task=: 4

  expected=. 1r6
  assert expected -: 1 1 exact_chance 2 3
)

test_exact_chance_test_14=: monad define
  Description=: 'the chance is exact'
  Task=: 4

  expected=. 'rational'
  assert expected -: datatype 9 8 5 4 3 exact_chance 22 14 19 25 18
)

test_exact_chance_test_15=: monad define
  Description=: 'the chance with large numbers'
  Task=: 4

  expected=. 2469134r22962963
  assert expected -: 1234567 2 exact_chance 7654321 3
)

test_count_results_test_16=: monad define
  Description=: 'two dice'
  Task=: 5

  expected=. 36
  assert expected -: 6 count_results 2
)

test_count_results_test_17=: monad define
  Description=: '30 dice'
  Task=: 5

  expected=. 221073919720733357899776x
  assert expected -: 6 count_results 30
)

test_count_results_test_18=: monad define
  Description=: 'every digit is right'
  Task=: 5

  NB. =!.0 compares without any tolerance
  expected=. 1
  assert expected -: 335544320000000000000000000000000x =!.0 (20 count_results 25)
)

test_count_results_test_19=: monad define
  Description=: 'the kind of the number is extended'
  Task=: 5

  expected=. 'extended'
  assert expected -: datatype 20 count_results 25
)

test_to_ordinary_test_20=: monad define
  Description=: 'one fraction'
  Task=: 6

  expected=. 0.25
  assert expected -: to_ordinary 1r4
)

test_to_ordinary_test_21=: monad define
  Description=: 'a list of fractions'
  Task=: 6

  expected=. 0.5 0.2 1.75
  assert expected -: to_ordinary 1r2 1r5 7r4
)

test_to_ordinary_test_22=: monad define
  Description=: 'the number is ordinary'
  Task=: 6

  expected=. 'floating'
  assert expected -: datatype to_ordinary 1873629r4754750
)
