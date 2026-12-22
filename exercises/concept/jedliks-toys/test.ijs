load 'jedliks-toys.ijs'

NB. The solution ends in the locale base, so look for its verbs there too.
coinsert 'base'

test_create_test_01=: monad define
  Description=: 'a new car has a speed'
  Task=: 1

  car=. 5 2 conew 'car'
  expected=. 5
  assert expected -: speed__car
)

test_create_test_02=: monad define
  Description=: 'a new car has a battery drain'
  Task=: 1

  car=. 5 2 conew 'car'
  expected=. 2
  assert expected -: battery_drain__car
)

test_create_test_03=: monad define
  Description=: 'a new car has a full battery'
  Task=: 1

  car=. 5 2 conew 'car'
  expected=. 100
  assert expected -: battery__car
)

test_create_test_04=: monad define
  Description=: 'a new car has not driven yet'
  Task=: 1

  car=. 5 2 conew 'car'
  expected=. 0
  assert expected -: distance__car
)

test_create_test_05=: monad define
  Description=: 'two cars have their own values'
  Task=: 1

  car=. 5 2 conew 'car'
  other=. 9 4 conew 'car'
  expected=. 5 9
  assert expected -: speed__car , speed__other
)

test_drive_test_06=: monad define
  Description=: 'drive once'
  Task=: 2

  car=. 5 2 conew 'car'
  drive__car ''
  expected=. 5 98
  assert expected -: distance__car , battery__car
)

test_drive_test_07=: monad define
  Description=: 'drive three times'
  Task=: 2

  car=. 9 4 conew 'car'
  drive__car ''
  drive__car ''
  drive__car ''
  expected=. 27 88
  assert expected -: distance__car , battery__car
)

test_drive_test_08=: monad define
  Description=: 'the battery is exactly enough'
  Task=: 2

  car=. 10 50 conew 'car'
  drive__car ''
  drive__car ''
  expected=. 20 0
  assert expected -: distance__car , battery__car
)

test_drive_test_09=: monad define
  Description=: 'the battery is too low for another drive'
  Task=: 2

  car=. 10 60 conew 'car'
  drive__car ''
  drive__car ''
  expected=. 10 40
  assert expected -: distance__car , battery__car
)

test_drive_test_10=: monad define
  Description=: 'driving one car does not move another'
  Task=: 2

  car=. 5 2 conew 'car'
  other=. 5 2 conew 'car'
  drive__car ''
  expected=. 5 0
  assert expected -: distance__car , distance__other
)

test_display_distance_test_11=: monad define
  Description=: 'the distance of a new car'
  Task=: 3

  car=. 5 2 conew 'car'
  expected=. 'Driven 0 meters'
  assert expected -: display_distance__car ''
)

test_display_distance_test_12=: monad define
  Description=: 'the distance after two drives'
  Task=: 3

  car=. 8 3 conew 'car'
  drive__car ''
  drive__car ''
  expected=. 'Driven 16 meters'
  assert expected -: display_distance__car ''
)

test_display_battery_test_13=: monad define
  Description=: 'the battery of a new car'
  Task=: 4

  car=. 5 2 conew 'car'
  expected=. 'Battery at 100%'
  assert expected -: display_battery__car ''
)

test_display_battery_test_14=: monad define
  Description=: 'the battery after two drives'
  Task=: 4

  car=. 8 3 conew 'car'
  drive__car ''
  drive__car ''
  expected=. 'Battery at 94%'
  assert expected -: display_battery__car ''
)

test_can_finish_test_15=: monad define
  Description=: 'the track is short enough'
  Task=: 5

  car=. 5 2 conew 'car'
  expected=. 1
  assert expected -: can_finish__car 100
)

test_can_finish_test_16=: monad define
  Description=: 'the track is exactly as long as possible'
  Task=: 5

  car=. 5 2 conew 'car'
  expected=. 1
  assert expected -: can_finish__car 250
)

test_can_finish_test_17=: monad define
  Description=: 'the track is just too long'
  Task=: 5

  car=. 5 2 conew 'car'
  expected=. 0
  assert expected -: can_finish__car 251
)

test_can_finish_test_18=: monad define
  Description=: 'the last part of the battery is not enough'
  Task=: 5

  car=. 10 30 conew 'car'
  expected=. 0
  assert expected -: can_finish__car 31
)

test_can_finish_test_19=: monad define
  Description=: 'the battery is not full any more'
  Task=: 5

  car=. 5 2 conew 'car'
  drive__car ''
  expected=. 0
  assert expected -: can_finish__car 250
)

test_can_finish_test_20=: monad define
  Description=: 'the car does not move'
  Task=: 5

  car=. 5 2 conew 'car'
  can_finish__car 100
  expected=. 0 100
  assert expected -: distance__car , battery__car
)

test_test_drive_test_21=: monad define
  Description=: 'a test drive'
  Task=: 6

  expected=. 'Driven 5 meters'
  assert expected -: test_drive 5 2
)

test_test_drive_test_22=: monad define
  Description=: 'a car that needs too much'
  Task=: 6

  expected=. 'Driven 0 meters'
  assert expected -: test_drive 50 101
)

test_test_drive_test_23=: monad define
  Description=: 'no object is left over'
  Task=: 6

  NB. conl 1 lists all the objects
  before=. # conl 1
  test_drive 5 2
  expected=. 1
  assert expected -: before = # conl 1
)
