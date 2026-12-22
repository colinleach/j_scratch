NB. x: card,  y: stack
includes_card=: dyad define
  x e. y
)

NB. x: card,  y: stack
card_position=: dyad define
  y i. x
)

NB. x: card,  y: stack
all_positions=: dyad define
  I. y = x
)

NB. y: stack
even_cards=: monad define
  (0 = 2 | y) # y
)

NB. x: card,  y: stack
remove_card=: dyad define
  (y ~: x) # y
)

NB. y: stack
first_even_position=: monad define
  (0 = 2 | y) i. 1
)

NB. x: limit,  y: stack
total_above=: dyad define
  +/ (y > x) # y
)

NB. x: cards that the trick needs,  y: stack
cards_for_trick=: dyad define
  (x e. y) # x
)
