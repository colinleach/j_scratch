NB. x: successes,  y: trials
rationalize=: dyad define
  (x: x) % y
)

NB. x: successes,  y: trials
probabilities=: dyad define
  x % y
)

NB. x: successes,  y: trials
exact_mean=: dyad define
  (+/ x rationalize y) % # y
)

NB. x: successes,  y: trials
exact_chance=: dyad define
  */ x rationalize y
)

NB. x: number of sides,  y: number of dice
count_results=: dyad define
  (x: x) ^ y
)

NB. y: exact numbers
to_ordinary=: monad define
  _1 x: y
)
