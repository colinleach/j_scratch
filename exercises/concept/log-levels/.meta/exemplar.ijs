NB. y: log line
message=: monad define
  dltb (1 + y i. ':') }. y
)

NB. y: log line
log_level=: monad define
  tolower }. (y i. ']') {. y
)

NB. y: log line
reformat=: monad define
  (message y) , ' (' , (log_level y) , ')'
)

NB. x: level,  y: log line
has_level=: dyad define
  x -: log_level y
)

NB. x: character,  y: log line
count_character=: dyad define
  +/ x = message y
)
