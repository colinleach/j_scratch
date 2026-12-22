load 'high-school-sweetheart.ijs'

test_clean_name_test_01=: monad define
  Description=: 'a hyphen, and spaces at both ends'
  Task=: 1

  expected=. 'Jane Ann'
  assert expected -: clean_name ' Jane-Ann '
)

test_clean_name_test_02=: monad define
  Description=: 'nothing to clean'
  Task=: 1

  expected=. 'Robert'
  assert expected -: clean_name 'Robert'
)

test_clean_name_test_03=: monad define
  Description=: 'hyphens at both ends'
  Task=: 1

  expected=. 'Jane'
  assert expected -: clean_name '-Jane--'
)

test_clean_name_test_04=: monad define
  Description=: 'several hyphens'
  Task=: 1

  expected=. 'Mary Lou Ann Smith'
  assert expected -: clean_name 'Mary-Lou-Ann Smith'
)

test_first_letter_test_05=: monad define
  Description=: 'the first letter of Jane'
  Task=: 2

  expected=. 'J'
  assert expected -: first_letter 'Jane'
)

test_first_letter_test_06=: monad define
  Description=: 'a space before the first letter'
  Task=: 2

  expected=. 'J'
  assert expected -: first_letter ' Jane'
)

test_first_letter_test_07=: monad define
  Description=: 'a hyphen before a small letter'
  Task=: 2

  expected=. 'b'
  assert expected -: first_letter '-bob'
)

test_initial_test_08=: monad define
  Description=: 'a name with a capital letter'
  Task=: 3

  expected=. 'R.'
  assert expected -: initial 'Robert'
)

test_initial_test_09=: monad define
  Description=: 'a name with a small letter'
  Task=: 3

  expected=. 'R.'
  assert expected -: initial 'robert'
)

test_initial_test_10=: monad define
  Description=: 'spaces and a small letter'
  Task=: 3

  expected=. 'L.'
  assert expected -: initial '  lynn '
)

test_percentage_test_11=: monad define
  Description=: 'round down'
  Task=: 4

  expected=. '87%'
  assert expected -: percentage 0.874
)

test_percentage_test_12=: monad define
  Description=: 'round up'
  Task=: 4

  expected=. '88%'
  assert expected -: percentage 0.876
)

test_percentage_test_13=: monad define
  Description=: 'a perfect match'
  Task=: 4

  expected=. '100%'
  assert expected -: percentage 1
)

test_percentage_test_14=: monad define
  Description=: 'not a match at all'
  Task=: 4

  expected=. '0%'
  assert expected -: percentage 0
)

test_percentage_test_15=: monad define
  Description=: 'only one digit'
  Task=: 4

  expected=. '3%'
  assert expected -: percentage 0.03
)

test_couple_test_16=: monad define
  Description=: 'Blake and Riley'
  Task=: 5

  expected=. '❤ B.  +  R. ❤'
  assert expected -: 'Blake Miller' couple 'Riley Lewis'
)

test_couple_test_17=: monad define
  Description=: 'names that have to be cleaned'
  Task=: 5

  expected=. '❤ J.  +  M. ❤'
  assert expected -: ' jane-ann' couple '-mark '
)
