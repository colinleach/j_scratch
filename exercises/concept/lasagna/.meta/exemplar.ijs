expected_minutes_in_oven=: 40
minutes_per_layer=: 2

NB. y: minutes in the oven so far
remaining_minutes_in_oven=: monad define
  expected_minutes_in_oven - y
)

NB. y: number of layers
preparation_time_in_minutes=: monad define
  minutes_per_layer * y
)

NB. x: number of layers,  y: minutes in the oven so far
total_time_in_minutes=: dyad define
  y + preparation_time_in_minutes x
)
