# Hints

## General

- The [Lists concept][concept-lists] shows every verb that you need.
- *Learning J* has a chapter about [lists][ref-learning-lists].
- The top of the stack is the *end* of the list.

## 1. Retrieve a card from a stack

- There is a verb that picks an item by its [index][ref-dict-from].
- Positions in the stack and indexes in J both start at 0, so there is nothing to add or subtract.

## 2. Look at the top card

- One of the four verbs for the two ends of a list returns only the last item.

## 3. Find the size of the stack

- A single verb [counts the items][ref-dict-tally] of a list.

## 4. Insert a card at the top of the stack

- A list and an atom can be [joined][ref-dict-append].
- The card is the left argument of your verb, but it has to end up on the right.

## 5. Insert a card at the bottom of the stack

- This is like the previous task, with the two parts the other way round.

## 6. Remove the card at the top of the stack

- One of the four verbs for the two ends of a list returns everything but the last item.

## 7. Remove the card at the bottom of the stack

- This is like the previous task, at the other end of the list.

## 8. Remove a card from anywhere in the stack

- The result has two parts: the cards below the one that goes, and the cards above it.
- How many cards are below position 2, and how many cards have to go before the part above it starts?
- [Take][ref-dict-take] keeps items from the start of a list, and its opposite leaves them out.
- J works from right to left, so think about which parts need parentheses.

[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[ref-dict-append]: https://www.jsoftware.com/help/dictionary/d320.htm
[ref-dict-from]: https://www.jsoftware.com/help/dictionary/d520.htm
[ref-dict-take]: https://www.jsoftware.com/help/dictionary/d521.htm
[ref-dict-tally]: https://www.jsoftware.com/help/dictionary/d400.htm
[ref-learning-lists]: https://www.jsoftware.com/help/learning/02.htm
