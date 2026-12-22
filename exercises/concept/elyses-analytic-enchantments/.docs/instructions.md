# Instructions

Elyse, magician-to-be, continues her training.
She has several stacks of cards that she needs for her tricks.

To make things a bit easier, she only uses the cards 1 to 10, so a stack of cards is a list of numbers.
The position of a card is its index in the list, so the first card has position 0.

In every task, the stack is the argument `y`.
It is always a list, and it may be empty.

## 1. Check if a card is in the stack

Define the dyad `includes_card`.
Its left argument `x` is a card.
It returns `1` if the card is in the stack, and `0` otherwise.

```j
   3 includes_card 2 3 4 5
1
```

## 2. Find the position of a card

Define the dyad `card_position`.
Its left argument `x` is a card.
It returns the position of the first such card in the stack, as an atom.
If the card is not in the stack, it returns the number of cards in the stack.

```j
   2 card_position 9 7 3 2
3
   5 card_position 9 7 3 2
4
```

## 3. Find all the positions of a card

Define the dyad `all_positions`.
Its left argument `x` is a card.
It returns a list with the position of every such card in the stack.
If the card is not in the stack, the list is empty.

```j
   7 all_positions 9 7 3 7
1 3
```

## 4. Keep the even cards

Define the monad `even_cards`.
It returns a list with the even cards of the stack, in the same order.

```j
   even_cards 4 7 2 8 9
4 2 8
```

## 5. Remove a card

Define the dyad `remove_card`.
Its left argument `x` is a card.
It returns the stack without any such card.

```j
   7 remove_card 9 7 3 7
9 3
```

## 6. Find the position of the first even card

Define the monad `first_even_position`.
It returns the position of the first even card, as an atom.
If there is no even card, it returns the number of cards in the stack.

```j
   first_even_position 5 3 2 1 4
2
```

## 7. Add up the high cards

Define the dyad `total_above`.
Its left argument `x` is a number.
It returns the total of the cards in the stack that are higher than this number, as an atom.

```j
   6 total_above 9 7 3 6 10
26
```

## 8. Find the cards for a trick

A trick needs certain cards, and Elyse wants to know which of them she has.

Define the dyad `cards_for_trick`.
Its left argument `x` is a list of different cards that the trick needs.
It returns a list with those of them that are in the stack, in the order of `x`.

```j
   2 9 5 cards_for_trick 9 7 3 2 2
2 9
```
