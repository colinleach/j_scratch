# Hints

## General

- The [Amend concept][concept-amend] shows how to change items, and how to unpack a list of arguments.
- A definition can have several lines, with a local name for each part of the work.

## 1. Change the top card

- The top card is the last one, whatever the size of the deck.
- An index can count from the end, as in the [Lists concept][concept-lists].

## 2. Change a card

- Start by giving a name to each of the two numbers in `x`.
- [Amend][ref-dict-amend] needs the new value, the index and the deck, in the right places.

## 3. Hide some cards

- The index can be a list, and one new value is enough for all the places.

## 4. Swap two cards

- Pick both cards from the deck first.
- With a list of two new values, the first one goes to the first index: which card should that be?

## 5. Exchange every copy of a card

- First find all the positions of the old card.
- The [Filtering concept][concept-filtering] has a verb that turns a list of `0` and `1` into indexes.

## 6. Slip a card into the deck

- Amend always keeps the number of cards, so it cannot help here.
- The result has three parts, and the [Lists concept][concept-lists] has the verbs to make and to join them.

[concept-amend]: https://exercism.org/tracks/j/concepts/amend
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[ref-dict-amend]: https://www.jsoftware.com/help/dictionary/d530n.htm
