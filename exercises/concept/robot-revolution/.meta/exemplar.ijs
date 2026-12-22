mp=: +/ . *

NB. y: number of rows
no_turn=: monad define
  =/~ i. y
)

NB. x: rotation matrix,  y: markers
turn_robot=: dyad define
  x mp y
)

NB. x: first movement,  y: second movement
combine=: dyad define
  y mp x
)

NB. x: movement,  y: markers after it
undo=: dyad define
  y %. x
)

NB. x: motor matrix,  y: goal
motor_times=: dyad define
  y %. x
)

NB. y: motor matrix
can_go_anywhere=: monad define
  0 ~: -/ . * y
)

NB. y: matrix
keeps_shape=: monad define
  (no_turn 2) -: y mp |: y
)
