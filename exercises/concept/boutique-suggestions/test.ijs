load 'boutique-suggestions.ijs'

test_outfit_prices_test_01=: monad define
  Description=: 'two tops and three bottoms'
  Task=: 1

  expected=. 2 3 $ 65 110 75 50 95 60
  assert expected -: 35 20 outfit_prices 30 75 40
)

test_outfit_prices_test_02=: monad define
  Description=: 'three tops and two bottoms'
  Task=: 1

  expected=. 3 2 $ 11 21 12 22 13 23
  assert expected -: 1 2 3 outfit_prices 10 20
)

test_outfit_prices_test_03=: monad define
  Description=: 'two tops and two bottoms'
  Task=: 1

  expected=. 2 2 $ 65 110 50 95
  assert expected -: 35 20 outfit_prices 30 75
)

test_clashes_test_04=: monad define
  Description=: 'two clashes'
  Task=: 2

  expected=. 2 3 $ 1 0 0 0 1 0
  assert expected -: 'bk' clashes 'bkr'
)

test_clashes_test_05=: monad define
  Description=: 'no clashes'
  Task=: 2

  expected=. 3 2 $ 0
  assert expected -: 'bkr' clashes 'gw'
)

test_clashes_test_06=: monad define
  Description=: 'several clothes of the same color'
  Task=: 2

  expected=. 2 4 $ 0 1 1 0 1 0 0 1
  assert expected -: 'bk' clashes 'kbbk'
)

test_count_clashes_test_07=: monad define
  Description=: 'count two clashes'
  Task=: 3

  expected=. 2
  assert expected -: 'bk' count_clashes 'bkr'
)

test_count_clashes_test_08=: monad define
  Description=: 'count no clashes'
  Task=: 3

  expected=. 0
  assert expected -: 'bkr' count_clashes 'gw'
)

test_count_clashes_test_09=: monad define
  Description=: 'count four clashes'
  Task=: 3

  expected=. 4
  assert expected -: 'bk' count_clashes 'kbbk'
)

test_allowed_prices_test_10=: monad define
  Description=: 'two outfits clash'
  Task=: 4

  expected=. 110 75 50 60
  assert expected -: (2 3 $ 1 0 0 0 1 0) allowed_prices 2 3 $ 65 110 75 50 95 60
)

test_allowed_prices_test_11=: monad define
  Description=: 'no outfit clashes'
  Task=: 4

  expected=. 11 21 12 22
  assert expected -: (2 2 $ 0) allowed_prices 2 2 $ 11 21 12 22
)

test_allowed_prices_test_12=: monad define
  Description=: 'every outfit clashes'
  Task=: 4

  expected=. ''
  assert expected -: (2 2 $ 1) allowed_prices 2 2 $ 11 21 12 22
)

test_sale_prices_test_13=: monad define
  Description=: 'two prices and three discounts'
  Task=: 5

  expected=. 2 3 $ 200 180 150 80 72 60
  assert expected -: 200 80 sale_prices 0 10 25
)

test_sale_prices_test_14=: monad define
  Description=: 'three prices and two discounts'
  Task=: 5

  expected=. 3 2 $ 5 0 10 0 20 0
  assert expected -: 10 20 40 sale_prices 50 100
)

test_affordable_outfits_test_15=: monad define
  Description=: 'two customers'
  Task=: 6

  expected=. 2 5
  assert expected -: 65 110 75 50 95 60 affordable_outfits 60 100
)

test_affordable_outfits_test_16=: monad define
  Description=: 'a budget that is exactly enough'
  Task=: 6

  expected=. 1 2 3
  assert expected -: 30 50 70 affordable_outfits 30 50 70
)

test_affordable_outfits_test_17=: monad define
  Description=: 'customers with too little or enough for everything'
  Task=: 6

  expected=. 0 3
  assert expected -: 30 50 70 affordable_outfits 29.5 500
)
