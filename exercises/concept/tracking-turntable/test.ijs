load 'tracking-turntable.ijs'

NB. Are x and y equal, apart from tiny errors?
is_close=: dyad define
  (($ x) -: $ y) *. *./ 1e_9 > , | x - y
)

test_to_position_test_01=: monad define
  Description=: 'to the right and up'
  Task=: 1

  expected=. 1j1
  assert expected is_close 1 to_position 1
)

test_to_position_test_02=: monad define
  Description=: 'to the right and down'
  Task=: 1

  expected=. 4.5j_7.3
  assert expected is_close 4.5 to_position _7.3
)

test_to_position_test_03=: monad define
  Description=: 'exactly at the left'
  Task=: 1

  expected=. _2
  assert expected is_close _2 to_position 0
)

test_coordinates_test_04=: monad define
  Description=: 'the coordinates of a position'
  Task=: 2

  expected=. 4.5 _7.3
  assert expected is_close coordinates 4.5j_7.3
)

test_coordinates_test_05=: monad define
  Description=: 'the coordinates of a real number'
  Task=: 2

  expected=. 3 0
  assert expected is_close coordinates 3
)

test_coordinates_test_06=: monad define
  Description=: 'the coordinates of the center'
  Task=: 2

  expected=. 0 0
  assert expected is_close coordinates 0
)

test_from_angle_test_07=: monad define
  Description=: 'half a turn'
  Task=: 3

  expected=. _1
  assert expected is_close 1 from_angle 1p1
)

test_from_angle_test_08=: monad define
  Description=: 'a quarter turn'
  Task=: 3

  expected=. 0j3
  assert expected is_close 3 from_angle 0.5p1
)

test_from_angle_test_09=: monad define
  Description=: 'a negative angle'
  Task=: 3

  expected=. (%: 2) j. - %: 2
  assert expected is_close 2 from_angle _0.25p1
)

test_from_angle_test_10=: monad define
  Description=: 'an angle of 0.5'
  Task=: 3

  expected=. 1.755165123781j0.958851077208
  assert expected is_close 2 from_angle 0.5
)

test_distance_test_11=: monad define
  Description=: 'the distance between two positions'
  Task=: 4

  expected=. 5
  assert expected is_close 1j1 distance 4j5
)

test_distance_test_12=: monad define
  Description=: 'the distance from the center'
  Task=: 4

  expected=. 13
  assert expected is_close 0 distance _5j12
)

test_distance_test_13=: monad define
  Description=: 'the same position'
  Task=: 4

  expected=. 0
  assert expected is_close 2j3 distance 2j3
)

test_rotate_test_14=: monad define
  Description=: 'half a turn from the top'
  Task=: 5

  expected=. 0j_1
  assert expected is_close 1p1 rotate 0j1
)

test_rotate_test_15=: monad define
  Description=: 'a quarter turn with the clock'
  Task=: 5

  expected=. 1j_1
  assert expected is_close _0.5p1 rotate 1j1
)

test_rotate_test_16=: monad define
  Description=: 'no turn'
  Task=: 5

  expected=. 2j3
  assert expected is_close 0 rotate 2j3
)

test_rotate_test_17=: monad define
  Description=: 'turn a little'
  Task=: 5

  expected=. 1.275739585177j1.836433639099
  assert expected is_close 0.5 rotate 2j1
)

test_move_out_test_18=: monad define
  Description=: 'move out from the top'
  Task=: 6

  expected=. 0j2
  assert expected is_close 1 move_out 0j1
)

test_move_out_test_19=: monad define
  Description=: 'move out from 3j4'
  Task=: 6

  expected=. 6j8
  assert expected is_close 5 move_out 3j4
)

test_move_out_test_20=: monad define
  Description=: 'move towards the center'
  Task=: 6

  expected=. 3j4
  assert expected is_close _5 move_out 6j8
)

test_move_out_test_21=: monad define
  Description=: 'move out in a negative direction'
  Task=: 6

  expected=. _6j_8
  assert expected is_close 5 move_out _3j_4
)

test_find_song_test_22=: monad define
  Description=: 'move out and turn with the clock'
  Task=: 7

  expected=. 4
  assert expected is_close 3 _0.5p1 find_song 0j1
)

test_find_song_test_23=: monad define
  Description=: 'only turn'
  Task=: 7

  expected=. _2
  assert expected is_close 0 0.75p1 find_song ((%: 2) j. %: 2)
)

test_find_song_test_24=: monad define
  Description=: 'only move out'
  Task=: 7

  expected=. 6j8
  assert expected is_close 5 0 find_song 3j4
)

test_find_song_test_25=: monad define
  Description=: 'move out and turn at the same time'
  Task=: 7

  expected=. 1.430091062509j9.897213726748
  assert expected is_close 5 0.5 find_song 3j4
)
