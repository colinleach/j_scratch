# Hints

## General

- The [Errors concept][concept-errors] shows how to raise an error, and how to catch one.
- The numbers of the kinds of errors are in a table there.

## 1. Check the humidity

- The [Conditionals concept][concept-conditionals] shows how to run a sentence only in some cases.
- The sentence after the error does not run, so you may not even need an `else.`.
- `assert.` always raises an *assertion failure*, so it is not the right tool here.

## 2. Check the temperature

- Look for the broken sensor first.
  A comparison with an empty list gives an empty list, and `if.` treats that as true.
- How many items does an empty list have?
  The tally of a single number is `1`.
- Each of the two errors has its own number.

## 3. Report the humidity

- Do not write the test for the humidity again, but use your verb from task 1.
- [`try.`][ref-dict-try] decides what happens after an error.

## 4. Report the temperature

- This time it matters which error it was, and J can tell you its number.

## 5. Watch the machine

- Both checks have to run without an error.
- After an error, raise a new one of a different kind.

[concept-conditionals]: https://exercism.org/tracks/j/concepts/conditionals
[concept-errors]: https://exercism.org/tracks/j/concepts/errors
[ref-dict-try]: https://www.jsoftware.com/help/dictionary/ctry.htm
