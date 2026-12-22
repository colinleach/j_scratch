load 'cars-assemble.ijs'

test_success_rate_test_01=: monad define
  Description=: 'success rate at speed 0'
  Task=: 1

  expected=. 0
  assert expected -: success_rate 0
)

test_success_rate_test_02=: monad define
  Description=: 'success rate at speed 1'
  Task=: 1

  expected=. 1
  assert expected -: success_rate 1
)

test_success_rate_test_03=: monad define
  Description=: 'success rate at speed 4'
  Task=: 1

  expected=. 1
  assert expected -: success_rate 4
)

test_success_rate_test_04=: monad define
  Description=: 'success rate at speed 5'
  Task=: 1

  expected=. 0.9
  assert expected -: success_rate 5
)

test_success_rate_test_05=: monad define
  Description=: 'success rate at speed 8'
  Task=: 1

  expected=. 0.9
  assert expected -: success_rate 8
)

test_success_rate_test_06=: monad define
  Description=: 'success rate at speed 9'
  Task=: 1

  expected=. 0.8
  assert expected -: success_rate 9
)

test_success_rate_test_07=: monad define
  Description=: 'success rate at speed 10'
  Task=: 1

  expected=. 0.77
  assert expected -: success_rate 10
)

test_production_rate_test_08=: monad define
  Description=: 'production at speed 0'
  Task=: 2

  expected=. 0
  assert expected -: production_rate 0
)

test_production_rate_test_09=: monad define
  Description=: 'production at speed 1'
  Task=: 2

  expected=. 221
  assert expected -: production_rate 1
)

test_production_rate_test_10=: monad define
  Description=: 'production at speed 6'
  Task=: 2

  expected=. 1193.4
  assert expected -: production_rate 6
)

test_production_rate_test_11=: monad define
  Description=: 'production at speed 9'
  Task=: 2

  expected=. 1591.2
  assert expected -: production_rate 9
)

test_production_rate_test_12=: monad define
  Description=: 'production at speed 10'
  Task=: 2

  expected=. 1701.7
  assert expected -: production_rate 10
)

test_cars_per_minute_test_13=: monad define
  Description=: 'cars per minute at speed 0'
  Task=: 3

  expected=. 0
  assert expected -: cars_per_minute 0
)

test_cars_per_minute_test_14=: monad define
  Description=: 'cars per minute at speed 1'
  Task=: 3

  expected=. 3
  assert expected -: cars_per_minute 1
)

test_cars_per_minute_test_15=: monad define
  Description=: 'cars per minute at speed 6'
  Task=: 3

  expected=. 19
  assert expected -: cars_per_minute 6
)

test_cars_per_minute_test_16=: monad define
  Description=: 'cars per minute at speed 10'
  Task=: 3

  expected=. 28
  assert expected -: cars_per_minute 10
)

test_safe_speed_test_17=: monad define
  Description=: 'a speed that is too high'
  Task=: 4

  expected=. 10
  assert expected -: safe_speed 15
)

test_safe_speed_test_18=: monad define
  Description=: 'a speed that is just too high'
  Task=: 4

  expected=. 10
  assert expected -: safe_speed 11
)

test_safe_speed_test_19=: monad define
  Description=: 'a negative speed'
  Task=: 4

  expected=. 0
  assert expected -: safe_speed _3
)

test_safe_speed_test_20=: monad define
  Description=: 'a speed within the limits'
  Task=: 4

  expected=. 7
  assert expected -: safe_speed 7
)

test_safe_speed_test_21=: monad define
  Description=: 'the maximum speed'
  Task=: 4

  expected=. 10
  assert expected -: safe_speed 10
)

test_current_production_test_22=: monad define
  Description=: 'several readings'
  Task=: 5

  expected=. 1193.4
  assert expected -: current_production 3 5 6
)

test_current_production_test_23=: monad define
  Description=: 'no readings'
  Task=: 5

  expected=. 0
  assert expected -: current_production ''
)

test_current_production_test_24=: monad define
  Description=: 'one reading'
  Task=: 5

  expected=. 221
  assert expected -: current_production , 1
)

test_current_production_test_25=: monad define
  Description=: 'the last reading is too high'
  Task=: 5

  expected=. 1701.7
  assert expected -: current_production 4 12
)

test_current_production_test_26=: monad define
  Description=: 'the last reading is negative'
  Task=: 5

  expected=. 0
  assert expected -: current_production 4 _1
)

test_current_production_test_27=: monad define
  Description=: 'only an earlier reading is too high'
  Task=: 5

  expected=. 884
  assert expected -: current_production 99 4
)
