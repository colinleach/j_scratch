load 'exercism-matrix.ijs'

test_left_half_test_01=: monad define
  Description=: 'the shape of the left half'
  Task=: 1

  expected=. 11 9
  assert expected -: $ left_half
)

test_left_half_test_02=: monad define
  Description=: 'the first row of the left half'
  Task=: 1

  expected=. 0 0 1 1 0 0 0 0 0
  assert expected -: 0 { left_half
)

test_left_half_test_03=: monad define
  Description=: 'the row with index 3'
  Task=: 1

  expected=. 0 1 0 0 1 0 1 0 0
  assert expected -: 3 { left_half
)

test_left_half_test_04=: monad define
  Description=: 'the number of dots in each column'
  Task=: 1

  expected=. 1 8 2 2 1 1 2 1 1
  assert expected -: +/ left_half
)

test_mirror_test_05=: monad define
  Description=: 'mirror two rows'
  Task=: 2

  expected=. 2 3 $ 3 2 1 6 5 4
  assert expected -: mirror 2 3 $ 1 2 3 4 5 6
)

test_mirror_test_06=: monad define
  Description=: 'mirror four rows'
  Task=: 2

  expected=. 4 2 $ 1 0 3 2 5 4 7 6
  assert expected -: mirror i. 4 2
)

test_mirror_test_07=: monad define
  Description=: 'mirror a table with one column'
  Task=: 2

  expected=. 3 1 $ 1 2 3
  assert expected -: mirror 3 1 $ 1 2 3
)

test_add_mirror_image_test_08=: monad define
  Description=: 'add the mirror image of two rows'
  Task=: 3

  expected=. 2 6 $ 1 2 3 3 2 1 4 5 6 6 5 4
  assert expected -: add_mirror_image 2 3 $ 1 2 3 4 5 6
)

test_add_mirror_image_test_09=: monad define
  Description=: 'add the mirror image of three rows'
  Task=: 3

  expected=. 3 4 $ 0 1 1 0 1 1 1 1 1 0 0 1
  assert expected -: add_mirror_image 3 2 $ 0 1 1 1 1 0
)

test_frown_test_10=: monad define
  Description=: 'frown in a table with numbers'
  Task=: 4

  expected=. 0 1 2 3 4 5 8 7 6 9 10 { i. 11 3
  assert expected -: frown i. 11 3
)

test_frown_test_11=: monad define
  Description=: 'frown twice'
  Task=: 4

  expected=. i. 11 4
  assert expected -: frown frown i. 11 4
)

test_count_pixels_test_12=: monad define
  Description=: 'count the dots in two columns'
  Task=: 5

  expected=. 3 2 $ 2 0 2 2 0 2
  assert expected -: count_pixels 3 2 $ 1 0 1 1 0 1
)

test_count_pixels_test_13=: monad define
  Description=: 'count the dots in three columns'
  Task=: 5

  expected=. 2 3 $ 1 0 2 0 0 2
  assert expected -: count_pixels 2 3 $ 1 0 1 0 0 1
)

test_count_pixels_test_14=: monad define
  Description=: 'the totals belong to the columns, and not to the rows'
  Task=: 5

  expected=. 2 2 $ 2 1 2 0
  assert expected -: count_pixels 2 2 $ 1 1 1 0
)

test_count_pixels_test_15=: monad define
  Description=: 'count the dots in a full table'
  Task=: 5

  expected=. 4 4 $ 4
  assert expected -: count_pixels 4 4 $ 1
)

test_sticker_wall_test_16=: monad define
  Description=: 'the shape of a sticker wall'
  Task=: 6

  expected=. 23 6
  assert expected -: $ sticker_wall i. 11 3
)

test_sticker_wall_test_17=: monad define
  Description=: 'the row between the stickers'
  Task=: 6

  expected=. 1 1 1 1 1 1
  assert expected -: 11 { sticker_wall 11 3 $ 0
)

test_sticker_wall_test_18=: monad define
  Description=: 'the top of a sticker wall'
  Task=: 6

  expected=. 4 2 $ 5 5 6 8 7 7 8 6
  assert expected -: 5 6 7 8 { sticker_wall i. 11 1
)

test_sticker_wall_test_19=: monad define
  Description=: 'the bottom of a sticker wall'
  Task=: 6

  expected=. 4 2 $ 5 5 8 6 7 7 6 8
  assert expected -: 17 18 19 20 { sticker_wall i. 11 1
)

test_render_test_20=: monad define
  Description=: 'render a small table'
  Task=: 7

  expected=. 3 2 $ 'X.XX.X'
  assert expected -: render 3 2 $ 2 0 2 2 0 2
)

test_render_test_21=: monad define
  Description=: 'render dots with other values'
  Task=: 7

  expected=. 2 3 $ 'XXX.XX'
  assert expected -: render 2 3 $ 8 1 _1 0 0.5 10
)

test_render_test_22=: monad define
  Description=: 'render an empty image'
  Task=: 7

  expected=. 2 4 $ '.'
  assert expected -: render 2 4 $ 0
)
