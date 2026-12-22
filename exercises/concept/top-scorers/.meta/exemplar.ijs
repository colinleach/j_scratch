NB. x, y: tallies
all_names=: dyad define
  (0 {:: x) , 0 {:: y
)

NB. x, y: tallies
all_goals=: dyad define
  (1 {:: x) , 1 {:: y
)

NB. y: scorers
count_goals=: monad define
  y #/. y
)

NB. y: scorers
make_tally=: monad define
  (~. y) ; count_goals y
)

NB. x: number of goals,  y: scorers
significant_players=: dyad define
  (x <: count_goals y) # ~. y
)

NB. x: players,  y: points
total_points=: dyad define
  x +//. y
)

NB. x: players,  y: lengths
longest_shots=: dyad define
  x >.//. y
)

NB. x, y: tallies
combine_games=: dyad define
  (~. x all_names y) ; (x all_names y) +//. x all_goals y
)

NB. y: tally
format_tally=: monad define
  _2 }. ; (0 {:: y) ,&.> (< ': ') ,&.> (":&.> 1 {:: y) ,&.> < ', '
)
