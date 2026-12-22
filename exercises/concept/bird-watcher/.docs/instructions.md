# Instructions

You are an avid bird watcher, and you keep track of how many birds visit your garden.

The counts are in a list with one number for each day.
The first item is the count of the oldest day, and the last item is the count of today.
In every task, this list is the argument `y`, and it has at least one item.

## 1. Find the total number of birds

Define the monad `total_count`.
It returns the total number of birds, as an atom.

```j
   total_count 2 5 0 7 4 1
19
```

## 2. Find the total for the first days

Define the dyad `count_for_first_days`.
Its left argument `x` is a number of days, not more than the length of the list `y`.
It returns the number of birds in the first `x` days, as an atom.

```j
   4 count_for_first_days 2 5 0 7 4 1
14
```

## 3. Find the count of the busiest day

Define the monad `highest_count`.
It returns the largest number of birds in one day, as an atom.

```j
   highest_count 2 5 0 7 4 1
7
```

## 4. Check if there was a day without birds

Define the monad `has_day_without_birds`.
It returns `1` if there was at least one day with no birds at all, and `0` otherwise.

```j
   has_day_without_birds 2 5 0 7 4 1
1
```

## 5. Count the busy days

A busy day is a day with five or more birds.

Define the monad `busy_days`.
It returns the number of busy days, as an atom.

```j
   busy_days 2 5 0 7 4 1
2
```

## 6. Check if every day was busy

Define the monad `always_busy`.
It returns `1` if every day was a busy day, and `0` otherwise.

```j
   always_busy 2 5 0 7 4 1
0
```

## 7. Keep a running total

Define the monad `running_total`.
It returns a list of the same length as `y`.
Each item is the total number of birds from the first day up to that day.

```j
   running_total 2 5 0 7 4 1
2 7 7 14 18 19
```

## 8. Follow the record

Your record is the largest number of birds that you have seen in one day so far.

Define the monad `record_so_far`.
It returns a list of the same length as `y`.
Each item is the record after that day.

```j
   record_so_far 2 5 0 7 4 1
2 5 5 7 7 7
```
