load 'magician-in-training.ijs'

test_change_top_card_test_01=: monad define
  Description=: 'change the top card of four'
  Task=: 1

  expected=. 5 9 7 8
  assert expected -: 8 change_top_card 5 9 7 1
)

test_change_top_card_test_02=: monad define
  Description=: 'change the top card of two'
  Task=: 1

  expected=. 4 3
  assert expected -: 3 change_top_card 4 10
)

test_change_top_card_test_03=: monad define
  Description=: 'change the only card'
  Task=: 1

  expected=. , 2
  assert expected -: 2 change_top_card , 6
)

test_change_card_test_04=: monad define
  Description=: 'change a card in the middle'
  Task=: 2

  expected=. 1 2 6 1
  assert expected -: 2 6 change_card 1 2 4 1
)

test_change_card_test_05=: monad define
  Description=: 'change the card at the bottom'
  Task=: 2

  expected=. 6 2 4 1
  assert expected -: 0 6 change_card 1 2 4 1
)

test_change_card_test_06=: monad define
  Description=: 'change the card at the top'
  Task=: 2

  expected=. 1 2 4 6
  assert expected -: 3 6 change_card 1 2 4 1
)

test_hide_cards_test_07=: monad define
  Description=: 'hide two cards'
  Task=: 3

  expected=. 0 9 0 1
  assert expected -: 0 2 hide_cards 5 9 7 1
)

test_hide_cards_test_08=: monad define
  Description=: 'hide one card'
  Task=: 3

  expected=. 5 9 7 0
  assert expected -: (, 3) hide_cards 5 9 7 1
)

test_hide_cards_test_09=: monad define
  Description=: 'hide all the cards'
  Task=: 3

  expected=. 0 0 0
  assert expected -: 2 0 1 hide_cards 5 9 7
)

test_hide_cards_test_10=: monad define
  Description=: 'hide no cards'
  Task=: 3

  expected=. 5 9 7
  assert expected -: '' hide_cards 5 9 7
)

test_swap_cards_test_11=: monad define
  Description=: 'swap the first card and the last'
  Task=: 4

  expected=. 1 9 7 5
  assert expected -: 0 3 swap_cards 5 9 7 1
)

test_swap_cards_test_12=: monad define
  Description=: 'swap two cards next to each other'
  Task=: 4

  expected=. 5 7 9 1
  assert expected -: 2 1 swap_cards 5 9 7 1
)

test_swap_cards_test_13=: monad define
  Description=: 'swap a card with itself'
  Task=: 4

  expected=. 5 9 7 1
  assert expected -: 2 2 swap_cards 5 9 7 1
)

test_exchange_all_test_14=: monad define
  Description=: 'exchange a card that is there twice'
  Task=: 5

  expected=. 2 9 2 1
  assert expected -: 7 2 exchange_all 7 9 7 1
)

test_exchange_all_test_15=: monad define
  Description=: 'exchange a card that is there once'
  Task=: 5

  expected=. 7 9 7 10
  assert expected -: 1 10 exchange_all 7 9 7 1
)

test_exchange_all_test_16=: monad define
  Description=: 'exchange a card that is not there'
  Task=: 5

  expected=. 7 9 7 1
  assert expected -: 3 2 exchange_all 7 9 7 1
)

test_insert_card_test_17=: monad define
  Description=: 'insert a card in the middle'
  Task=: 6

  expected=. 5 6 9 7 1
  assert expected -: 1 6 insert_card 5 9 7 1
)

test_insert_card_test_18=: monad define
  Description=: 'insert a card at the bottom'
  Task=: 6

  expected=. 6 5 9 7 1
  assert expected -: 0 6 insert_card 5 9 7 1
)

test_insert_card_test_19=: monad define
  Description=: 'insert a card at the top'
  Task=: 6

  expected=. 5 9 7 1 6
  assert expected -: 4 6 insert_card 5 9 7 1
)
