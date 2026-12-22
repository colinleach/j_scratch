load 'blackjack.ijs'

test_card_value_test_01=: monad define
  Description=: 'the value of ace'
  Task=: 1

  expected=. 11
  assert expected -: card_value 'ace'
)

test_card_value_test_02=: monad define
  Description=: 'the value of two'
  Task=: 1

  expected=. 2
  assert expected -: card_value 'two'
)

test_card_value_test_03=: monad define
  Description=: 'the value of three'
  Task=: 1

  expected=. 3
  assert expected -: card_value 'three'
)

test_card_value_test_04=: monad define
  Description=: 'the value of four'
  Task=: 1

  expected=. 4
  assert expected -: card_value 'four'
)

test_card_value_test_05=: monad define
  Description=: 'the value of five'
  Task=: 1

  expected=. 5
  assert expected -: card_value 'five'
)

test_card_value_test_06=: monad define
  Description=: 'the value of six'
  Task=: 1

  expected=. 6
  assert expected -: card_value 'six'
)

test_card_value_test_07=: monad define
  Description=: 'the value of seven'
  Task=: 1

  expected=. 7
  assert expected -: card_value 'seven'
)

test_card_value_test_08=: monad define
  Description=: 'the value of eight'
  Task=: 1

  expected=. 8
  assert expected -: card_value 'eight'
)

test_card_value_test_09=: monad define
  Description=: 'the value of nine'
  Task=: 1

  expected=. 9
  assert expected -: card_value 'nine'
)

test_card_value_test_10=: monad define
  Description=: 'the value of ten'
  Task=: 1

  expected=. 10
  assert expected -: card_value 'ten'
)

test_card_value_test_11=: monad define
  Description=: 'the value of jack'
  Task=: 1

  expected=. 10
  assert expected -: card_value 'jack'
)

test_card_value_test_12=: monad define
  Description=: 'the value of queen'
  Task=: 1

  expected=. 10
  assert expected -: card_value 'queen'
)

test_card_value_test_13=: monad define
  Description=: 'the value of king'
  Task=: 1

  expected=. 10
  assert expected -: card_value 'king'
)

test_card_value_test_14=: monad define
  Description=: 'the value of joker'
  Task=: 1

  expected=. 0
  assert expected -: card_value 'joker'
)

test_card_kind_test_15=: monad define
  Description=: 'the kind of ace'
  Task=: 2

  expected=. 'ace'
  assert expected -: card_kind 'ace'
)

test_card_kind_test_16=: monad define
  Description=: 'the kind of jack'
  Task=: 2

  expected=. 'face'
  assert expected -: card_kind 'jack'
)

test_card_kind_test_17=: monad define
  Description=: 'the kind of queen'
  Task=: 2

  expected=. 'face'
  assert expected -: card_kind 'queen'
)

test_card_kind_test_18=: monad define
  Description=: 'the kind of king'
  Task=: 2

  expected=. 'face'
  assert expected -: card_kind 'king'
)

test_card_kind_test_19=: monad define
  Description=: 'the kind of ten'
  Task=: 2

  expected=. 'number'
  assert expected -: card_kind 'ten'
)

test_card_kind_test_20=: monad define
  Description=: 'the kind of two'
  Task=: 2

  expected=. 'number'
  assert expected -: card_kind 'two'
)

test_hand_value_test_21=: monad define
  Description=: 'ace and five'
  Task=: 3

  expected=. 16
  assert expected -: 'ace' hand_value 'five'
)

test_hand_value_test_22=: monad define
  Description=: 'ace and ace'
  Task=: 3

  expected=. 22
  assert expected -: 'ace' hand_value 'ace'
)

test_hand_value_test_23=: monad define
  Description=: 'queen and king'
  Task=: 3

  expected=. 20
  assert expected -: 'queen' hand_value 'king'
)

test_hand_value_test_24=: monad define
  Description=: 'two and three'
  Task=: 3

  expected=. 5
  assert expected -: 'two' hand_value 'three'
)

test_first_turn_test_25=: monad define
  Description=: 'two aces against a jack'
  Task=: 4

  expected=. 'split'
  assert expected -: 'jack' first_turn 22
)

test_first_turn_test_26=: monad define
  Description=: 'two aces against an ace'
  Task=: 4

  expected=. 'split'
  assert expected -: 'ace' first_turn 22
)

test_first_turn_test_27=: monad define
  Description=: '21 against a nine'
  Task=: 4

  expected=. 'win'
  assert expected -: 'nine' first_turn 21
)

test_first_turn_test_28=: monad define
  Description=: '21 against a ten'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'ten' first_turn 21
)

test_first_turn_test_29=: monad define
  Description=: '21 against a queen'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'queen' first_turn 21
)

test_first_turn_test_30=: monad define
  Description=: '21 against an ace'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'ace' first_turn 21
)

test_first_turn_test_31=: monad define
  Description=: '20 against an ace'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'ace' first_turn 20
)

test_first_turn_test_32=: monad define
  Description=: '19 against a two'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'two' first_turn 19
)

test_first_turn_test_33=: monad define
  Description=: '18 against a king'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'king' first_turn 18
)

test_first_turn_test_34=: monad define
  Description=: '17 against an ace'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'ace' first_turn 17
)

test_first_turn_test_35=: monad define
  Description=: '16 against a six'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'six' first_turn 16
)

test_first_turn_test_36=: monad define
  Description=: '16 against a seven'
  Task=: 4

  expected=. 'hit'
  assert expected -: 'seven' first_turn 16
)

test_first_turn_test_37=: monad define
  Description=: '15 against an ace'
  Task=: 4

  expected=. 'hit'
  assert expected -: 'ace' first_turn 15
)

test_first_turn_test_38=: monad define
  Description=: '14 against a two'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'two' first_turn 14
)

test_first_turn_test_39=: monad define
  Description=: '13 against a king'
  Task=: 4

  expected=. 'hit'
  assert expected -: 'king' first_turn 13
)

test_first_turn_test_40=: monad define
  Description=: '12 against a five'
  Task=: 4

  expected=. 'stand'
  assert expected -: 'five' first_turn 12
)

test_first_turn_test_41=: monad define
  Description=: '12 against a seven'
  Task=: 4

  expected=. 'hit'
  assert expected -: 'seven' first_turn 12
)

test_first_turn_test_42=: monad define
  Description=: '11 against a two'
  Task=: 4

  expected=. 'hit'
  assert expected -: 'two' first_turn 11
)

test_first_turn_test_43=: monad define
  Description=: '4 against a six'
  Task=: 4

  expected=. 'hit'
  assert expected -: 'six' first_turn 4
)
