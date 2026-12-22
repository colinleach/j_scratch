bit_and=: 17 b.
bit_or=: 23 b.
bit_xor=: 22 b.
bit_not=: 26 b.
shift=: 33 b.

NB. y: list of bits
from_bits=: monad define
  #. y
)

NB. x: number of places,  y: values
shift_back=: dyad define
  (- x) shift y
)

NB. x: mask,  y: values
set_bits=: dyad define
  x bit_or y
)

NB. x: mask,  y: values
flip_bits=: dyad define
  x bit_xor y
)

NB. x: mask,  y: values
clear_bits=: dyad define
  y bit_and bit_not x
)

NB. y: number from 0 to 255
to_byte=: monad define
  2 2 2 2 2 2 2 2 #: y
)

NB. x: key,  y: list of numbers
decrypt=: dyad define
  shifted=. (0 { x) shift_back y
  set=. (1 { x) set_bits shifted
  flipped=. (2 { x) flip_bits set
  (3 { x) clear_bits flipped
)
