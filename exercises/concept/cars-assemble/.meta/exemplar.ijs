NB. y: speed
success_rate=: monad define
  if. y = 0 do.
    0
  elseif. y <: 4 do.
    1
  elseif. y <: 8 do.
    0.9
  elseif. y = 9 do.
    0.8
  else.
    0.77
  end.
)

NB. y: speed
production_rate=: monad define
  221 * y * success_rate y
)

NB. y: speed
cars_per_minute=: monad define
  <. (production_rate y) % 60
)

NB. y: speed
safe_speed=: monad define
  if. y < 0 do.
    0
  elseif. y > 10 do.
    10
  else.
    y
  end.
)

NB. y: list of speeds
current_production=: monad define
  if. 0 = # y do. 0 return. end.
  speed=. safe_speed {: y
  production_rate speed
)
