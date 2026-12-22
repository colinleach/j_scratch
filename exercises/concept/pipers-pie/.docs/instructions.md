# Instructions

Piper loves to bake pies.
Nobody knows if she started because of her name, or if she changed her name to match her hobby.

Now she wants to bake pies that are as round as possible, and for this she needs the number π.
She has found a formula with which she can calculate it:

```text
π     0!    1!    2!    3!
- =  --- + --- + --- + --- + ...
2    1!!   3!!   5!!   7!!
```

The `!` and `!!` are explained in the first two tasks.

J has primitives that would make some of the tasks very short.
Here, the idea is to write verbs that call themselves.

## 1. Calculate a factorial

The *factorial* of a number, written `n!` in mathematics, is the product of all the whole numbers from 1 to `n`.
The factorial of `0` is `1`.

Define the monad `factorial`.
Its argument `y` is a whole number that is not negative.
It returns the factorial.

```j
   factorial 4
24
```

## 2. Calculate a double factorial

The *double factorial*, written `n!!`, leaves out every second number:

- for an odd number, it is `1 * 3 * 5 * ... * n`;
- for an even number, it is `2 * 4 * 6 * ... * n`;
- for `0`, it is `1`.

Define the monad `double_factorial`.
Its argument `y` is a whole number that is not negative.
It returns the double factorial.

```j
   double_factorial 5
15
   double_factorial 6
48
```

## 3. Calculate one part of the formula

The parts of the formula have the numbers 0, 1, 2 and so on.
Part `k` is the factorial of `k`, divided by the double factorial of `1 + 2 * k`.

Define the monad `pie_part`.
Its argument `y` is the number of the part.
It returns the value of this part.

```j
   pie_part 0
1
   pie_part 2
0.133333
```

## 4. Calculate π

The sum of all the parts is *half* of π.

Define the monad `pipers_pi`.
Its argument `y` is the number of the last part that is used, so `0` means only the first part.
It returns the number that Piper gets for π.

```j
   pipers_pi 0
2
   pipers_pi 1
2.66667
   pipers_pi 40
3.14159
```

## 5. Find the largest pie

Piper has measured all her pies, and wants to know which one is the largest.

Define the monad `largest_pie`.
Its argument `y` is a list with at least one number.
It returns the largest number in the list, as an atom.

```j
   largest_pie 24 30 28
30
```
