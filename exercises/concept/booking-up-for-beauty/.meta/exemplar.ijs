require 'dates'

NB. The name of a day, from 0 (Sunday) to 6.
day_name=: monad define
  > y { ;: 'Sunday Monday Tuesday Wednesday Thursday Friday Saturday'
)

NB. The name of a month, from 1 to 12.
month_name=: monad define
  > (y - 1) { ;: 'January February March April May June July August September October November December'
)

NB. y: string such as 07/25/2023 13:45
schedule=: monad define
  date=. 1 getdate 10 {. y
  hour=. 0 ". 2 {. 11 }. y
  minute=. 0 ". _2 {. y
  date , hour , minute
)

NB. y: appointment
has_passed=: monad define
  (todayno 3 {. y) < todayno 3 {. 6!:0 ''
)

NB. y: appointment
is_afternoon=: monad define
  hour=. 3 { y
  (12 <: hour) *. hour < 18
)

NB. y: appointment
is_open=: monad define
  0 ~: weekday 3 {. y
)

NB. x: number of days,  y: appointment
postpone=: dyad define
  (todate x + todayno 3 {. y) , 3 }. y
)

NB. y: appointment
describe=: monad define
  day=. day_name weekday 3 {. y
  date=. (month_name 1 { y) , ' ' , (": 2 { y) , ', ' , ": 0 { y
  time=. (_2 {. '0' , ": 3 { y) , ':' , _2 {. '0' , ": 4 { y
  'You have an appointment on ' , day , ', ' , date , ' at ' , time
)

NB. y: empty list
anniversary=: monad define
  (0 { 6!:0 '') , 9 15
)
