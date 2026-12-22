NB. y: string with hyphens between the words
join_words=: monad define
  ((after_hyphen y) capitalize y) -. '-'
)

NB. y: string
remove_extras=: monad define
  y -. ' 0123456789'
)

NB. y: string
dots_to_hyphens=: monad define
  ((a. i. y) - y = '.') { a.
)

NB. y: string
is_small_letter=: monad define
  y e. (97 + i. 26) { a.
)

NB. y: string
after_hyphen=: monad define
  (# y) {. 0 , y = '-'
)

NB. x: list of 0 and 1,  y: string
capitalize=: dyad define
  ((a. i. y) - 32 * x *. is_small_letter y) { a.
)

NB. y: string
clean=: monad define
  join_words dots_to_hyphens remove_extras y
)
