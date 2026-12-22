# Instructions

You want to bake cookies for your friends, but the recipe uses measurements from the United States.
You are only familiar with the metric system, so you need a way to convert them to milliliters.

This is the chart for the conversions:

| Unit             | Milliliters |
| ---------------- | ----------- |
| 1 US cup         | 240         |
| 1 US fluid ounce | 30          |
| 1 US tablespoon  | 15          |
| 1 US teaspoon    | 5           |

The stub has explicit definitions, because it has to raise errors.
For the verbs in tasks 1 to 5, replace the whole definition, from the name to the closing parenthesis, since J cannot find the inverse of an explicit verb.
In task 6, you give the inverse yourself.

## 1. Convert to milliliters

Define four monads: `cups_to_ml`, `fluid_ounces_to_ml`, `tablespoons_to_ml` and `teaspoons_to_ml`.
The argument `y` of each one is a number in this unit.
Each returns the number of milliliters.

```j
   cups_to_ml 2.5
600
   teaspoons_to_ml 3
15
```

## 2. Convert from milliliters

Define two monads: `ml_to_cups` and `ml_to_tablespoons`.
Their argument `y` is a number of milliliters.
They return the number of cups, or of tablespoons.

Do not write any numbers from the chart again.

```j
   ml_to_cups 1320
5.5
```

## 3. Convert between two units

Define the monad `teaspoons_to_tablespoons`.
Its argument `y` is a number of teaspoons.
It returns the number of tablespoons.

```j
   teaspoons_to_tablespoons 9
3
```

## 4. Add a splash

A "splash" of milk is 30 milliliters.

Define the monad `add_splash`.
Its argument `y` is a number of cups.
It returns the number of cups after you have added one splash.

```j
   add_splash 1
1.125
```

## 5. Use whole spoons

You only have a tablespoon in your kitchen, and you want to fill it to the top every time.

Define the monad `whole_tablespoons`.
Its argument `y` is a number of milliliters.
It returns the number of *milliliters* that you get if you use only full tablespoons, and not more than `y`.

```j
   whole_tablespoons 50
45
```

## 6. Convert a time to minutes

The recipe gives the times in hours and minutes.
A time is a list of two whole numbers, such as `1 30` for one hour and 30 minutes.

Define the monad `to_minutes`.
Its argument `y` is a time.
It returns the number of minutes, as an atom.

Also give it an inverse, which converts a number of minutes to a time.

```j
   to_minutes 1 30
90
   to_minutes^:_1 (135)
2 15
```

## 7. Bake a little longer

Define the dyad `bake_longer`, whose arguments are:

- `x`: a number of minutes;
- `y`: a time, as in the previous task.

It returns the time after adding the minutes.
This verb can have an explicit definition.

```j
   45 bake_longer 1 30
2 15
```
