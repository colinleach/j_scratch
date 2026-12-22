NB. y: whole number
factorial=: monad define
  if. y = 0 do. 1 return. end.
  y * factorial y - 1
)

NB. y: whole number
double_factorial=: monad define
  if. y < 2 do. 1 return. end.
  y * double_factorial y - 2
)

NB. y: number of the part
pie_part=: monad define
  (factorial y) % double_factorial 1 + 2 * y
)

NB. y: number of the last part
sum_of_parts=: monad define
  if. y = 0 do. pie_part 0 return. end.
  (pie_part y) + sum_of_parts y - 1
)

NB. y: number of the last part
pipers_pi=: monad define
  2 * sum_of_parts y
)

NB. y: list of numbers
largest_pie=: monad define
  if. 1 = # y do. {. y return. end.
  ({. y) >. largest_pie }. y
)
