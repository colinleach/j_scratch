# Hints

## General

- The [Bitwise Operations concept][concept-bitwise-operations] shows how to change the bits of a number.
- Give the verbs that you need a name, since `b.` with a number says very little to a reader.
- If a result is wrong, look at the bits of the numbers.

## 1. Read some bits

- One verb makes a [number from its digits][ref-dict-base], and it uses base 2 if you do not say anything else.

## 2. Shift back the bits

- One verb moves bits in both directions, and the sign of the number on its left decides which.

## 3. Set some bits

- A bit of the result is `1` if it is `1` in the value, in the mask, or in both.

## 4. Flip some bits

- A bit of the result is `1` if the value and the mask have different bits.

## 5. Clear some bits

- The bits to *keep* are those where the mask has a `0`.
- So first turn all the bits of the mask around.

## 6. Show the bits

- The number of bits must not depend on the value.

## 7. Decrypt the message

- Use the verbs from tasks 2 to 5.
- Take the numbers out of the key one at a time, as in the [Lists concept][concept-lists].
- If you write it as one sentence, remember that J works from right to left.

[concept-bitwise-operations]: https://exercism.org/tracks/j/concepts/bitwise-operations
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[ref-dict-base]: https://www.jsoftware.com/help/dictionary/d401.htm
