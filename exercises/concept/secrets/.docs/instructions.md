# Instructions

Your friend has just sent you a message with an important secret.
Not wanting to make it easy for others to read it, your friend has encrypted it by changing the bits of the numbers in it.
Write some verbs that help to decrypt the message.

All the numbers in this exercise are whole numbers that are not negative.
In tasks 2 to 5, `y` can be one number or a list of numbers, and the result has the same shape as `y`.

## 1. Read some bits

Define the monad `from_bits`.
Its argument `y` is a list of bits.
It returns the number that they stand for.

```j
   from_bits 1 0 0 1
9
```

## 2. Shift back the bits

The bits have been moved to the left, so you have to move them back to the right.

Define the dyad `shift_back`, whose arguments are:

- `x`: the number of places, a whole number that is not negative;
- `y`: the value, or a list of values.

It returns the value with its bits moved to the right by this number of places.
New bits on the left are `0`.

```j
   2 shift_back 9
2
```

In bits, `1 0 0 1` has become `0 0 1 0`.

## 3. Set some bits

Some bits have to be `1`.

Define the dyad `set_bits`, whose arguments are:

- `x`: the mask, a number;
- `y`: the value, or a list of values.

It returns the value, but with a `1` wherever the mask has a `1`.
All the other bits stay as they are.

```j
   5 set_bits 6
7
```

In bits, the mask `0 1 0 1` has changed `0 1 1 0` to `0 1 1 1`.

## 4. Flip some bits

Some bits have been flipped, which means that `0` has become `1`, and `1` has become `0`.
They have to be flipped back.

Define the dyad `flip_bits`, with the same arguments as `set_bits`.
It returns the value, but with every bit flipped where the mask has a `1`.
All the other bits stay as they are.

```j
   5 flip_bits 12
9
```

In bits, the mask `0 1 0 1` has changed `1 1 0 0` to `1 0 0 1`.

## 5. Clear some bits

Finally, there are some bits that always have to be `0`.

Define the dyad `clear_bits`, with the same arguments as `set_bits`.
It returns the value, but with a `0` wherever the mask has a `1`.
All the other bits stay as they are.

```j
   5 clear_bits 6
2
```

In bits, the mask `0 1 0 1` has changed `0 1 1 0` to `0 0 1 0`.

## 6. Show the bits

Your friend wants to check your work, and asks for the bits of a number.

Define the monad `to_byte`.
Its argument `y` is a number from 0 to 255.
It returns a list of exactly 8 bits.

```j
   to_byte 9
0 0 0 0 1 0 0 1
```

## 7. Decrypt the message

Now put everything together.

Define the dyad `decrypt`, whose arguments are:

- `x`: the key, a list of four numbers: the number of places to shift, the mask of the bits to set, the mask of the bits to flip, and the mask of the bits to clear;
- `y`: the message, a list of numbers.

It returns the message after all four steps, in this order: shift back, set, flip and clear.

```j
   2 5 3 8 decrypt 9 100 255
4 22 52
```
