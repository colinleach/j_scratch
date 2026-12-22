NB. x: to the right,  y: up
to_position=: dyad define
  x j. y
)

NB. y: position
coordinates=: monad define
  +. y
)

NB. x: distance,  y: angle
from_angle=: dyad define
  x * r. y
)

NB. x, y: positions
distance=: dyad define
  | x - y
)

NB. x: angle,  y: position
rotate=: dyad define
  y * r. x
)

NB. x: distance,  y: position
move_out=: dyad define
  y + x * y % | y
)

NB. x: distance and angle,  y: position
find_song=: dyad define
  (1 { x) rotate (0 { x) move_out y
)
