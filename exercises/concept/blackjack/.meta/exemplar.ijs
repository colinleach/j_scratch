NB. y: card
card_value=: monad define
  select. y
    case. 'ace' do. 11
    case. 'two' do. 2
    case. 'three' do. 3
    case. 'four' do. 4
    case. 'five' do. 5
    case. 'six' do. 6
    case. 'seven' do. 7
    case. 'eight' do. 8
    case. 'nine' do. 9
    case. 'ten' ; 'jack' ; 'queen' ; 'king' do. 10
    case. do. 0
  end.
)

NB. y: card
card_kind=: monad define
  select. y
    case. 'ace' do. 'ace'
    case. 'jack' ; 'queen' ; 'king' do. 'face'
    case. do. 'number'
  end.
)

NB. x, y: cards
hand_value=: dyad define
  (card_value x) + card_value y
)

NB. x: dealer's card,  y: value of the hand
first_turn=: dyad define
  dealer=. card_value x
  select. y
    case. 22 do. 'split'
    case. 21 do.
      if. dealer < 10 do. 'win' else. 'stand' end.
    case. 17 ; 18 ; 19 ; 20 do. 'stand'
    case. 12 ; 13 ; 14 ; 15 ; 16 do.
      if. dealer < 7 do. 'stand' else. 'hit' end.
    case. do. 'hit'
  end.
)
