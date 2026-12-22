NB. The left half of the logo, row by row.
pixels=: '..XX......X........X...X....X..X.X..'
pixels=: pixels , '.X.......X.........X....X...X.....X.'
pixels=: pixels , '.X......X.X.........XX.....'

left_half=: 'X' = 11 9 $ pixels

NB. y: table
mirror=: monad define
  |: |. |: y
)

NB. y: table
add_mirror_image=: monad define
  y ,. mirror y
)

NB. y: table with 11 rows
frown=: monad define
  (6 {. y) , (|. 6 7 8 { y) , 9 }. y
)

NB. y: table of 0 and 1
count_pixels=: monad define
  y * ($ y) $ +/ y
)

NB. y: table with 11 rows
sticker_wall=: monad define
  (y ,. frown y) , 1 , (frown y) ,. y
)

NB. y: table
render=: monad define
  (y ~: 0) { '.X'
)
