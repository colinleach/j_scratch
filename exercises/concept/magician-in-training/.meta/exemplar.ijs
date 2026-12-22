NB. x: new card,  y: deck
change_top_card=: dyad define
  x (_1}) y
)

NB. x: position and new card,  y: deck
change_card=: dyad define
  'position card'=. x
  card (position}) y
)

NB. x: positions,  y: deck
hide_cards=: dyad define
  0 (x}) y
)

NB. x: two positions,  y: deck
swap_cards=: dyad define
  'first second'=. x
  swapped=. (second , first) { y
  swapped (x}) y
)

NB. x: old card and new card,  y: deck
exchange_all=: dyad define
  'old new'=. x
  positions=. I. y = old
  new (positions}) y
)

NB. x: position and new card,  y: deck
insert_card=: dyad define
  'position card'=. x
  (position {. y) , card , position }. y
)
