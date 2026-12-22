# Instructions

Elyse is still in training to become a magician, and now she wants to learn tricks that change a deck of cards.

To make things a bit easier, she only uses the cards 1 to 10, so a deck is a list of numbers.
The position of a card is its index in the list.
The first card, at position 0, is at the bottom of the deck, and the last card is at the top.

In every task, the deck is the argument `y`, and it has at least one card.
All the positions are in the deck, unless a task says something else.

## 1. Change the top card

Define the dyad `change_top_card`.
Its left argument `x` is a new card.
It returns the deck with the new card in the place of the top card.

```j
   8 change_top_card 5 9 7 1
5 9 7 8
```

## 2. Change a card

Define the dyad `change_card`.
Its left argument `x` is a list of two numbers: a position, and a new card.
It returns the deck with the new card at that position, in the place of the old one.

```j
   2 6 change_card 1 2 4 1
1 2 6 1
```

## 3. Hide some cards

Elyse turns some of the cards over, so that nobody can see them.
A card that is turned over is shown as `0`.

Define the dyad `hide_cards`.
Its left argument `x` is a list of positions.
It returns the deck with the cards at these positions turned over.

```j
   0 2 hide_cards 5 9 7 1
0 9 0 1
```

## 4. Swap two cards

Define the dyad `swap_cards`.
Its left argument `x` is a list of two positions.
It returns the deck with the cards at these positions swapped.

```j
   0 3 swap_cards 5 9 7 1
1 9 7 5
```

## 5. Exchange every copy of a card

Define the dyad `exchange_all`.
Its left argument `x` is a list of two cards: an old one and a new one.
It returns the deck with the new card in the place of every copy of the old one.
If the old card is not in the deck, the deck stays the same.

```j
   7 2 exchange_all 7 9 7 1
2 9 2 1
```

## 6. Slip a card into the deck

Define the dyad `insert_card`.
Its left argument `x` is a list of two numbers: a position, and a new card.
It returns a deck with one more card.
The new card is at the given position, and the cards from that position on have moved up by one.
If the position is the same as the number of cards, the new card goes on the top.

```j
   1 6 insert_card 5 9 7 1
5 6 9 7 1
```
