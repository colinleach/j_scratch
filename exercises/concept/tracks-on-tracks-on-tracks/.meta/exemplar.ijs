existing_list=: 'F#' ; 'Clojure' ; 'Haskell'

NB. y: string with names
read_languages=: monad define
  ;: y
)

NB. x: language,  y: list of languages
add_language=: dyad define
  (< x) , y
)

NB. y: list of languages
next_language=: monad define
  0 {:: y
)

NB. x: language,  y: list of languages
has_language=: dyad define
  (< x) e. y
)

NB. y: list of languages
is_exciting=: monad define
  NB. The index of F#, or the tally if it is not there.
  ((y i. < 'F#') = 0) +. ((y i. < 'F#') = 1) *. (# y) e. 2 3
)

NB. y: list of languages
count_stickers=: monad define
  # ; y
)
