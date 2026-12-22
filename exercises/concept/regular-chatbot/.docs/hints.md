# Hints

## General

- The [Regular Expressions concept][concept-regular-expressions] has a table of patterns, and shows the verbs that use them.
- At [regex101][web-regex101], you can try a pattern, and see what each part of it means.
- Keep the line with `require 'regex'` at the top of your solution.
- If there are no test results at all, one of your patterns probably has a mistake.
  Try each pattern in a J session, which shows the place of the mistake.

## 1. Recognize a command

- One sign stands for the beginning of the text.
- The end of a word has a sign of its own.
- The beginning of a pattern can say that capital and small letters are the same.

## 2. Remove the emojis

- Removing something is the same as replacing it with an empty string.
- The number can have any number of digits, but at least one.

## 3. Tidy up the spaces

- This is a replacement too.

## 4. Check a phone number

- The whole string has to match, and not only a part of it.
- The parentheses and the plus sign have a meaning in a pattern, so they need a `\`.

## 5. Find the websites

- The result has to have *all* the matches.
- First write a pattern for one part.
  Then add a group for a dot with another part, which can be repeated.
- An ordinary dot matches any character.

## 6. Greet the user

- Find the two names one after the other.
- One of them is at the beginning of the text, and the other at its end.

[concept-regular-expressions]: https://exercism.org/tracks/j/concepts/regular-expressions
[web-regex101]: https://regex101.com/
