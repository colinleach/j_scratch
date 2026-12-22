NB. x: prices of the tops,  y: prices of the bottoms
outfit_prices=: dyad define
  x +/ y
)

NB. x: colors of the tops,  y: colors of the bottoms
clashes=: dyad define
  x =/ y
)

NB. x: colors of the tops,  y: colors of the bottoms
count_clashes=: dyad define
  +/ , x clashes y
)

NB. x: table of clashes,  y: table of prices
allowed_prices=: dyad define
  (-. , x) # , y
)

NB. x: prices,  y: discounts in percent
sale_prices=: dyad define
  x */ 1 - y % 100
)

NB. x: prices of outfits,  y: budgets
affordable_outfits=: dyad define
  +/ x <:/ y
)
