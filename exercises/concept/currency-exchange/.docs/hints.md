# Hints

## General

- The [Numbers concept][concept-numbers] lists the verbs for arithmetic.
- *Learning J* introduces [arithmetic][ref-learning-basics] in its first chapter.
- Check the order of the arguments: in several tasks, the number that you divide by is `x`.

## 1. Estimate the value after an exchange

- If the foreign money is more expensive, he gets less of it.
- The verb for [division][ref-dict-divide] is not `/`.

## 2. Calculate the money left after an exchange

- This needs one of the verbs from the [Basics concept][concept-basics].

## 3. Calculate the value of the bills

- Every bill has the same value.

## 4. Calculate the number of bills

- First find out how many times the denomination goes into the amount, and then [round][ref-dict-floor] the result.

## 5. Calculate what the booth keeps

- This is the remainder of a division.
- Look at the order of the arguments of the verb [residue][ref-dict-residue].

## 6. Add the fee to the exchange rate

- A percentage divided by 100 is a fraction.
- With a fee of 10 percent, the result is 1.1 times the rate.
- If you put the parts in a good order, you need no parentheses.

## 7. Plan the whole trip

- Start by solving the problem for only one country, using verbs from earlier tasks.
- Then try your verb with two lists.
  Is there anything left to do?

[concept-basics]: https://exercism.org/tracks/j/concepts/basics
[concept-numbers]: https://exercism.org/tracks/j/concepts/numbers
[ref-dict-divide]: https://www.jsoftware.com/help/dictionary/d130.htm
[ref-dict-floor]: https://www.jsoftware.com/help/dictionary/d011.htm
[ref-dict-residue]: https://www.jsoftware.com/help/dictionary/d230.htm
[ref-learning-basics]: https://www.jsoftware.com/help/learning/01.htm
