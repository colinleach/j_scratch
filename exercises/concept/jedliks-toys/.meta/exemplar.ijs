coclass 'car'

NB. y: speed and battery drain
create=: monad define
  speed=: 0 { y
  battery_drain=: 1 { y
  battery=: 100
  distance=: 0
)

NB. y: empty list
drive=: monad define
  if. battery >: battery_drain do.
    distance=: distance + speed
    battery=: battery - battery_drain
  end.
)

NB. y: empty list
display_distance=: monad define
  'Driven ' , (": distance) , ' meters'
)

NB. y: empty list
display_battery=: monad define
  'Battery at ' , (": battery) , '%'
)

NB. y: length of the track
can_finish=: monad define
  y <: speed * <. battery % battery_drain
)

destroy=: codestroy

cocurrent 'base'

NB. y: speed and battery drain
test_drive=: monad define
  car=. y conew 'car'
  drive__car ''
  result=. display_distance__car ''
  destroy__car ''
  result
)
