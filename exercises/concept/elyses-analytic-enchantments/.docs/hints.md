# Hints

## General

- The [Filtering concept][concept-filtering] introduces the verbs for choosing and searching.
- Several tasks start with a comparison that gives a list of `0` and `1`.
- *Learning J* has a chapter about [indexing][ref-learning-indexing].

## 1. Check if a card is in the stack

- There is a verb that asks whether a value is a [member][ref-dict-member] of a list.

## 2. Find the position of a card

- Look at which argument is the list, for the verb that finds an [index][ref-dict-index-of].
- What does this verb return if it finds nothing?

## 3. Find all the positions of a card

- First find out, for each card, whether it is the one you want.
- Then you need the index of every `1`.

## 4. Keep the even cards

- An even number leaves no remainder when it is divided by 2, as in the [Numbers concept][concept-numbers].
- Use the result to [copy][ref-dict-copy] some of the cards.

## 5. Remove a card

- Removing some cards is the same as keeping all the others.

## 6. Find the position of the first even card

- You have already worked out which cards are even.
- Look for the first `1` in that list.

## 7. Add up the high cards

- There are two steps: keep some of the cards, and then find their total, as in the [Insert and Scan concept][concept-insert-and-scan].

## 8. Find the cards for a trick

- You can ask about all the cards of the trick at once.
- The result is a list of `0` and `1`: does it belong to `x` or to `y`?

[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-numbers]: https://exercism.org/tracks/j/concepts/numbers
[ref-dict-copy]: https://www.jsoftware.com/help/dictionary/d400.htm
[ref-dict-index-of]: https://www.jsoftware.com/help/dictionary/didot.htm
[ref-dict-member]: https://www.jsoftware.com/help/dictionary/dedot.htm
[ref-learning-indexing]: https://www.jsoftware.com/help/learning/06.htm
