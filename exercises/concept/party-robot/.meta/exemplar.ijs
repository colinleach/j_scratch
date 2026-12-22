NB. y: name
welcome=: monad define
  'Welcome to my party, ' , y , '!'
)

NB. x: name,  y: age
happy_birthday=: dyad define
  'Happy birthday ' , x , '! You are now ' , (": y) , ' years old!'
)

NB. y: number of the table
table_sign=: monad define
  _3 {. '00' , ": y
)

NB. y: distance in meters
distance=: monad define
  (0j1 ": y) , ' meters'
)

NB. x: name,  y: number of the table and distance
directions=: dyad define
  x , ', please go to table ' , (table_sign 0 { y) , ', exactly ' , (distance 1 { y) , ' from here.'
)

NB. y: string with numbers
count_guests=: monad define
  +/ 0 ". y
)
