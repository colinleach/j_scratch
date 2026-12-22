NB. y: knight awake
can_do_fast_attack=: monad define
  -. y
)

NB. x: knight awake,  y: archer awake
kidnappers_asleep=: dyad define
  -. x +. y
)

NB. x: both kidnappers asleep,  y: prisoner awake
can_spy=: dyad define
  y +. -. x
)

NB. x: archer awake,  y: prisoner awake
can_signal_prisoner=: dyad define
  y *. -. x
)

NB. x: knight awake,  y: dog present
can_free_prisoner=: dyad define
  y +. -. x
)

NB. x: knight awake,  y: archer awake
can_distract_kidnapper=: dyad define
  (x +. y) *. -. x *. y
)
