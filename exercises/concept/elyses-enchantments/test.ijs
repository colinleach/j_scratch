load 'elyses-enchantments.ijs'

test_get_item_test_01=: monad define
  Description=: 'get the card at the bottom'
  Task=: 1

  expected=. 1
  assert expected -: 0 get_item 1 2 3
)

test_get_item_test_02=: monad define
  Description=: 'get a card from the middle'
  Task=: 1

  expected=. 4
  assert expected -: 2 get_item 1 2 4 1
)

test_get_item_test_03=: monad define
  Description=: 'get the last card by its position'
  Task=: 1

  expected=. 7
  assert expected -: 2 get_item 9 8 7
)

test_get_top_item_test_04=: monad define
  Description=: 'look at the top card of a stack of five'
  Task=: 2

  expected=. 8
  assert expected -: get_top_item 3 2 6 4 8
)

test_get_top_item_test_05=: monad define
  Description=: 'look at the top card of a stack of two'
  Task=: 2

  expected=. 1
  assert expected -: get_top_item 10 1
)

test_get_top_item_test_06=: monad define
  Description=: 'look at the only card'
  Task=: 2

  expected=. 7
  assert expected -: get_top_item , 7
)

test_stack_size_test_07=: monad define
  Description=: 'the size of a stack of five cards'
  Task=: 3

  expected=. 5
  assert expected -: stack_size 3 2 6 4 8
)

test_stack_size_test_08=: monad define
  Description=: 'the size of a stack of one card'
  Task=: 3

  expected=. 1
  assert expected -: stack_size , 7
)

test_stack_size_test_09=: monad define
  Description=: 'the size of an empty stack'
  Task=: 3

  expected=. 0
  assert expected -: stack_size ''
)

test_insert_item_at_top_test_10=: monad define
  Description=: 'add a fifth card at the top'
  Task=: 4

  expected=. 5 9 7 1 8
  assert expected -: 8 insert_item_at_top 5 9 7 1
)

test_insert_item_at_top_test_11=: monad define
  Description=: 'add a second card at the top'
  Task=: 4

  expected=. 1 5
  assert expected -: 5 insert_item_at_top , 1
)

test_insert_item_at_top_test_12=: monad define
  Description=: 'add a card to the top of an empty stack'
  Task=: 4

  expected=. , 5
  assert expected -: 5 insert_item_at_top ''
)

test_insert_item_at_bottom_test_13=: monad define
  Description=: 'add a fifth card at the bottom'
  Task=: 5

  expected=. 8 5 9 7 1
  assert expected -: 8 insert_item_at_bottom 5 9 7 1
)

test_insert_item_at_bottom_test_14=: monad define
  Description=: 'add a second card at the bottom'
  Task=: 5

  expected=. 5 1
  assert expected -: 5 insert_item_at_bottom , 1
)

test_insert_item_at_bottom_test_15=: monad define
  Description=: 'add a card to the bottom of an empty stack'
  Task=: 5

  expected=. , 5
  assert expected -: 5 insert_item_at_bottom ''
)

test_remove_item_from_top_test_16=: monad define
  Description=: 'remove the top card of five'
  Task=: 6

  expected=. 3 2 6 4
  assert expected -: remove_item_from_top 3 2 6 4 8
)

test_remove_item_from_top_test_17=: monad define
  Description=: 'remove the top card of two'
  Task=: 6

  expected=. , 4
  assert expected -: remove_item_from_top 4 9
)

test_remove_item_from_top_test_18=: monad define
  Description=: 'remove the only card from the top'
  Task=: 6

  expected=. ''
  assert expected -: remove_item_from_top , 7
)

test_remove_item_from_bottom_test_19=: monad define
  Description=: 'remove the bottom card of five'
  Task=: 7

  expected=. 5 9 7 1
  assert expected -: remove_item_from_bottom 8 5 9 7 1
)

test_remove_item_from_bottom_test_20=: monad define
  Description=: 'remove the bottom card of two'
  Task=: 7

  expected=. , 9
  assert expected -: remove_item_from_bottom 4 9
)

test_remove_item_from_bottom_test_21=: monad define
  Description=: 'remove the only card from the bottom'
  Task=: 7

  expected=. ''
  assert expected -: remove_item_from_bottom , 7
)

test_remove_item_test_22=: monad define
  Description=: 'remove a card from the middle'
  Task=: 8

  expected=. 3 2 4 8
  assert expected -: 2 remove_item 3 2 6 4 8
)

test_remove_item_test_23=: monad define
  Description=: 'remove the card at position 0'
  Task=: 8

  expected=. 2 3 4
  assert expected -: 0 remove_item 1 2 3 4
)

test_remove_item_test_24=: monad define
  Description=: 'remove the card at the last position'
  Task=: 8

  expected=. 1 2 3
  assert expected -: 3 remove_item 1 2 3 4
)

test_remove_item_test_25=: monad define
  Description=: 'remove only one of two equal cards'
  Task=: 8

  expected=. 5 7 5
  assert expected -: 2 remove_item 5 7 7 5
)

test_remove_item_test_26=: monad define
  Description=: 'remove the only card by its position'
  Task=: 8

  expected=. ''
  assert expected -: 0 remove_item , 7
)
