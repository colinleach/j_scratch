load 'currency-exchange.ijs'

test_exchange_money_test_01=: monad define
  Description=: 'exchange with a rate above 1'
  Task=: 1

  expected=. 106.25
  assert expected -: 1.2 exchange_money 127.5
)

test_exchange_money_test_02=: monad define
  Description=: 'exchange with a rate below 1'
  Task=: 1

  expected=. 125000
  assert expected -: 0.8 exchange_money 100000
)

test_exchange_money_test_03=: monad define
  Description=: 'exchange with a whole number as the rate'
  Task=: 1

  expected=. 70000
  assert expected -: 10 exchange_money 700000
)

test_get_change_test_04=: monad define
  Description=: 'change from a budget with a fraction'
  Task=: 2

  expected=. 7.5
  assert expected -: 127.5 get_change 120
)

test_get_change_test_05=: monad define
  Description=: 'change from a large budget'
  Task=: 2

  expected=. 458000
  assert expected -: 463000 get_change 5000
)

test_get_change_test_06=: monad define
  Description=: 'no change when everything is exchanged'
  Task=: 2

  expected=. 0
  assert expected -: 1250 get_change 1250
)

test_get_value_of_bills_test_07=: monad define
  Description=: 'value of 128 small bills'
  Task=: 3

  expected=. 640
  assert expected -: 5 get_value_of_bills 128
)

test_get_value_of_bills_test_08=: monad define
  Description=: 'value of 128 large bills'
  Task=: 3

  expected=. 1280000
  assert expected -: 10000 get_value_of_bills 128
)

test_get_value_of_bills_test_09=: monad define
  Description=: 'value of no bills'
  Task=: 3

  expected=. 0
  assert expected -: 50 get_value_of_bills 0
)

test_get_number_of_bills_test_10=: monad define
  Description=: 'number of bills from an amount with a fraction'
  Task=: 4

  expected=. 25
  assert expected -: 5 get_number_of_bills 127.5
)

test_get_number_of_bills_test_11=: monad define
  Description=: 'number of large bills'
  Task=: 4

  expected=. 3
  assert expected -: 50000 get_number_of_bills 163270
)

test_get_number_of_bills_test_12=: monad define
  Description=: 'number of bills when nothing is left over'
  Task=: 4

  expected=. 6
  assert expected -: 20 get_number_of_bills 120
)

test_get_number_of_bills_test_13=: monad define
  Description=: 'no bills when the amount is too small'
  Task=: 4

  expected=. 0
  assert expected -: 100 get_number_of_bills 99.5
)

test_get_leftover_of_bills_test_14=: monad define
  Description=: 'leftover from an amount with a fraction'
  Task=: 5

  expected=. 7.5
  assert expected -: 20 get_leftover_of_bills 127.5
)

test_get_leftover_of_bills_test_15=: monad define
  Description=: 'leftover from a large amount'
  Task=: 5

  expected=. 1
  assert expected -: 5 get_leftover_of_bills 654321
)

test_get_leftover_of_bills_test_16=: monad define
  Description=: 'leftover smaller than 1'
  Task=: 5

  expected=. 0.25
  assert expected -: 10 get_leftover_of_bills 10.25
)

test_get_leftover_of_bills_test_17=: monad define
  Description=: 'nothing is left over'
  Task=: 5

  expected=. 0
  assert expected -: 20 get_leftover_of_bills 120
)

test_add_fee_test_18=: monad define
  Description=: 'a fee of 10 percent'
  Task=: 6

  expected=. 1.32
  assert expected -: 10 add_fee 1.2
)

test_add_fee_test_19=: monad define
  Description=: 'a fee of 25 percent'
  Task=: 6

  expected=. 1.05
  assert expected -: 25 add_fee 0.84
)

test_add_fee_test_20=: monad define
  Description=: 'no fee'
  Task=: 6

  expected=. 1050
  assert expected -: 0 add_fee 1050
)

test_plan_trip_test_21=: monad define
  Description=: 'a trip to three countries'
  Task=: 7

  expected=. 120 125 4000
  assert expected -: 20 5 1000 plan_trip 127.5 127.5 4500
)

test_plan_trip_test_22=: monad define
  Description=: 'a trip with too little money in one country'
  Task=: 7

  expected=. 0 150
  assert expected -: 100 50 plan_trip 99 150
)

test_plan_trip_test_23=: monad define
  Description=: 'a trip to five countries'
  Task=: 7

  expected=. 20 12 0 90 700
  assert expected -: 10 4 5 30 100 plan_trip 25 15.5 4.75 90 799
)
