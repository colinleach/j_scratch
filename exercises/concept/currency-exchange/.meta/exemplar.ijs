NB. x: exchange rate,  y: budget
exchange_money=: dyad define
  y % x
)

NB. x: budget,  y: part that is exchanged
get_change=: dyad define
  x - y
)

NB. x: denomination,  y: number of bills
get_value_of_bills=: dyad define
  x * y
)

NB. x: denomination,  y: amount
get_number_of_bills=: dyad define
  <. y % x
)

NB. x: denomination,  y: amount
get_leftover_of_bills=: dyad define
  x | y
)

NB. x: fee in percent,  y: exchange rate
add_fee=: dyad define
  y * 1 + x % 100
)

NB. x: denominations,  y: amounts
plan_trip=: dyad define
  x get_value_of_bills x get_number_of_bills y
)
