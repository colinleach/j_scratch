less=: 'less'"_
equal=: 'equal'"_
greater=: 'greater'"_

division_by_zero=: 'Division by zero is not allowed.'"_
unknown=: 'Unknown operation.'"_

NB. y: operation
operation_index=: monad define
  '+*/' i. y
)

NB. x: operation,  y: two numbers
compute=: dyad define
  (0 { y) (+`*`% @. (operation_index x)) 1 { y
)

NB. x: operation,  y: two numbers
show=: dyad define
  (": 0 { y) , ' ' , x , ' ' , (": 1 { y) , ' = ' , ": x compute y
)

NB. x, y: numbers
compare=: dyad define
  x less`equal`greater@.((x = y) + 2 * x > y) y
)

NB. x: operation,  y: two numbers
problem=: dyad define
  ((x = '/') *. 0 = 1 { y) + 2 * 3 = operation_index x
)

NB. x: operation,  y: two numbers
calculate=: show`division_by_zero`unknown @. problem
