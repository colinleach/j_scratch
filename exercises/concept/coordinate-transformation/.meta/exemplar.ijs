NB. m, n: distances to the right and up
translate=: conjunction define
  y + m , n
)

NB. m, n: numbers to multiply by
scale=: conjunction define
  y * m , n
)

NB. m: number to multiply by
enlarge=: adverb define
  m * y
)

NB. u, v: transformations
then=: conjunction define
  v u y
)

NB. u: transformation
on_swapped=: adverb define
  |. u |. y
)

NB. y: point
zoom=: (_10 translate _20) then (3 enlarge) then (10 translate 20)
