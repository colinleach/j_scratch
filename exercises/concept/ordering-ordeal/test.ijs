load 'ordering-ordeal.ijs'

test_sort_quantities_test_01=: monad define
  Description=: 'sort four quantities'
  Task=: 1

  expected=. 9 8 6 5
  assert expected -: sort_quantities 8 9 5 6
)

test_sort_quantities_test_02=: monad define
  Description=: 'sort equal quantities'
  Task=: 1

  expected=. 7 7 3 3 3
  assert expected -: sort_quantities 3 7 3 7 3
)

test_sort_quantities_test_03=: monad define
  Description=: 'sort only one quantity'
  Task=: 1

  expected=. , 4
  assert expected -: sort_quantities , 4
)

test_largest_orders_test_04=: monad define
  Description=: 'the two largest orders of four'
  Task=: 2

  expected=. 9 8
  assert expected -: 2 largest_orders 8 9 5 6
)

test_largest_orders_test_05=: monad define
  Description=: 'the largest order'
  Task=: 2

  expected=. , 12
  assert expected -: 1 largest_orders 3 12 7
)

test_largest_orders_test_06=: monad define
  Description=: 'all the orders'
  Task=: 2

  expected=. 12 7 3
  assert expected -: 3 largest_orders 3 12 7
)

test_production_order_test_07=: monad define
  Description=: 'the production order of four orders'
  Task=: 3

  expected=. 1 0 3 2
  assert expected -: production_order 8 9 5 6
)

test_production_order_test_08=: monad define
  Description=: 'the production order of five orders'
  Task=: 3

  expected=. 4 2 0 3 1
  assert expected -: production_order 20 5 31 12 40
)

test_production_order_test_09=: monad define
  Description=: 'equal quantities stay in order'
  Task=: 3

  expected=. 1 3 0 2 4
  assert expected -: production_order 3 7 3 7 3
)

test_sort_customers_test_10=: monad define
  Description=: 'sort four customers'
  Task=: 4

  expected=. 'badc'
  assert expected -: 'abcd' sort_customers 8 9 5 6
)

test_sort_customers_test_11=: monad define
  Description=: 'sort five customers'
  Task=: 4

  expected=. 'tuqle'
  assert expected -: 'qeult' sort_customers 20 5 31 12 40
)

test_sort_customers_test_12=: monad define
  Description=: 'customers with equal quantities stay in order'
  Task=: 4

  expected=. 'bdace'
  assert expected -: 'abcde' sort_customers 3 7 3 7 3
)

test_place_in_queue_test_13=: monad define
  Description=: 'the places of four orders'
  Task=: 5

  expected=. 2 1 4 3
  assert expected -: place_in_queue 8 9 5 6
)

test_place_in_queue_test_14=: monad define
  Description=: 'the places of five orders'
  Task=: 5

  expected=. 3 5 2 4 1
  assert expected -: place_in_queue 20 5 31 12 40
)

test_place_in_queue_test_15=: monad define
  Description=: 'the places of equal quantities'
  Task=: 5

  expected=. 3 1 4 2 5
  assert expected -: place_in_queue 3 7 3 7 3
)

test_place_in_queue_test_16=: monad define
  Description=: 'the places of three orders'
  Task=: 5

  expected=. 2 3 1
  assert expected -: place_in_queue 20 5 31
)

test_restore_order_test_17=: monad define
  Description=: 'restore four customers'
  Task=: 6

  expected=. 'abcd'
  assert expected -: 'badc' restore_order 1 0 3 2
)

test_restore_order_test_18=: monad define
  Description=: 'restore five customers'
  Task=: 6

  expected=. 'qeult'
  assert expected -: 'tuqle' restore_order 4 2 0 3 1
)

test_restore_order_test_19=: monad define
  Description=: 'restore customers who had not moved'
  Task=: 6

  expected=. 'abc'
  assert expected -: 'abc' restore_order 0 1 2
)

test_restore_order_test_20=: monad define
  Description=: 'restore three customers'
  Task=: 6

  expected=. 'abc'
  assert expected -: 'cab' restore_order 2 0 1
)
