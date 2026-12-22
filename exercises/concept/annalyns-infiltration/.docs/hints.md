# Hints

## General

- The [Booleans concept][concept-booleans] introduces three verbs, for "and", "or" and "not".
- Say the rule aloud in words first, using only "and", "or" and "not".
- A verb takes everything on its right, as in the [Basics concept][concept-basics], so check which parts need parentheses.

## 1. Check if a fast attack is possible

- The result is the opposite of the argument.

## 2. Check if both kidnappers are asleep

- "Both are asleep" means the same as "it is not true that one or the other is awake".

## 3. Check if spying is useful

- Someone is awake if the kidnappers are *not* both asleep, or if the prisoner is awake.
- [`-.` (not)][ref-dict-not] should apply only to `x` here, not to the whole sentence.

## 4. Check if Annalyn can signal the prisoner

- Two things have to be true at the same time.

## 5. Check if the prisoner can be freed

- One of two things is enough: which two?

## 6. Check if a kidnapper can be distracted

- "Exactly one" means "at least one, but not both".
- Write "at least one" and "not both" separately, and then combine them.

[concept-basics]: https://exercism.org/tracks/j/concepts/basics
[concept-booleans]: https://exercism.org/tracks/j/concepts/booleans
[ref-dict-not]: https://www.jsoftware.com/help/dictionary/d121.htm
