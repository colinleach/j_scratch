# Hints

## General

- The [Boxes concept][concept-boxes] shows how to make boxes and how to open them.
- *Learning J* introduces [boxes][ref-learning-lists] in its second chapter.
- A string and a box are different things, even if they are shown in a similar way.
  Check at each step which one you have.

## 1. Write down the languages

- One verb puts several values into boxes, and joins them.

## 2. Read a list of languages

- J can cut a string into [words][ref-dict-words].

## 3. Add a language

- The new name is a string, and the list has boxes.

## 4. Find the next language

- An item of a list of boxes is still a box, so you have to [open][ref-dict-open] it, or to fetch the content directly.

## 5. Look for a language

- The [Filtering concept][concept-filtering] has a verb that looks for an item in a list.
- That verb compares items, so what kind of item do you need on the left?
- If you get a list instead of a single number, J has looked for each letter.

## 6. Check if the list is exciting

- What is the index of F# in the list?
- The [Booleans concept][concept-booleans] shows how to combine the conditions.
- J always calculates both sides of `*.` and `+.`, so picking the second item is an error if there is only one language.

## 7. Order the stickers

- Take all the names out of their boxes and join them first.

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[ref-dict-open]: https://www.jsoftware.com/help/dictionary/d020.htm
[ref-dict-words]: https://www.jsoftware.com/help/dictionary/d332.htm
[ref-learning-lists]: https://www.jsoftware.com/help/learning/02.htm
