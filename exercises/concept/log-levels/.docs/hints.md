# Hints

## General

- Strings are lists, so the verbs from the [Lists concept][concept-lists] and the [Filtering concept][concept-filtering] work on them.
- The [Strings concept][concept-strings] has the verbs that work only on strings.
- Use a verb from an earlier task where you can.

## 1. Get the message from a log line

- The level never contains `:`, so the first one comes directly before the message.
- [`i.` (index of)][ref-dict-index-of] finds the first position of a character.
- The position tells you how much to leave out.
- One of the library verbs removes the spaces.

## 2. Get the level from a log line

- The level is everything before the first `]`, except for the `[`.
- There is a library verb that changes capital letters to small ones.

## 3. Reformat a log line

- You already have verbs for both parts.
- Strings can be [joined][ref-dict-append] like other lists.
- Remember the space, and the parentheses, which are characters like any others.

## 4. Check the level

- The two strings may have different lengths, so compare them [as a whole][ref-dict-match].

## 5. Count a character

- Compare the character with the whole message, and count how often the result is `1`.
- The [Insert and Scan concept][concept-insert-and-scan] shows how to count.

[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-insert-and-scan]: https://exercism.org/tracks/j/concepts/insert-and-scan
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[ref-dict-append]: https://www.jsoftware.com/help/dictionary/d320.htm
[ref-dict-index-of]: https://www.jsoftware.com/help/dictionary/didot.htm
[ref-dict-match]: https://www.jsoftware.com/help/dictionary/d122.htm
