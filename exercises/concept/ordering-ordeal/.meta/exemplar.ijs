NB. y: quantities
sort_quantities=: monad define
  \:~ y
)

NB. x: number of orders,  y: quantities
largest_orders=: dyad define
  x {. sort_quantities y
)

NB. y: quantities
production_order=: monad define
  \: y
)

NB. x: customers,  y: quantities
sort_customers=: dyad define
  x \: y
)

NB. y: quantities
place_in_queue=: monad define
  1 + /: production_order y
)

NB. x: customers in production order,  y: production order
restore_order=: dyad define
  x /: y
)
