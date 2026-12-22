load 'squeaky-clean.ijs'

test_remove_extras_test_01=: monad define
  Description=: 'spaces and a digit'
  Task=: 1

  expected=. 'mynameb'
  assert expected -: remove_extras ' my name 2b '
)

test_remove_extras_test_02=: monad define
  Description=: 'all the digits'
  Task=: 1

  expected=. 'ab'
  assert expected -: remove_extras 'a0123456789b'
)

test_remove_extras_test_03=: monad define
  Description=: 'nothing to remove'
  Task=: 1

  expected=. 'my-name.X'
  assert expected -: remove_extras 'my-name.X'
)

test_remove_extras_test_04=: monad define
  Description=: 'only spaces'
  Task=: 1

  expected=. ''
  assert expected -: remove_extras '   '
)

test_dots_to_hyphens_test_05=: monad define
  Description=: 'two dots'
  Task=: 2

  expected=. 'first-name-x'
  assert expected -: dots_to_hyphens 'first.name.x'
)

test_dots_to_hyphens_test_06=: monad define
  Description=: 'only dots'
  Task=: 2

  expected=. '---'
  assert expected -: dots_to_hyphens '...'
)

test_dots_to_hyphens_test_07=: monad define
  Description=: 'no dots'
  Task=: 2

  expected=. 'a-B_c 1'
  assert expected -: dots_to_hyphens 'a-B_c 1'
)

test_is_small_letter_test_08=: monad define
  Description=: 'small letters and others'
  Task=: 3

  expected=. 1 0 0 1
  assert expected -: is_small_letter 'aB-z'
)

test_is_small_letter_test_09=: monad define
  Description=: 'the neighbors of the small letters'
  Task=: 3

  expected=. 0 0 0 0
  assert expected -: is_small_letter '`{AZ'
)

test_is_small_letter_test_10=: monad define
  Description=: 'every character is a small letter'
  Task=: 3

  expected=. 1 1 1
  assert expected -: is_small_letter 'abc'
)

test_after_hyphen_test_11=: monad define
  Description=: 'two hyphens'
  Task=: 4

  expected=. 0 0 0 1 0 0 0 0 0 1 0 0 0
  assert expected -: after_hyphen 'my-first-name'
)

test_after_hyphen_test_12=: monad define
  Description=: 'hyphens next to each other, and at both ends'
  Task=: 4

  expected=. 0 1 0 1 1
  assert expected -: after_hyphen '-a--b'
)

test_after_hyphen_test_13=: monad define
  Description=: 'a hyphen at the end'
  Task=: 4

  expected=. 0 0 0
  assert expected -: after_hyphen 'ab-'
)

test_after_hyphen_test_14=: monad define
  Description=: 'no characters after a hyphen in an empty string'
  Task=: 4

  expected=. ''
  assert expected -: after_hyphen ''
)

test_capitalize_test_15=: monad define
  Description=: 'two letters and a hyphen'
  Task=: 5

  expected=. 'Ab-C-'
  assert expected -: 1 0 0 1 1 capitalize 'ab-c-'
)

test_capitalize_test_16=: monad define
  Description=: 'letters that are capital already'
  Task=: 5

  expected=. 'ABcD'
  assert expected -: 1 1 0 1 capitalize 'ABcd'
)

test_capitalize_test_17=: monad define
  Description=: 'no letters to change'
  Task=: 5

  expected=. 'abc'
  assert expected -: 0 0 0 capitalize 'abc'
)

test_clean_test_18=: monad define
  Description=: 'a name with everything in it'
  Task=: 6

  expected=. 'myFirstName'
  assert expected -: clean ' my.first-name 2'
)

test_clean_test_19=: monad define
  Description=: 'a name that is clean already'
  Task=: 6

  expected=. 'myFirstName'
  assert expected -: clean 'myFirstName'
)

test_clean_test_20=: monad define
  Description=: 'a digit after a hyphen'
  Task=: 6

  expected=. 'aBC'
  assert expected -: clean 'a-1b.2c'
)

test_clean_test_21=: monad define
  Description=: 'a hyphen at the start'
  Task=: 6

  expected=. 'AbC'
  assert expected -: clean '-ab--c'
)

test_clean_test_22=: monad define
  Description=: 'an empty name'
  Task=: 6

  expected=. ''
  assert expected -: clean ''
)
