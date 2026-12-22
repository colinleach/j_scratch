# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.
Every argument and every result is a single whole number.

## 1. Define the expected oven time in minutes

Define `expected_minutes_in_oven`: how many minutes the lasagna should be in the oven.
It is a noun, not a verb.

According to the cooking book, that is 40 minutes.

```j
   expected_minutes_in_oven
40
```

## 2. Calculate the remaining oven time in minutes

Define the monad `remaining_minutes_in_oven`.
Its argument `y` is the number of minutes the lasagna has already been in the oven.
It returns how many more minutes the lasagna needs.

```j
   remaining_minutes_in_oven 30
10
```

## 3. Calculate the preparation time in minutes

Define the monad `preparation_time_in_minutes`.
Its argument `y` is the number of layers in the lasagna.
It returns how many minutes it takes to prepare them, where each layer takes 2 minutes.

```j
   preparation_time_in_minutes 2
4
```

## 4. Calculate the total working time in minutes

Define the dyad `total_time_in_minutes`, whose arguments are:

- `x`, on the left: the number of layers in the lasagna;
- `y`, on the right: the number of minutes the lasagna has been in the oven.

It returns the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```j
   3 total_time_in_minutes 20
26
```
