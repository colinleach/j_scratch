NB. y: three readings
is_high_tide=: monad define
  (1 { y) > (0 { y) >. 2 { y
)

NB. y: readings
changes=: monad define
  - 2 -/\ y
)

NB. y: readings
is_rising=: monad define
  2 </\ y
)

NB. x: length of the window,  y: readings
moving_average=: dyad define
  (x +/\ y) % x
)

NB. x: length of the stay,  y: readings
safe_depth=: dyad define
  x <./\ y
)

NB. x: readings in a day,  y: readings
daily_high=: dyad define
  (- x) >./\ y
)

NB. y: readings
count_high_tides=: monad define
  +/ 3 is_high_tide\ y
)
