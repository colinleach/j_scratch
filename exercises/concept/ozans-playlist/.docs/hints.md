# Hints

## General

- The [Sets concept][concept-sets] shows the verbs for lists without duplicates.
- Every task can be solved without opening a box.

## 1. Remove the duplicates

- There is a primitive that does [exactly this][ref-dict-nub].

## 2. Check for several tracks

- One verb looks for all the items of a list in another list.

## 3. Add tracks

- Join the playlist and the new tracks first.
- Which of them has to be on the left, so that the old tracks keep their places?

## 4. Delete tracks

- One verb [removes][ref-dict-less] the items of one list from another.
- Check which of the arguments has to be on its left.

## 5. Find the common tracks

- For each track in `x`, you need to know if it is in `y`.
- The [Filtering concept][concept-filtering] shows what to do with a list of `0` and `1`.

## 6. Find the tracks to swap

- Which tracks are left of the first playlist, if you take away the second?
- Do the same the other way round, and join the results.

## 7. Compare playlists

- What does the result of the previous task look like, if the playlists have the same tracks?
- You can also check that each playlist contains all the tracks of the other.

[concept-filtering]: https://exercism.org/tracks/j/concepts/filtering
[concept-sets]: https://exercism.org/tracks/j/concepts/sets
[ref-dict-less]: https://www.jsoftware.com/help/dictionary/d121.htm
[ref-dict-nub]: https://www.jsoftware.com/help/dictionary/d221.htm
