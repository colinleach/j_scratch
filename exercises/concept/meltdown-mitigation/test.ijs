load 'meltdown-mitigation.ijs'

test_is_too_hot_test_01=: monad define
  Description=: 'exactly 800 kelvin is too hot'
  Task=: 1

  expected=. 1
  assert expected -: is_too_hot 800
)

test_is_too_hot_test_02=: monad define
  Description=: 'just below 800 kelvin is not too hot'
  Task=: 1

  expected=. 0
  assert expected -: is_too_hot 799.9
)

test_is_too_hot_test_03=: monad define
  Description=: 'several sensors'
  Task=: 1

  expected=. 0 1 0
  assert expected -: is_too_hot 750 820 799
)

test_is_too_hot_test_04=: monad define
  Description=: 'a list with one sensor'
  Task=: 1

  expected=. , 1
  assert expected -: is_too_hot , 900
)

test_is_criticality_balanced_test_05=: monad define
  Description=: 'balanced'
  Task=: 2

  expected=. 1
  assert expected -: 750 is_criticality_balanced 600
)

test_is_criticality_balanced_test_06=: monad define
  Description=: 'balanced, close to two limits'
  Task=: 2

  expected=. 1
  assert expected -: 799 is_criticality_balanced 501
)

test_is_criticality_balanced_test_07=: monad define
  Description=: 'not balanced: the product is exactly 500000'
  Task=: 2

  expected=. 0
  assert expected -: 500 is_criticality_balanced 1000
)

test_is_criticality_balanced_test_08=: monad define
  Description=: 'not balanced: the temperature is 800'
  Task=: 2

  expected=. 0
  assert expected -: 800 is_criticality_balanced 501
)

test_is_criticality_balanced_test_09=: monad define
  Description=: 'not balanced: 500 neutrons'
  Task=: 2

  expected=. 0
  assert expected -: 499 is_criticality_balanced 500
)

test_is_criticality_balanced_test_10=: monad define
  Description=: 'not balanced: the product is too large'
  Task=: 2

  expected=. 0
  assert expected -: 799 is_criticality_balanced 1000
)

test_is_criticality_balanced_test_11=: monad define
  Description=: 'not balanced: too hot'
  Task=: 2

  expected=. 0
  assert expected -: 900 is_criticality_balanced 501
)

test_is_output_normal_test_12=: monad define
  Description=: 'normal output, at the target'
  Task=: 3

  expected=. 1
  assert expected -: 1000 is_output_normal 1000
)

test_is_output_normal_test_13=: monad define
  Description=: 'normal output, at the lower limit'
  Task=: 3

  expected=. 1
  assert expected -: 1000 is_output_normal 900
)

test_is_output_normal_test_14=: monad define
  Description=: 'normal output, at the upper limit'
  Task=: 3

  expected=. 1
  assert expected -: 1000 is_output_normal 1100
)

test_is_output_normal_test_15=: monad define
  Description=: 'output below the lower limit'
  Task=: 3

  expected=. 0
  assert expected -: 5000 is_output_normal 4499
)

test_is_output_normal_test_16=: monad define
  Description=: 'output above the upper limit'
  Task=: 3

  expected=. 0
  assert expected -: 5000 is_output_normal 5501
)

test_status_code_test_17=: monad define
  Description=: 'status danger'
  Task=: 4

  expected=. 2
  assert expected -: 1000 status_code 1200
)

test_status_code_test_18=: monad define
  Description=: 'status normal, at the upper limit'
  Task=: 4

  expected=. 1
  assert expected -: 1000 status_code 1100
)

test_status_code_test_19=: monad define
  Description=: 'status normal, at the target'
  Task=: 4

  expected=. 1
  assert expected -: 1000 status_code 1000
)

test_status_code_test_20=: monad define
  Description=: 'status normal, at the lower limit'
  Task=: 4

  expected=. 1
  assert expected -: 1000 status_code 900
)

test_status_code_test_21=: monad define
  Description=: 'status low'
  Task=: 4

  expected=. 0
  assert expected -: 1000 status_code 899
)

test_status_code_test_22=: monad define
  Description=: 'status low, without any output'
  Task=: 4

  expected=. 0
  assert expected -: 5000 status_code 0
)

test_changed_readings_test_23=: monad define
  Description=: 'one reading of three has changed'
  Task=: 5

  expected=. 0 1 0
  assert expected -: 700 710 705 changed_readings 700 715 705
)

test_changed_readings_test_24=: monad define
  Description=: 'no reading has changed'
  Task=: 5

  expected=. 0 0 0 0
  assert expected -: 700 710 705 1 changed_readings 700 710 705 1
)

test_changed_readings_test_25=: monad define
  Description=: 'every reading has changed'
  Task=: 5

  expected=. 1 1
  assert expected -: 700 710 changed_readings 710 700
)

test_readings_match_test_26=: monad define
  Description=: 'the readings are the same'
  Task=: 6

  expected=. 1
  assert expected -: 700 715 705 readings_match 700 715 705
)

test_readings_match_test_27=: monad define
  Description=: 'one reading is different'
  Task=: 6

  expected=. 0
  assert expected -: 700 715 705 readings_match 700 716 705
)

test_readings_match_test_28=: monad define
  Description=: 'a reading is missing'
  Task=: 6

  expected=. 0
  assert expected -: 700 715 705 readings_match 700 715
)

test_readings_match_test_29=: monad define
  Description=: 'the same readings in another order'
  Task=: 6

  expected=. 0
  assert expected -: 700 715 readings_match 715 700
)
