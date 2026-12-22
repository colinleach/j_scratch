NB. y: the sequence so far
add_next=: monad define
  y , +/ _2 {. y
)

NB. y: two neighbors
next_pair=: monad define
  (1 { y) , +/ y
)

NB. y: index
lucas_number=: monad define
  0 { next_pair^:y 2 1
)

NB. y: how many
generate=: monad define
  y {. add_next^:y 2 1
)

NB. y: ratio
next_ratio=: monad define
  1 + 1 % y
)

NB. x: how many,  y: first ratio
ratios=: dyad define
  next_ratio^:(i. x) y
)

NB. y: first ratio
final_ratio=: monad define
  next_ratio^:_ y
)

NB. x: limit,  y: two neighbors
limited_step=: dyad define
  next_pair^:(x >: +/ y) y
)

NB. y: limit
largest_lucas=: monad define
  1 { y limited_step^:_ (2 1)
)
