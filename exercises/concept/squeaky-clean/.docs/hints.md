# Hints

## General

- The [Characters concept][concept-characters] shows how to calculate with the codes of characters.
- All the tasks work on the whole string at once, without a loop.
- Use the verbs from earlier tasks in the last ones.

## 1. Remove the spaces and digits

- One verb [removes][ref-dict-less] all the characters of one string from another.

## 2. Replace the dots

- What are the codes of `.` and `-`, and what is the difference between them?
- Change the codes only where there is a dot.

## 3. Find the small letters

- First make a string with all the small letters, or find out which codes they have.
- The [Filtering concept][concept-filtering] has a verb that asks whether something is in a list.

## 4. Find the characters after a hyphen

- First find the hyphens themselves.
- Then move the whole result one place to the right: something new comes in at the start, and the last item goes.
- Check that your verb also works for an empty string.

## 5. Make some letters capital

- Only the places that have a `1` in `x` *and* a small letter in `y` should change.
- The [Booleans concept][concept-booleans] shows how to combine two such lists.
- How far is a small letter from its capital?

## 6. Clean up a name

- The verbs from tasks 1 and 2 can follow each other directly, from right to left.
- The string with the hyphens is needed twice, so it helps to write a verb for steps 3 and 4 alone.

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-characters]: https://exercism.org/tracks/j/concepts/characters
[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[ref-dict-less]: https://www.jsoftware.com/help/dictionary/d121.htm
