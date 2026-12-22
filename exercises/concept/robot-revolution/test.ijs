load 'robot-revolution.ijs'

NB. Are x and y equal, apart from tiny errors?
is_close=: dyad define
  (($ x) -: $ y) *. *./ 1e_9 > , | x - y
)

test_no_turn_test_01=: monad define
  Description=: 'two rows'
  Task=: 1

  expected=. 2 2 $ 1 0 0 1
  assert expected -: no_turn 2
)

test_no_turn_test_02=: monad define
  Description=: 'four rows'
  Task=: 1

  expected=. 4 4 $ 1 0 0 0 0
  assert expected -: no_turn 4
)

test_no_turn_test_03=: monad define
  Description=: 'one row'
  Task=: 1

  expected=. 1 1 $ 1
  assert expected -: no_turn 1
)

test_turn_robot_test_04=: monad define
  Description=: 'a quarter turn'
  Task=: 2

  expected=. 2 3 $ _1 0 1 _1 1 _1
  assert expected -: (2 2 $ 0 _1 1 0) turn_robot 2 3 $ _1 1 _1 1 0 _1
)

test_turn_robot_test_05=: monad define
  Description=: 'half a turn'
  Task=: 2

  expected=. 2 3 $ 1 _1 1 _1 0 1
  assert expected -: (2 2 $ _1 0 0 _1) turn_robot 2 3 $ _1 1 _1 1 0 _1
)

test_turn_robot_test_06=: monad define
  Description=: 'no turn'
  Task=: 2

  expected=. 2 3 $ _1 1 _1 1 0 _1
  assert expected -: (2 2 $ 1 0 0 1) turn_robot 2 3 $ _1 1 _1 1 0 _1
)

test_turn_robot_test_07=: monad define
  Description=: 'a smaller turn'
  Task=: 2

  expected=. 2 3 $ _1.4 0.6 0.2 _0.2 0.8 _1.4
  assert expected is_close (2 2 $ 0.6 _0.8 0.8 0.6) turn_robot 2 3 $ _1 1 _1 1 0 _1
)

test_turn_robot_test_08=: monad define
  Description=: 'a robot with four markers'
  Task=: 2

  expected=. 2 4 $ _5 _6 _7 _8 1 2 3 4
  assert expected -: (2 2 $ 0 _1 1 0) turn_robot 2 4 $ 1 2 3 4 5 6 7 8
)

test_combine_test_09=: monad define
  Description=: 'turn, then reflect'
  Task=: 3

  expected=. 2 2 $ 0 _1 _1 0
  assert expected -: (2 2 $ 0 _1 1 0) combine 2 2 $ 1 0 0 _1
)

test_combine_test_10=: monad define
  Description=: 'reflect, then turn'
  Task=: 3

  expected=. 2 2 $ 0 1 1 0
  assert expected -: (2 2 $ 1 0 0 _1) combine 2 2 $ 0 _1 1 0
)

test_combine_test_11=: monad define
  Description=: 'two quarter turns'
  Task=: 3

  expected=. 2 2 $ _1 0 0 _1
  assert expected -: (2 2 $ 0 _1 1 0) combine 2 2 $ 0 _1 1 0
)

test_undo_test_12=: monad define
  Description=: 'undo a quarter turn'
  Task=: 4

  expected=. 2 3 $ _1 1 _1 1 0 _1
  assert expected is_close (2 2 $ 0 _1 1 0) undo 2 3 $ _1 0 1 _1 1 _1
)

test_undo_test_13=: monad define
  Description=: 'undo a smaller turn'
  Task=: 4

  expected=. 2 3 $ _1 1 _1 1 0 _1
  assert expected is_close (2 2 $ 0.6 _0.8 0.8 0.6) undo 2 3 $ _1.4 0.6 0.2 _0.2 0.8 _1.4
)

test_undo_test_14=: monad define
  Description=: 'undo a movement that stretches the robot'
  Task=: 4

  expected=. 2 3 $ 1 2 3 4 5 6
  assert expected is_close (2 2 $ 2 1 1 1) undo 2 3 $ 6 9 12 5 7 9
)

test_motor_times_test_15=: monad define
  Description=: 'both motors have to run'
  Task=: 5

  expected=. 3 4
  assert expected is_close (2 2 $ 2 1 1 1) motor_times 10 7
)

test_motor_times_test_16=: monad define
  Description=: 'the motors are not the same'
  Task=: 5

  expected=. 5 2
  assert expected is_close (2 2 $ 1 2 3 0) motor_times 9 15
)

test_motor_times_test_17=: monad define
  Description=: 'only one motor has to run'
  Task=: 5

  expected=. 0 2.5
  assert expected is_close (2 2 $ 2 0 1 4) motor_times 0 10
)

test_can_go_anywhere_test_18=: monad define
  Description=: 'two different directions'
  Task=: 6

  expected=. 1
  assert expected -: can_go_anywhere 2 2 $ 2 1 1 1
)

test_can_go_anywhere_test_19=: monad define
  Description=: 'the same direction'
  Task=: 6

  expected=. 0
  assert expected -: can_go_anywhere 2 2 $ 1 2 2 4
)

test_can_go_anywhere_test_20=: monad define
  Description=: 'opposite directions'
  Task=: 6

  expected=. 0
  assert expected -: can_go_anywhere 2 2 $ 3 _3 1 _1
)

test_can_go_anywhere_test_21=: monad define
  Description=: 'a negative determinant'
  Task=: 6

  expected=. 1
  assert expected -: can_go_anywhere 2 2 $ 1 2 3 4
)

test_keeps_shape_test_22=: monad define
  Description=: 'a quarter turn keeps the shape'
  Task=: 7

  expected=. 1
  assert expected -: keeps_shape 2 2 $ 0 _1 1 0
)

test_keeps_shape_test_23=: monad define
  Description=: 'a mirror keeps the shape'
  Task=: 7

  expected=. 1
  assert expected -: keeps_shape 2 2 $ 1 0 0 _1
)

test_keeps_shape_test_24=: monad define
  Description=: 'the robot becomes larger'
  Task=: 7

  expected=. 0
  assert expected -: keeps_shape 2 2 $ 2 0 0 2
)

test_keeps_shape_test_25=: monad define
  Description=: 'the robot is pushed to one side'
  Task=: 7

  expected=. 0
  assert expected -: keeps_shape 2 2 $ 1 1 0 1
)
