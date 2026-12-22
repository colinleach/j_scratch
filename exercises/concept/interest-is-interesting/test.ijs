load 'interest-is-interesting.ijs'

test_interest_rate_test_01=: monad define
  Description=: 'rate for a balance of 0'
  Task=: 1

  expected=. 0.5
  assert expected -: interest_rate 0
)

test_interest_rate_test_02=: monad define
  Description=: 'rate for a balance of 200.75'
  Task=: 1

  expected=. 0.5
  assert expected -: interest_rate 200.75
)

test_interest_rate_test_03=: monad define
  Description=: 'rate for a balance of 999.99'
  Task=: 1

  expected=. 0.5
  assert expected -: interest_rate 999.99
)

test_interest_rate_test_04=: monad define
  Description=: 'rate for a balance of 1000'
  Task=: 1

  expected=. 1.621
  assert expected -: interest_rate 1000
)

test_interest_rate_test_05=: monad define
  Description=: 'rate for a balance of 4999.99'
  Task=: 1

  expected=. 1.621
  assert expected -: interest_rate 4999.99
)

test_interest_rate_test_06=: monad define
  Description=: 'rate for a balance of 5000'
  Task=: 1

  expected=. 2.475
  assert expected -: interest_rate 5000
)

test_interest_rate_test_07=: monad define
  Description=: 'rate for a balance of -0.01'
  Task=: 1

  expected=. 3.213
  assert expected -: interest_rate _0.01
)

test_interest_rate_test_08=: monad define
  Description=: 'rate for a balance of -1000'
  Task=: 1

  expected=. 3.213
  assert expected -: interest_rate _1000
)

test_interest_test_09=: monad define
  Description=: 'interest for a small balance'
  Task=: 2

  expected=. 1.00375
  assert expected -: interest 200.75
)

test_interest_test_10=: monad define
  Description=: 'interest for a large balance'
  Task=: 2

  expected=. 247.5
  assert expected -: interest 10000
)

test_interest_test_11=: monad define
  Description=: 'interest for a negative balance'
  Task=: 2

  expected=. _3.213
  assert expected -: interest _100
)

test_interest_test_12=: monad define
  Description=: 'interest for an empty account'
  Task=: 2

  expected=. 0
  assert expected -: interest 0
)

test_next_balance_test_13=: monad define
  Description=: 'the next balance of a small account'
  Task=: 3

  expected=. 201.75375
  assert expected -: next_balance 200.75
)

test_next_balance_test_14=: monad define
  Description=: 'the next balance of a large account'
  Task=: 3

  expected=. 10247.5
  assert expected -: next_balance 10000
)

test_next_balance_test_15=: monad define
  Description=: 'a negative balance gets more negative'
  Task=: 3

  expected=. _103.213
  assert expected -: next_balance _100
)

test_years_needed_test_16=: monad define
  Description=: 'years for a small balance'
  Task=: 4

  expected=. 14
  assert expected -: 214.88 years_needed 200.75
)

test_years_needed_test_17=: monad define
  Description=: 'years for a balance with several rates'
  Task=: 4

  expected=. 123
  assert expected -: 5100 years_needed 900
)

test_years_needed_test_18=: monad define
  Description=: 'one year is just enough'
  Task=: 4

  expected=. 1
  assert expected -: 101 years_needed 100.5
)

test_years_needed_test_19=: monad define
  Description=: 'there is enough money already'
  Task=: 4

  expected=. 0
  assert expected -: 100 years_needed 100
)

test_yearly_balances_test_20=: monad define
  Description=: 'three years'
  Task=: 5

  expected=. 1016.21 1032.6827641 1049.422551706061
  assert expected -: 3 yearly_balances 1000
)

test_yearly_balances_test_21=: monad define
  Description=: 'two years of a negative balance'
  Task=: 5

  expected=. _103.213 _106.52923369
  assert expected -: 2 yearly_balances _100
)

test_yearly_balances_test_22=: monad define
  Description=: 'the next year is the only one'
  Task=: 5

  expected=. , 10247.5
  assert expected -: 1 yearly_balances 10000
)

test_yearly_balances_test_23=: monad define
  Description=: 'no years at all'
  Task=: 5

  expected=. ''
  assert expected -: 0 yearly_balances 1000
)

test_deposits_needed_test_24=: monad define
  Description=: 'three of four deposits'
  Task=: 6

  expected=. 3
  assert expected -: 100 deposits_needed 40 25 50 10
)

test_deposits_needed_test_25=: monad define
  Description=: 'all the deposits are not enough'
  Task=: 6

  expected=. _1
  assert expected -: 500 deposits_needed 40 25 50 10
)

test_deposits_needed_test_26=: monad define
  Description=: 'exactly enough'
  Task=: 6

  expected=. 2
  assert expected -: 65 deposits_needed 40 25 50 10
)

test_deposits_needed_test_27=: monad define
  Description=: 'the first deposit is enough'
  Task=: 6

  expected=. 1
  assert expected -: 30 deposits_needed 40 25
)

test_deposits_needed_test_28=: monad define
  Description=: 'no deposits'
  Task=: 6

  expected=. _1
  assert expected -: 30 deposits_needed ''
)
