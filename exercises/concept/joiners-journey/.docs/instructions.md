# Instructions

You are learning to be a carpenter in a small furniture workshop.
The master uses J to calculate some values for every board, before the first cut is made.

All lengths are numbers, in centimeters.

Try to write all the verbs as trains, or with the other tacit forms that you know, without `x` or `y`.
The stub has explicit definitions, because it has to raise errors, so replace the whole definition, from the name to the closing parenthesis.

## 1. Add the kerf

A saw removes a thin strip of wood with every cut, which is called the *kerf*.
The workshop adds 2% to the length of each board for this.

Define the monad `with_kerf`.
Its argument `y` is a length.
It returns the length plus 2%.

```j
   with_kerf 100
102
```

## 2. Calculate two allowances

After cutting, the board is sanded, which takes away another 5% of the original length.

Define the monad `kerf_and_finish`.
Its argument `y` is a length.
It returns a list of two numbers: 2% of the length, and 5% of the length.

```j
   kerf_and_finish 100
2 5
```

## 3. Write the cut card

Each board gets a card with three numbers.

Define the monad `cut_card`.
Its argument `y` is a length.
It returns a list of three numbers: the length itself, 2% of it, and 5% of it.

```j
   cut_card 100
100 2 5
```

## 4. Divide a board

Define the dyad `per_piece`, whose arguments are:

- `x`: the number of pieces;
- `y`: the length of a board.

The 2% for the kerf are added to the whole board, and then it is divided into equal pieces.
It returns the length of one piece.

```j
   2 per_piece 100
51
```

## 5. Compare two boards

Define the dyad `compare_boards`.
Both arguments are lengths.
It returns a list of two numbers: 2% of `x`, and 2% of `y`.

```j
   50 compare_boards 100
1 2
```

## 6. Add up the kerf

Define the monad `total_kerf`.
Its argument `y` is a list of lengths.
It returns 2% of their total, as an atom.

```j
   total_kerf 50 100 200
7
```

## 7. Share the costs

Several customers share a delivery, and each of them pays for a part that fits the length of their boards.

Define the monad `shares`.
Its argument `y` is a list with the length for each customer.
It returns a list with the share of each length in the total, as numbers from 0 to 1.

```j
   shares 50 100 250
0.125 0.25 0.625
```

## 8. Print a label

Define the monad `label`.
Its argument `y` is a length.
It returns a string with the text `Length: ` and the number.

```j
   label 100
Length: 100
```
