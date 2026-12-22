load 'elyses-analytic-enchantments.ijs'

test_includes_card_test_01=: monad define
  Description=: 'the card is in the stack'
  Task=: 1

  expected=. 1
  assert expected -: 3 includes_card 2 3 4 5
)

test_includes_card_test_02=: monad define
  Description=: 'the card is not in the stack'
  Task=: 1

  expected=. 0
  assert expected -: 8 includes_card 2 3 4 5
)

test_includes_card_test_03=: monad define
  Description=: 'no card is in an empty stack'
  Task=: 1

  expected=. 0
  assert expected -: 8 includes_card ''
)

test_card_position_test_04=: monad define
  Description=: 'position of the last card'
  Task=: 2

  expected=. 3
  assert expected -: 2 card_position 9 7 3 2
)

test_card_position_test_05=: monad define
  Description=: 'position of the first of two equal cards'
  Task=: 2

  expected=. 1
  assert expected -: 7 card_position 9 7 3 7
)

test_card_position_test_06=: monad define
  Description=: 'position of a card that is not there'
  Task=: 2

  expected=. 4
  assert expected -: 5 card_position 9 7 3 2
)

test_card_position_test_07=: monad define
  Description=: 'position in an empty stack'
  Task=: 2

  expected=. 0
  assert expected -: 5 card_position ''
)

test_all_positions_test_08=: monad define
  Description=: 'all positions of a card that is there twice'
  Task=: 3

  expected=. 1 3
  assert expected -: 7 all_positions 9 7 3 7
)

test_all_positions_test_09=: monad define
  Description=: 'all positions of a card that is there once'
  Task=: 3

  expected=. , 2
  assert expected -: 3 all_positions 9 7 3 7
)

test_all_positions_test_10=: monad define
  Description=: 'all positions of a card that is not there'
  Task=: 3

  expected=. ''
  assert expected -: 5 all_positions 9 7 3 7
)

test_even_cards_test_11=: monad define
  Description=: 'keep three even cards'
  Task=: 4

  expected=. 4 2 8
  assert expected -: even_cards 4 7 2 8 9
)

test_even_cards_test_12=: monad define
  Description=: 'all the cards are even'
  Task=: 4

  expected=. 10 2 10
  assert expected -: even_cards 10 2 10
)

test_even_cards_test_13=: monad define
  Description=: 'no card is even'
  Task=: 4

  expected=. ''
  assert expected -: even_cards 5 7 9
)

test_remove_card_test_14=: monad define
  Description=: 'remove a card that is there twice'
  Task=: 5

  expected=. 9 3
  assert expected -: 7 remove_card 9 7 3 7
)

test_remove_card_test_15=: monad define
  Description=: 'remove a card that is not there'
  Task=: 5

  expected=. 9 7 3 7
  assert expected -: 1 remove_card 9 7 3 7
)

test_remove_card_test_16=: monad define
  Description=: 'remove every card'
  Task=: 5

  expected=. ''
  assert expected -: 2 remove_card 2 2 2
)

test_first_even_position_test_17=: monad define
  Description=: 'the first even card is in the middle'
  Task=: 6

  expected=. 2
  assert expected -: first_even_position 5 3 2 1 4
)

test_first_even_position_test_18=: monad define
  Description=: 'the first card is even'
  Task=: 6

  expected=. 0
  assert expected -: first_even_position 6 2 1
)

test_first_even_position_test_19=: monad define
  Description=: 'there is no even card'
  Task=: 6

  expected=. 3
  assert expected -: first_even_position 5 3 1
)

test_total_above_test_20=: monad define
  Description=: 'total of the cards above 6'
  Task=: 7

  expected=. 26
  assert expected -: 6 total_above 9 7 3 6 10
)

test_total_above_test_21=: monad define
  Description=: 'total of all the cards'
  Task=: 7

  expected=. 35
  assert expected -: 0 total_above 9 7 3 6 10
)

test_total_above_test_22=: monad define
  Description=: 'total when no card is high enough'
  Task=: 7

  expected=. 0
  assert expected -: 10 total_above 9 7 3 6 10
)

test_total_above_test_23=: monad define
  Description=: 'total for an empty stack'
  Task=: 7

  expected=. 0
  assert expected -: 5 total_above ''
)

test_cards_for_trick_test_24=: monad define
  Description=: 'two of three cards are there'
  Task=: 8

  expected=. 2 9
  assert expected -: 2 9 5 cards_for_trick 9 7 3 2 2
)

test_cards_for_trick_test_25=: monad define
  Description=: 'all the cards are there'
  Task=: 8

  expected=. 3 7 9
  assert expected -: 3 7 9 cards_for_trick 9 7 3 2 2
)

test_cards_for_trick_test_26=: monad define
  Description=: 'none of the cards is there'
  Task=: 8

  expected=. ''
  assert expected -: 1 10 cards_for_trick 9 7 3 2 2
)
