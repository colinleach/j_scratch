# Hints

## General

- The [Comparison concept][concept-comparison] has a table of the verbs that compare numbers.
- The [Booleans concept][concept-booleans] shows how to combine several conditions.
- A verb takes everything on its right, so a comparison on the left of another verb needs parentheses.

## 1. Check for overheating

- A temperature of exactly 800 is already too hot.
- Comparisons work on a list item by item, so you need only one definition.

## 2. Check for criticality

- Write each of the three conditions separately, and then combine them.

## 3. Check the power output

- Work out each limit from the target.
- J cannot check both limits with one comparison, so write two.

## 4. Find the status code

- `1` and `0` are ordinary numbers, and you can add them.
- How many limits has the output passed if the code is `0`, `1` or `2`?
- Check what the code should be if the output is exactly at a limit.

## 5. Find the readings that changed

- Compare the two lists [item by item][ref-dict-not-equal].

## 6. Compare two sets of readings

- A comparison item by item fails if the lists have different lengths.
- One verb compares [two values as a whole][ref-dict-match].

[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[concept-comparison]: https://exercism.org/tracks/j/concepts/comparison
[ref-dict-match]: https://www.jsoftware.com/help/dictionary/d122.htm
[ref-dict-not-equal]: https://www.jsoftware.com/help/dictionary/d222.htm
