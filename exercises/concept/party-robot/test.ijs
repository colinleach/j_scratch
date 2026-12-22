load 'party-robot.ijs'

test_welcome_test_01=: monad define
  Description=: 'welcome Christiane'
  Task=: 1

  expected=. 'Welcome to my party, Christiane!'
  assert expected -: welcome 'Christiane'
)

test_welcome_test_02=: monad define
  Description=: 'welcome a guest with a longer name'
  Task=: 1

  expected=. 'Welcome to my party, Xuân Jing!'
  assert expected -: welcome 'Xuân Jing'
)

test_happy_birthday_test_03=: monad define
  Description=: 'Frank is 58'
  Task=: 2

  expected=. 'Happy birthday Frank! You are now 58 years old!'
  assert expected -: 'Frank' happy_birthday 58
)

test_happy_birthday_test_04=: monad define
  Description=: 'Christiane is 100'
  Task=: 2

  expected=. 'Happy birthday Christiane! You are now 100 years old!'
  assert expected -: 'Christiane' happy_birthday 100
)

test_happy_birthday_test_05=: monad define
  Description=: 'a very young guest'
  Task=: 2

  expected=. 'Happy birthday Bo! You are now 7 years old!'
  assert expected -: 'Bo' happy_birthday 7
)

test_table_sign_test_06=: monad define
  Description=: 'a number with two digits'
  Task=: 3

  expected=. '027'
  assert expected -: table_sign 27
)

test_table_sign_test_07=: monad define
  Description=: 'a number with one digit'
  Task=: 3

  expected=. '003'
  assert expected -: table_sign 3
)

test_table_sign_test_08=: monad define
  Description=: 'a number with three digits'
  Task=: 3

  expected=. '512'
  assert expected -: table_sign 512
)

test_table_sign_test_09=: monad define
  Description=: 'a number that ends with zeros'
  Task=: 3

  expected=. '100'
  assert expected -: table_sign 100
)

test_distance_test_10=: monad define
  Description=: 'round up'
  Task=: 4

  expected=. '23.8 meters'
  assert expected -: distance 23.7834298
)

test_distance_test_11=: monad define
  Description=: 'round down'
  Task=: 4

  expected=. '100.0 meters'
  assert expected -: distance 100.0199
)

test_distance_test_12=: monad define
  Description=: 'a whole number'
  Task=: 4

  expected=. '5.0 meters'
  assert expected -: distance 5
)

test_distance_test_13=: monad define
  Description=: 'less than one meter'
  Task=: 4

  expected=. '0.4 meters'
  assert expected -: distance 0.35001
)

test_directions_test_14=: monad define
  Description=: 'directions for Christiane'
  Task=: 5

  expected=. 'Christiane, please go to table 027, exactly 23.8 meters from here.'
  assert expected -: 'Christiane' directions 27 23.7834298
)

test_directions_test_15=: monad define
  Description=: 'directions for Chihiro'
  Task=: 5

  expected=. 'Chihiro, please go to table 002, exactly 9.2 meters from here.'
  assert expected -: 'Chihiro' directions 2 9.2394381
)

test_count_guests_test_16=: monad define
  Description=: 'something is not a number'
  Task=: 6

  expected=. 9
  assert expected -: count_guests '2 1 many 4 2'
)

test_count_guests_test_17=: monad define
  Description=: 'large numbers'
  Task=: 6

  expected=. 1034
  assert expected -: count_guests '1000 34'
)

test_count_guests_test_18=: monad define
  Description=: 'only one number'
  Task=: 6

  expected=. 12
  assert expected -: count_guests '12'
)

test_count_guests_test_19=: monad define
  Description=: 'nothing is a number'
  Task=: 6

  expected=. 0
  assert expected -: count_guests 'none at all'
)
