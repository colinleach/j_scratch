load 'annalyns-infiltration.ijs'

test_can_do_fast_attack_test_01=: monad define
  Description=: 'no fast attack while the knight is awake'
  Task=: 1

  expected=. 0
  assert expected -: can_do_fast_attack 1
)

test_can_do_fast_attack_test_02=: monad define
  Description=: 'a fast attack while the knight is asleep'
  Task=: 1

  expected=. 1
  assert expected -: can_do_fast_attack 0
)

test_kidnappers_asleep_test_03=: monad define
  Description=: 'both asleep: knight asleep, archer asleep'
  Task=: 2

  expected=. 1
  assert expected -: 0 kidnappers_asleep 0
)

test_kidnappers_asleep_test_04=: monad define
  Description=: 'both asleep: knight asleep, archer awake'
  Task=: 2

  expected=. 0
  assert expected -: 0 kidnappers_asleep 1
)

test_kidnappers_asleep_test_05=: monad define
  Description=: 'both asleep: knight awake, archer asleep'
  Task=: 2

  expected=. 0
  assert expected -: 1 kidnappers_asleep 0
)

test_kidnappers_asleep_test_06=: monad define
  Description=: 'both asleep: knight awake, archer awake'
  Task=: 2

  expected=. 0
  assert expected -: 1 kidnappers_asleep 1
)

test_can_spy_test_07=: monad define
  Description=: 'spying: a kidnapper awake, prisoner asleep'
  Task=: 3

  expected=. 1
  assert expected -: 0 can_spy 0
)

test_can_spy_test_08=: monad define
  Description=: 'spying: a kidnapper awake, prisoner awake'
  Task=: 3

  expected=. 1
  assert expected -: 0 can_spy 1
)

test_can_spy_test_09=: monad define
  Description=: 'spying: both kidnappers asleep, prisoner asleep'
  Task=: 3

  expected=. 0
  assert expected -: 1 can_spy 0
)

test_can_spy_test_10=: monad define
  Description=: 'spying: both kidnappers asleep, prisoner awake'
  Task=: 3

  expected=. 1
  assert expected -: 1 can_spy 1
)

test_can_signal_prisoner_test_11=: monad define
  Description=: 'signaling: archer asleep, prisoner asleep'
  Task=: 4

  expected=. 0
  assert expected -: 0 can_signal_prisoner 0
)

test_can_signal_prisoner_test_12=: monad define
  Description=: 'signaling: archer asleep, prisoner awake'
  Task=: 4

  expected=. 1
  assert expected -: 0 can_signal_prisoner 1
)

test_can_signal_prisoner_test_13=: monad define
  Description=: 'signaling: archer awake, prisoner asleep'
  Task=: 4

  expected=. 0
  assert expected -: 1 can_signal_prisoner 0
)

test_can_signal_prisoner_test_14=: monad define
  Description=: 'signaling: archer awake, prisoner awake'
  Task=: 4

  expected=. 0
  assert expected -: 1 can_signal_prisoner 1
)

test_can_free_prisoner_test_15=: monad define
  Description=: 'freeing: knight asleep, dog absent'
  Task=: 5

  expected=. 1
  assert expected -: 0 can_free_prisoner 0
)

test_can_free_prisoner_test_16=: monad define
  Description=: 'freeing: knight asleep, dog present'
  Task=: 5

  expected=. 1
  assert expected -: 0 can_free_prisoner 1
)

test_can_free_prisoner_test_17=: monad define
  Description=: 'freeing: knight awake, dog absent'
  Task=: 5

  expected=. 0
  assert expected -: 1 can_free_prisoner 0
)

test_can_free_prisoner_test_18=: monad define
  Description=: 'freeing: knight awake, dog present'
  Task=: 5

  expected=. 1
  assert expected -: 1 can_free_prisoner 1
)

test_can_distract_kidnapper_test_19=: monad define
  Description=: 'distracting: knight asleep, archer asleep'
  Task=: 6

  expected=. 0
  assert expected -: 0 can_distract_kidnapper 0
)

test_can_distract_kidnapper_test_20=: monad define
  Description=: 'distracting: knight asleep, archer awake'
  Task=: 6

  expected=. 1
  assert expected -: 0 can_distract_kidnapper 1
)

test_can_distract_kidnapper_test_21=: monad define
  Description=: 'distracting: knight awake, archer asleep'
  Task=: 6

  expected=. 1
  assert expected -: 1 can_distract_kidnapper 0
)

test_can_distract_kidnapper_test_22=: monad define
  Description=: 'distracting: knight awake, archer awake'
  Task=: 6

  expected=. 0
  assert expected -: 1 can_distract_kidnapper 1
)
