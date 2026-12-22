NB. y: word.  A final i becomes a y.
i_to_y=: monad define
  (}: y) , ('i' = {: y) { ({: y) , 'y'
)

NB. y: words
add_prefix_un=: monad define
  (< 'un') ,&.> y
)

NB. y: words
count_letters=: monad define
  #&> y
)

NB. y: prefix and words
make_word_group=: monad define
  ; ({. y) , (< ' :: ') ,&.> ({. y) ,&.> }. y
)

NB. y: words that end in ness
remove_suffix_ness=: monad define
  i_to_y&.> _4 }.&.> y
)

NB. x: index of the adjective,  y: sentence
make_verb=: dyad define
  (x {:: ;: }: y) , 'en'
)

NB. x: indexes,  y: sentences
make_verbs=: dyad define
  x make_verb&.> y
)
