# Instructions

In this exercise, you will write verbs for the first turn of a game of [Blackjack][wiki-blackjack].

You get two cards, and you can also see one card of the dealer.
Every card is a string, such as `'ace'`, `'king'` or `'two'`, always in small letters.

## 1. Find the value of a card

Define the monad `card_value`.
Its argument `y` is a card.
It returns the value of the card:

| Card    | Value | Card    | Value |
| ------- | ----- | ------- | ----- |
| `ace`   | 11    | `eight` | 8     |
| `two`   | 2     | `nine`  | 9     |
| `three` | 3     | `ten`   | 10    |
| `four`  | 4     | `jack`  | 10    |
| `five`  | 5     | `queen` | 10    |
| `six`   | 6     | `king`  | 10    |
| `seven` | 7     | *other* | 0     |

```j
   card_value 'ace'
11
   card_value 'joker'
0
```

## 2. Find the kind of a card

Define the monad `card_kind`.
Its argument `y` is one of the cards in the table above.
It returns a string: `ace` for an ace, `face` for a jack, a queen or a king, and `number` for the other cards.

```j
   card_kind 'queen'
face
   card_kind 'ten'
number
```

## 3. Find the value of your hand

Define the dyad `hand_value`.
Both arguments are cards.
It returns the total of their values.

```j
   'ace' hand_value 'five'
16
```

## 4. Decide what to do

A friend has given you some advice for the first turn:

- If you have two aces, always *split* them.
  Their total is 22, and no other hand has this value.
- If your total is 21, you *win*, but only if the value of the dealer's card is less than 10.
  Otherwise, you have to *stand* and wait.
- If your total is from 17 to 20, always *stand*.
- If your total is from 12 to 16, *stand*, unless the value of the dealer's card is 7 or more.
  In that case, *hit*.
- If your total is 11 or less, always *hit*.

Define the dyad `first_turn`, whose arguments are:

- `x`: the dealer's card;
- `y`: the value of your hand, a whole number from 4 to 22.

It returns one of the strings `split`, `win`, `stand` and `hit`.

```j
   'jack' first_turn 22
split
   'ace' first_turn 21
stand
   'ace' first_turn 15
hit
```

[wiki-blackjack]: https://en.wikipedia.org/wiki/Blackjack
