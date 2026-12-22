# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she only uses the cards 1 to 10, so a stack of cards is a list of numbers.
The first item of the list is the card at the bottom of the stack, and the last item is the card at the top.
The position of a card is its index in the list, so the card at the bottom has position 0.

A stack is always a list, even when it has only one card, and it is always the right argument, `y`.

## 1. Retrieve a card from a stack

Define the dyad `get_item`.
Its left argument `x` is a position, 0 or more, and `y` is a stack that has a card at that position.
It returns that card, as an atom.

```j
   2 get_item 1 2 4 1
4
```

## 2. Look at the top card

Define the monad `get_top_item`.
Its argument `y` is a stack with at least one card.
It returns the card at the top of the stack, as an atom.

```j
   get_top_item 3 2 6 4 8
8
```

## 3. Find the size of the stack

Define the monad `stack_size`.
Its argument `y` is a stack, which may be empty.
It returns the number of cards, as an atom.

```j
   stack_size 3 2 6 4 8
5
```

## 4. Insert a card at the top of the stack

Define the dyad `insert_item_at_top`.
Its left argument `x` is a new card, an atom, and `y` is a stack, which may be empty.
It returns the stack with the new card at the top.

```j
   8 insert_item_at_top 5 9 7 1
5 9 7 1 8
```

## 5. Insert a card at the bottom of the stack

Define the dyad `insert_item_at_bottom`.
Its left argument `x` is a new card, an atom, and `y` is a stack, which may be empty.
It returns the stack with the new card at the bottom.

```j
   8 insert_item_at_bottom 5 9 7 1
8 5 9 7 1
```

## 6. Remove the card at the top of the stack

Define the monad `remove_item_from_top`.
Its argument `y` is a stack with at least one card.
It returns the stack without its top card.
If that was the only card, the result is an empty list.

```j
   remove_item_from_top 3 2 6 4 8
3 2 6 4
```

## 7. Remove the card at the bottom of the stack

Define the monad `remove_item_from_bottom`.
Its argument `y` is a stack with at least one card.
It returns the stack without its bottom card.
If that was the only card, the result is an empty list.

```j
   remove_item_from_bottom 8 5 9 7 1
5 9 7 1
```

## 8. Remove a card from anywhere in the stack

Define the dyad `remove_item`.
Its left argument `x` is a position, 0 or more, and `y` is a stack that has a card at that position.
It returns the stack without that card, and with the other cards in the same order.
If that was the only card, the result is an empty list.

```j
   2 remove_item 3 2 6 4 8
3 2 4 8
```
