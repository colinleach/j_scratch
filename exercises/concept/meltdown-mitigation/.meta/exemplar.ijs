NB. y: temperature, or list of temperatures
is_too_hot=: monad define
  y >: 800
)

NB. x: temperature,  y: neutrons per second
is_criticality_balanced=: dyad define
  (x < 800) *. (y > 500) *. 500000 > x * y
)

NB. x: target,  y: output
is_output_normal=: dyad define
  (y >: 0.9 * x) *. y <: 1.1 * x
)

NB. x: target,  y: output
status_code=: dyad define
  (y >: 0.9 * x) + y > 1.1 * x
)

NB. x: previous readings,  y: new readings
changed_readings=: dyad define
  x ~: y
)

NB. x: readings,  y: readings
readings_match=: dyad define
  x -: y
)
