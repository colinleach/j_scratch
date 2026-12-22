load 'coordinate-transformation.ijs'

test_translate_test_01=: monad define
  Description=: 'move to the right'
  Task=: 1

  expected=. 6 8
  assert expected -: (2 translate 0) 4 8
)

test_translate_test_02=: monad define
  Description=: 'move to the left and up'
  Task=: 1

  expected=. _1 13
  assert expected -: (_5 translate 5) 4 8
)

test_translate_test_03=: monad define
  Description=: 'give the new verb a name'
  Task=: 1

  move=. 1 translate _2
  expected=. 5 0
  assert expected -: move 4 2
)

test_scale_test_04=: monad define
  Description=: 'stretch both numbers in different ways'
  Task=: 2

  expected=. 12 _9
  assert expected -: (2 scale 3) 6 _3
)

test_scale_test_05=: monad define
  Description=: 'stretch only up'
  Task=: 2

  expected=. 6 _12
  assert expected -: (1 scale 4) 6 _3
)

test_scale_test_06=: monad define
  Description=: 'make a point smaller'
  Task=: 2

  expected=. 3 1
  assert expected -: (0.5 scale 0.25) 6 4
)

test_enlarge_test_07=: monad define
  Description=: 'three times larger'
  Task=: 3

  expected=. 12 9
  assert expected -: 3 enlarge 4 3
)

test_enlarge_test_08=: monad define
  Description=: 'half as large'
  Task=: 3

  expected=. 2 1.5
  assert expected -: 0.5 enlarge 4 3
)

test_then_test_09=: monad define
  Description=: 'double and then add one'
  Task=: 4

  expected=. 9 17
  assert expected -: ((2&*) then (1&+)) 4 8
)

test_then_test_10=: monad define
  Description=: 'add one and then double'
  Task=: 4

  expected=. 10 18
  assert expected -: ((1&+) then (2&*)) 4 8
)

test_then_test_11=: monad define
  Description=: 'three steps'
  Task=: 4

  expected=. 23 39
  assert expected -: ((1&+) then (2&*) then (3&+)) 9 17
)

test_on_swapped_test_12=: monad define
  Description=: 'the numbers for a transformation are swapped'
  Task=: 5

  expected=. 4 18
  assert expected -: ((10 0)&+ on_swapped) 4 8
)

test_on_swapped_test_13=: monad define
  Description=: 'the result is swapped as well'
  Task=: 5

  expected=. 0 16
  assert expected -: ((2 0)&* on_swapped) 4 8
)

test_zoom_test_14=: monad define
  Description=: 'a point near the center'
  Task=: 6

  expected=. 13 26
  assert expected -: zoom 11 22
)

test_zoom_test_15=: monad define
  Description=: 'the center does not move'
  Task=: 6

  expected=. 10 20
  assert expected -: zoom 10 20
)

test_zoom_test_16=: monad define
  Description=: 'a point far from the center'
  Task=: 6

  expected=. _20 _40
  assert expected -: zoom 0 0
)
