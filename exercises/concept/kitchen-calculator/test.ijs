load 'kitchen-calculator.ijs'

test_cups_to_ml_test_01=: monad define
  Description=: 'cups to milliliters'
  Task=: 1

  expected=. 600
  assert expected -: cups_to_ml 2.5
)

test_fluid_ounces_to_ml_test_02=: monad define
  Description=: 'fluid ounces to milliliters'
  Task=: 1

  expected=. 60
  assert expected -: fluid_ounces_to_ml 2
)

test_tablespoons_to_ml_test_03=: monad define
  Description=: 'tablespoons to milliliters'
  Task=: 1

  expected=. 45
  assert expected -: tablespoons_to_ml 3
)

test_teaspoons_to_ml_test_04=: monad define
  Description=: 'teaspoons to milliliters'
  Task=: 1

  expected=. 15
  assert expected -: teaspoons_to_ml 3
)

test_ml_to_cups_test_05=: monad define
  Description=: 'milliliters to cups'
  Task=: 2

  expected=. 5.5
  assert expected -: ml_to_cups 1320
)

test_ml_to_cups_test_06=: monad define
  Description=: 'milliliters to less than one cup'
  Task=: 2

  expected=. 0.25
  assert expected -: ml_to_cups 60
)

test_ml_to_tablespoons_test_07=: monad define
  Description=: 'milliliters to tablespoons'
  Task=: 2

  expected=. 3
  assert expected -: ml_to_tablespoons 45
)

test_teaspoons_to_tablespoons_test_08=: monad define
  Description=: 'nine teaspoons'
  Task=: 3

  expected=. 3
  assert expected -: teaspoons_to_tablespoons 9
)

test_teaspoons_to_tablespoons_test_09=: monad define
  Description=: 'one teaspoon'
  Task=: 3

  expected=. 1 % 3
  assert expected -: teaspoons_to_tablespoons 1
)

test_add_splash_test_10=: monad define
  Description=: 'a splash and one cup'
  Task=: 4

  expected=. 1.125
  assert expected -: add_splash 1
)

test_add_splash_test_11=: monad define
  Description=: 'a splash in an empty cup'
  Task=: 4

  expected=. 0.125
  assert expected -: add_splash 0
)

test_whole_tablespoons_test_12=: monad define
  Description=: 'a part of a spoon is left'
  Task=: 5

  expected=. 45
  assert expected -: whole_tablespoons 50
)

test_whole_tablespoons_test_13=: monad define
  Description=: 'nothing is left'
  Task=: 5

  expected=. 60
  assert expected -: whole_tablespoons 60
)

test_whole_tablespoons_test_14=: monad define
  Description=: 'less than one spoon'
  Task=: 5

  expected=. 0
  assert expected -: whole_tablespoons 14
)

test_to_minutes_test_15=: monad define
  Description=: 'one hour and 30 minutes'
  Task=: 6

  expected=. 90
  assert expected -: to_minutes 1 30
)

test_to_minutes_test_16=: monad define
  Description=: 'less than one hour'
  Task=: 6

  expected=. 45
  assert expected -: to_minutes 0 45
)

test_to_minutes_test_17=: monad define
  Description=: 'convert minutes back to a time'
  Task=: 6

  expected=. 2 15
  assert expected -: to_minutes^:_1 (135)
)

test_to_minutes_test_18=: monad define
  Description=: 'convert less than one hour back'
  Task=: 6

  expected=. 0 5
  assert expected -: to_minutes^:_1 (5)
)

test_bake_longer_test_19=: monad define
  Description=: '45 minutes longer'
  Task=: 7

  expected=. 2 15
  assert expected -: 45 bake_longer 1 30
)

test_bake_longer_test_20=: monad define
  Description=: 'still in the same hour'
  Task=: 7

  expected=. 3 25
  assert expected -: 20 bake_longer 3 5
)

test_bake_longer_test_21=: monad define
  Description=: 'two hours longer'
  Task=: 7

  expected=. 2 10
  assert expected -: 120 bake_longer 0 10
)
