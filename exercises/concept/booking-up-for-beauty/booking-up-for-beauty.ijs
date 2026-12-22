require 'dates'

NB. Ready to use: the name of a day, from 0 (Sunday) to 6.
day_name=: monad define
  > y { ;: 'Sunday Monday Tuesday Wednesday Thursday Friday Saturday'
)

NB. Ready to use: the name of a month, from 1 to 12.
month_name=: monad define
  > (y - 1) { ;: 'January February March April May June July August September October November December'
)

NB. Task 1.  y: string such as 07/25/2023 13:45
schedule=: monad define
  'schedule is not implemented' 13!:8 (21)
)

NB. Task 2.  y: appointment
has_passed=: monad define
  'has_passed is not implemented' 13!:8 (21)
)

NB. Task 3.  y: appointment
is_afternoon=: monad define
  'is_afternoon is not implemented' 13!:8 (21)
)

NB. Task 4.  y: appointment
is_open=: monad define
  'is_open is not implemented' 13!:8 (21)
)

NB. Task 5.  x: number of days,  y: appointment
postpone=: dyad define
  'postpone is not implemented' 13!:8 (21)
)

NB. Task 6.  y: appointment
describe=: monad define
  'describe is not implemented' 13!:8 (21)
)

NB. Task 7.  y: empty list
anniversary=: monad define
  'anniversary is not implemented' 13!:8 (21)
)
