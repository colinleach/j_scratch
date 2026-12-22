load 'phone-number-analysis.ijs'

test_split_number_test_01=: monad define
  Description=: 'split a number from New York'
  Task=: 1

  expected=. '212' ; '515' ; '9876'
  assert expected -: split_number '212-515-9876'
)

test_split_number_test_02=: monad define
  Description=: 'split a fake number'
  Task=: 1

  expected=. '631' ; '555' ; '1234'
  assert expected -: split_number '631-555-1234'
)

test_digits_only_test_03=: monad define
  Description=: 'the digits of a number from New York'
  Task=: 2

  expected=. '2125159876'
  assert expected -: digits_only '212-515-9876'
)

test_digits_only_test_04=: monad define
  Description=: 'the digits of a number with zeros'
  Task=: 2

  expected=. '0070004000'
  assert expected -: digits_only '007-000-4000'
)

test_is_new_york_test_05=: monad define
  Description=: 'a number from New York'
  Task=: 3

  expected=. 1
  assert expected -: is_new_york '212-515-9876'
)

test_is_new_york_test_06=: monad define
  Description=: 'a number from Long Island'
  Task=: 3

  expected=. 0
  assert expected -: is_new_york '631-515-9876'
)

test_is_new_york_test_07=: monad define
  Description=: '212 is in the wrong part'
  Task=: 3

  expected=. 0
  assert expected -: is_new_york '631-212-1234'
)

test_is_fake_test_08=: monad define
  Description=: 'a fake number'
  Task=: 4

  expected=. 1
  assert expected -: is_fake '631-555-1234'
)

test_is_fake_test_09=: monad define
  Description=: 'a number that is not fake'
  Task=: 4

  expected=. 0
  assert expected -: is_fake '631-515-9876'
)

test_is_fake_test_10=: monad define
  Description=: '555 is the area code'
  Task=: 4

  expected=. 0
  assert expected -: is_fake '555-212-5551'
)

test_analyze_test_11=: monad define
  Description=: 'not from New York, and fake'
  Task=: 5

  expected=. 0 ; 1 ; '1234'
  assert expected -: analyze '631-555-1234'
)

test_analyze_test_12=: monad define
  Description=: 'from New York, and not fake'
  Task=: 5

  expected=. 1 ; 0 ; '9876'
  assert expected -: analyze '212-515-9876'
)

test_analyze_test_13=: monad define
  Description=: 'from New York, and fake'
  Task=: 5

  expected=. 1 ; 1 ; '0000'
  assert expected -: analyze '212-555-0000'
)

test_has_valid_lengths_test_14=: monad define
  Description=: 'all the parts have the right length'
  Task=: 6

  expected=. 1
  assert expected -: has_valid_lengths '631-555-1234'
)

test_has_valid_lengths_test_15=: monad define
  Description=: 'a digit is missing'
  Task=: 6

  expected=. 0
  assert expected -: has_valid_lengths '631-55-1234'
)

test_has_valid_lengths_test_16=: monad define
  Description=: 'a digit is in the wrong part'
  Task=: 6

  expected=. 0
  assert expected -: has_valid_lengths '6315-55-1234'
)

test_has_valid_lengths_test_17=: monad define
  Description=: 'a part is missing'
  Task=: 6

  expected=. 0
  assert expected -: has_valid_lengths '631-5551234'
)

test_has_valid_lengths_test_18=: monad define
  Description=: 'there is one part too many'
  Task=: 6

  expected=. 0
  assert expected -: has_valid_lengths '631-555-1234-1'
)

test_count_fakes_test_19=: monad define
  Description=: 'one of two numbers is fake'
  Task=: 7

  expected=. 1
  assert expected -: count_fakes '631-555-1234' , LF , '212-515-9876' , LF
)

test_count_fakes_test_20=: monad define
  Description=: 'three of four numbers are fake'
  Task=: 7

  expected=. 3
  assert expected -: count_fakes '631-555-1234' , LF , '212-555-9876' , LF , '555-212-5551' , LF , '800-555-0000' , LF
)

test_count_fakes_test_21=: monad define
  Description=: 'none is fake'
  Task=: 7

  expected=. 0
  assert expected -: count_fakes '212-515-9876' , LF , '631-515-5555' , LF
)

test_count_fakes_test_22=: monad define
  Description=: 'only one line'
  Task=: 7

  expected=. 1
  assert expected -: count_fakes '631-555-1234' , LF
)
