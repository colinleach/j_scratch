# Instructions

In this exercise, you will write verbs that analyze the production of an assembly line in a car factory.

The speed of the assembly line is a whole number from `0` (off) to `10` (maximum).
At the lowest speed, `1`, it makes `221` cars per hour.
At speed `4`, it makes 4 times as many, `4 * 221`, which is `884` cars per hour.

At higher speeds, some of the cars have faults, and cannot be sold.

## 1. Find the success rate

Define the monad `success_rate`.
Its argument `y` is the speed.
It returns the part of the cars that have no faults, as a number from 0 to 1:

| Speed    | Success rate |
| -------- | ------------ |
| 0        | 0            |
| 1 to 4   | 1            |
| 5 to 8   | 0.9          |
| 9        | 0.8          |
| 10       | 0.77         |

```j
   success_rate 10
0.77
```

## 2. Calculate the production per hour

Define the monad `production_rate`.
Its argument `y` is the speed.
It returns the number of cars without faults per hour.
This does not have to be a whole number.

```j
   production_rate 6
1193.4
```

## 3. Calculate the cars per minute

Define the monad `cars_per_minute`.
Its argument `y` is the speed.
It returns how many cars without faults are finished in one minute, as a whole number.
A car that is not complete does not count.

```j
   cars_per_minute 6
19
```

## 4. Keep the speed in its limits

Sometimes a worker types a speed that the assembly line cannot reach.

Define the monad `safe_speed`.
Its argument `y` is a whole number, which may be negative.
It returns `0` if the number is negative, `10` if it is greater than 10, and the number itself otherwise.

```j
   safe_speed 15
10
   safe_speed 7
7
```

## 5. Use the last reading

A sensor writes the speed into a list every few minutes.
The last item is the newest reading.
Some readings may be outside the limits, and then the nearest speed from 0 to 10 is the right one.

Define the monad `current_production`.
Its argument `y` is the list of readings, which may be empty.
It returns the production per hour for the newest reading, or `0` if there are no readings yet.

```j
   current_production 3 5 6
1193.4
   current_production ''
0
```
