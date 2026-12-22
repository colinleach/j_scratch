# Instructions

Mary is a big fan of the TV series *Star Trek: The Next Generation*.
She often plays role-playing games with pen and paper, where she and her friends pretend to be the crew of the *Starship Enterprise*.
Mary's character is Captain Picard, so she has to keep the captain's log.
She loves the creative part of the game, but she does not like to think of random data.

Help Mary by writing some verbs that make random data for the captain's log.

The results are random, so your numbers will be different from those in the examples, which are therefore not shown as J code.

## 1. Find a random planet

The *Enterprise* meets many planets.
They belong to different classes, and Earth, for example, is a planet of class M.
All the possible classes are D, H, J, K, L, M, N, R, T and Y.

Define the monad `random_planet`.
Its argument `y` is always an empty list, and is not used.
It returns one of the classes, as a single character (an atom).

```text
   random_planet ''
K
```

## 2. Invent a registry number

The *Enterprise* is not the only starship, and each of them has a registry number, such as `NCC-1701`.
This is always `NCC-`, followed by a whole number from 1000 to 9999, with both of them included.

Define the monad `random_registry`.
Its argument `y` is always an empty list, and is not used.
It returns a random registry number, as a string.

```text
   random_registry ''
NCC-1947
```

## 3. Invent a stardate

Every entry in the log needs a *stardate*.
In the first season, the stardates are between 41000 and 42000, and they are not whole numbers.

Define the monad `random_stardate`.
Its argument `y` is always an empty list, and is not used.
It returns a random fraction from 41000 up to 42000.

```text
   random_stardate ''
41458.2
```

J shows only one decimal place here, but the number has many more.

## 4. Invent a rounded stardate

Some of Mary's friends do not like all these decimal places, so she wants stardates that have only one.
You could round the result of the last task, but there is an easier way.

Define the monad `rounded_stardate`.
Its argument `y` is always an empty list, and is not used.
It returns a random number from 41000 to 42000, with both of them included, and with one decimal place.
Each of these numbers must have the same chance.

```text
   rounded_stardate ''
41732.6
```

## 5. Choose some starships

In one version of the game, the crew meets other starships.
There is a list of them, but each game needs only a few.

Define the dyad `pick_starships`, whose arguments are:

- `x`: how many starships are needed, a whole number that is not larger than the length of `y`;
- `y`: a list of the numbers of the starships, which are all different.

It returns a list of `x` random numbers from `y`, without duplicates.

```text
   2 pick_starships 5011 1228 7039 3978 1476
1228 5011
```

## 6. Throw some dice

Of course, the game also needs dice, and not all of them have 6 sides.

Define the dyad `throw_dice`, whose arguments are:

- `x`: a list with the number of sides of each die;
- `y`: a number that is added to the result, because the player is good at something.

It returns a single number: the total of all the dice, plus `y`.
A die with 6 sides shows a number from 1 to 6.

```text
   6 6 20 throw_dice 2
19
```

Here, the dice could have shown 5, 1 and 11.
