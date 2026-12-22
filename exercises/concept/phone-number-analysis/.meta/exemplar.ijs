NB. y: phone number
split_number=: monad define
  <;._1 '-' , y
)

NB. y: phone number
digits_only=: monad define
  ; split_number y
)

NB. y: phone number
is_new_york=: monad define
  '212' -: 0 {:: split_number y
)

NB. y: phone number
is_fake=: monad define
  '555' -: 1 {:: split_number y
)

NB. y: phone number
analyze=: monad define
  (is_new_york y) ; (is_fake y) ; 2 {:: split_number y
)

NB. y: digits and hyphens
has_valid_lengths=: monad define
  3 3 4 -: #;._1 '-' , y
)

NB. y: lines with one phone number each
count_fakes=: monad define
  +/ is_fake;._2 y
)
