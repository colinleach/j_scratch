# Instructions

In this exercise, you will play with a remote-controlled car.

A new car has a full battery, which is 100%.
Each time you drive it, it covers a certain distance in meters, and the battery loses some percent.
This depends on the car, so every car has a *speed* and a *battery drain*.

The stub already has the beginning and the end of the class `car`.
Write tasks 1 to 5 between `coclass 'car'` and `cocurrent 'base'`, and task 6 after them.

## 1. Build a car

Define the monad `create`.
Its argument `y` is a list of two numbers: the speed and the battery drain.
It gives the new car these four values:

- `speed`: the speed;
- `battery_drain`: the battery drain;
- `battery`: `100`;
- `distance`: `0`.

What it returns does not matter.

```j
   car=: 5 2 conew 'car'
   speed__car
5
   battery__car
100
```

## 2. Drive the car

Define the monad `drive`.
Its argument `y` is always an empty list, and is not used.

It adds the speed to the distance, and takes the battery drain away from the battery.
If the battery has less left than the battery drain, the car does not move, and nothing changes.

What it returns does not matter, so this example does not show it.

```text
   car=: 5 2 conew 'car'
   drive__car ''
   distance__car
5
   battery__car
98
```

## 3. Show the distance

The car has a display.

Define the monad `display_distance`.
Its argument `y` is always an empty list, and is not used.
It returns a string with the distance that the car has driven.

```j
   car=: 5 2 conew 'car'
   display_distance__car ''
Driven 0 meters
```

## 4. Show the battery

Define the monad `display_battery`.
Its argument `y` is always an empty list, and is not used.
It returns a string with the charge of the battery.

```j
   car=: 5 2 conew 'car'
   display_battery__car ''
Battery at 100%
```

## 5. Check a race track

Define the monad `can_finish`.
Its argument `y` is the length of a race track in meters.
It returns `1` if the car can drive this far from now on, with what is left in its battery, and `0` otherwise.
The car itself does not change.

```j
   car=: 5 2 conew 'car'
   can_finish__car 100
1
   can_finish__car 300
0
```

## 6. Make a test drive

This verb does not belong to the class, but to the locale `base`.

Define the monad `test_drive`.
Its argument `y` is a list with the speed and the battery drain of a car.

It builds a new car, drives it once, and returns the string that shows its distance.
At the end, it destroys the car, so that no object is left over.

```j
   test_drive 5 2
Driven 5 meters
```
