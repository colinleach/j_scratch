NB. y: cups
cups_to_ml=: 240&*

NB. y: fluid ounces
fluid_ounces_to_ml=: 30&*

NB. y: tablespoons
tablespoons_to_ml=: 15&*

NB. y: teaspoons
teaspoons_to_ml=: 5&*

NB. y: milliliters
ml_to_cups=: cups_to_ml^:_1

NB. y: milliliters
ml_to_tablespoons=: tablespoons_to_ml^:_1

NB. y: teaspoons
teaspoons_to_tablespoons=: ml_to_tablespoons @: teaspoons_to_ml

NB. y: cups
add_splash=: (30&+)&.cups_to_ml

NB. y: milliliters
whole_tablespoons=: <.&.ml_to_tablespoons

NB. y: hours and minutes
to_minutes=: {{ (60 * 0 { y) + 1 { y }} :. {{ (<. y % 60) , 60 | y }}

NB. x: minutes,  y: hours and minutes
bake_longer=: dyad define
  (x&+)&.to_minutes y
)
