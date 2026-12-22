NB. y: list of counts
total_count=: monad define
  +/ y
)

NB. x: number of days,  y: list of counts
count_for_first_days=: dyad define
  +/ x {. y
)

NB. y: list of counts
highest_count=: monad define
  >./ y
)

NB. y: list of counts
has_day_without_birds=: monad define
  +./ y = 0
)

NB. y: list of counts
busy_days=: monad define
  +/ y >: 5
)

NB. y: list of counts
always_busy=: monad define
  *./ y >: 5
)

NB. y: list of counts
running_total=: monad define
  +/\ y
)

NB. y: list of counts
record_so_far=: monad define
  >./\ y
)
