load 'factory-sensors.ijs'

test_humidity_check_test_01=: monad define
  Description=: 'the humidity is low'
  Task=: 1

  expected=. 'humidity level check passed'
  assert expected -: humidity_check 60
)

test_humidity_check_test_02=: monad define
  Description=: 'the humidity is exactly 70'
  Task=: 1

  expected=. 'humidity level check passed'
  assert expected -: humidity_check 70
)

humidity_check_test_03_expect=: 'domain error'
test_humidity_check_test_03=: monad define
  Description=: 'the humidity is just too high'
  Task=: 1

  humidity_check 71
  assert 0
)

humidity_check_test_04_expect=: 'domain error'
test_humidity_check_test_04=: monad define
  Description=: 'the humidity is much too high'
  Task=: 1

  humidity_check 100
  assert 0
)

test_temperature_check_test_05=: monad define
  Description=: 'the temperature is low'
  Task=: 2

  expected=. 'temperature check passed'
  assert expected -: temperature_check 20
)

test_temperature_check_test_06=: monad define
  Description=: 'the temperature is exactly 500'
  Task=: 2

  expected=. 'temperature check passed'
  assert expected -: temperature_check 500
)

temperature_check_test_07_expect=: 'domain error'
test_temperature_check_test_07=: monad define
  Description=: 'the machine is too hot'
  Task=: 2

  temperature_check 800
  assert 0
)

temperature_check_test_08_expect=: 'domain error'
test_temperature_check_test_08=: monad define
  Description=: 'the machine is just too hot'
  Task=: 2

  temperature_check 500.5
  assert 0
)

temperature_check_test_09_expect=: 'value error'
test_temperature_check_test_09=: monad define
  Description=: 'the sensor is broken'
  Task=: 2

  temperature_check ''
  assert 0
)

test_humidity_report_test_10=: monad define
  Description=: 'report a low humidity'
  Task=: 3

  expected=. 'humidity level check passed'
  assert expected -: humidity_report 42
)

test_humidity_report_test_11=: monad define
  Description=: 'report a high humidity'
  Task=: 3

  expected=. 'humidity level check failed'
  assert expected -: humidity_report 82
)

test_temperature_report_test_12=: monad define
  Description=: 'report a low temperature'
  Task=: 4

  expected=. 'temperature check passed'
  assert expected -: temperature_report 450
)

test_temperature_report_test_13=: monad define
  Description=: 'report a machine that is too hot'
  Task=: 4

  expected=. 'overheating detected'
  assert expected -: temperature_report 521
)

test_temperature_report_test_14=: monad define
  Description=: 'report a broken sensor'
  Task=: 4

  expected=. 'sensor is broken'
  assert expected -: temperature_report ''
)

test_machine_monitor_test_15=: monad define
  Description=: 'everything is right'
  Task=: 5

  expected=. 'all checks passed'
  assert expected -: 42 machine_monitor 450
)

machine_monitor_test_16_expect=: 'limit error'
test_machine_monitor_test_16=: monad define
  Description=: 'only the machine is too hot'
  Task=: 5

  42 machine_monitor 550
  assert 0
)

machine_monitor_test_17_expect=: 'limit error'
test_machine_monitor_test_17=: monad define
  Description=: 'only the humidity is too high'
  Task=: 5

  82 machine_monitor 450
  assert 0
)

machine_monitor_test_18_expect=: 'limit error'
test_machine_monitor_test_18=: monad define
  Description=: 'both are too high'
  Task=: 5

  82 machine_monitor 521
  assert 0
)

machine_monitor_test_19_expect=: 'limit error'
test_machine_monitor_test_19=: monad define
  Description=: 'the temperature sensor is broken'
  Task=: 5

  42 machine_monitor ''
  assert 0
)
