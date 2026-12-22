# Hints

## General

- The [Cutting concept][concept-cutting] shows how to divide a string at a separator.
- Try each step in a J session, and look at the boxes that you get.

## 1. Split a phone number

- [Cut][ref-dict-cut] finds the separator in the string itself, at the start or at the end.
- A phone number has the separator in neither place, so you have to add one.

## 2. Keep only the digits

- The parts are already without hyphens.
- The [Boxes concept][concept-boxes] shows how to join the contents of boxes.

## 3. Detect numbers from New York

- You need the content of a box, and not the box.
- The [Strings concept][concept-strings] shows how to compare a whole string, instead of each character.

## 4. Detect fake numbers

- This is the same as the previous task, for a different part.

## 5. Analyze a phone number

- The verbs from the earlier tasks give you two of the three values.
- One verb makes a list of boxes from several values, even if they are of different kinds.

## 6. Check the length of the parts

- [Cut][ref-dict-cut] can use other verbs than box.
- You can compare the whole list of lengths at once.

## 7. Count the fake numbers in a file

- Every line *ends* with the separator, so a different way of cutting fits better here.
- You already have a verb that answers the question for one line.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-cutting]: https://exercism.org/tracks/j/concepts/cutting
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[ref-dict-cut]: https://www.jsoftware.com/help/dictionary/d331.htm
