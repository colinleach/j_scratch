planetary_classes=: 'DHJKLMNRTY'

NB. y: empty list
random_planet=: monad define
  (? # planetary_classes) { planetary_classes
)

NB. y: empty list
random_registry=: monad define
  'NCC-' , ": 1000 + ? 9000
)

NB. y: empty list
random_stardate=: monad define
  41000 + 1000 * ? 0
)

NB. y: empty list
rounded_stardate=: monad define
  41000 + (? 10001) % 10
)

NB. x: how many,  y: numbers of starships
pick_starships=: dyad define
  (x ? # y) { y
)

NB. x: sides of the dice,  y: number to add
throw_dice=: dyad define
  y + +/ 1 + ? x
)
