NB. x: position,  y: stack
get_item=: dyad define
  x { y
)

NB. y: stack
get_top_item=: monad define
  {: y
)

NB. y: stack
stack_size=: monad define
  # y
)

NB. x: new card,  y: stack
insert_item_at_top=: dyad define
  y , x
)

NB. x: new card,  y: stack
insert_item_at_bottom=: dyad define
  x , y
)

NB. y: stack
remove_item_from_top=: monad define
  }: y
)

NB. y: stack
remove_item_from_bottom=: monad define
  }. y
)

NB. x: position,  y: stack
remove_item=: dyad define
  (x {. y) , (x + 1) }. y
)
