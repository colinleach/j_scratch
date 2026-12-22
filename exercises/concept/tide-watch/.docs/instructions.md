# Instructions

Marisol looks after a small harbor.
Boats can only come in when the water is deep enough, so she measures the water level several times a day.

The readings are a list of whole numbers, in centimeters, with the oldest reading first.
In every task, this list is the argument `y`.

## 1. Find the changes

Define the monad `changes`.
Its argument `y` is a list with at least two readings.
It returns a list with the change from each reading to the next one.
A change is positive if the water has risen, and negative if it has fallen.

```j
   changes 120 150 145 145 180
30 _5 0 35
```

## 2. See when the water rises

Define the monad `is_rising`.
Its argument `y` is a list with at least two readings.
It returns a list with `1` for each change in which the water has risen, and `0` for each other one.

```j
   is_rising 120 150 145 145 180
1 0 0 1
```

## 3. Smooth the readings

Waves make the readings jump up and down.
An average over several readings is more useful.

Define the dyad `moving_average`, whose arguments are:

- `x`: the number of readings for each average;
- `y`: a list with at least `x` readings.

It returns a list with the average of the first `x` readings, then of the `x` readings that start at the second one, and so on.

```j
   2 moving_average 120 150 145 145 180
135 147.5 145 162.5
```

## 4. Find the safe depth

A boat stays in the harbor for several readings, and the water has to be deep enough all the time.

Define the dyad `safe_depth`, whose arguments are:

- `x`: the number of readings during which the boat stays;
- `y`: a list with at least `x` readings.

It returns a list with the lowest level during each possible stay: from the first reading, from the second one, and so on.

```j
   3 safe_depth 120 150 145 145 180
120 145 145
```

## 5. Report the days

Define the dyad `daily_high`, whose arguments are:

- `x`: the number of readings in a day;
- `y`: a list of readings, which starts with the first reading of a day.

It returns a list with the highest level of each day.
The last day may not be complete yet.

```j
   3 daily_high 120 150 145 145 180 170 160
150 180 160
```

## 6. Count the high tides

There is a high tide when a reading is higher than the one before it and higher than the one after it.
The first and the last reading are never counted.

Define the monad `count_high_tides`.
Its argument `y` is a list with at least three readings.
It returns the number of high tides, as an atom.

```j
   count_high_tides 120 150 145 145 180 170 160
2
```
