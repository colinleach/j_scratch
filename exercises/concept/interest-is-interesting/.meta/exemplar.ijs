NB. y: balance
interest_rate=: monad define
  if. y < 0 do.
    3.213
  elseif. y < 1000 do.
    0.5
  elseif. y < 5000 do.
    1.621
  else.
    2.475
  end.
)

NB. y: balance
interest=: monad define
  y * (interest_rate y) % 100
)

NB. y: balance
next_balance=: monad define
  y + interest y
)

NB. x: balance to reach,  y: balance now
years_needed=: dyad define
  years=. 0
  while. y < x do.
    y=. next_balance y
    years=. years + 1
  end.
  years
)

NB. x: number of years,  y: balance now
yearly_balances=: dyad define
  balances=. ''
  for_year. i. x do.
    y=. next_balance y
    balances=. balances , y
  end.
  balances
)

NB. x: balance to reach,  y: deposits
deposits_needed=: dyad define
  balance=. 0
  for_deposit. y do.
    balance=. balance + deposit
    if. balance >: x do. deposit_index + 1 return. end.
  end.
  _1
)
