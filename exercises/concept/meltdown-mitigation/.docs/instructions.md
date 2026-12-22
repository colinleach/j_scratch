# Instructions

In this exercise, you will develop a simple control system for a nuclear reactor.

To produce power, a reactor has to be in a state called *criticality*.
Below criticality, the reactor produces too little power and can be damaged.
Above it, the reactor can overload, and that ends in a meltdown.
Your code will help the operators to keep the reactor in a safe state.

Wherever a result is true or false, return `1` or `0`.

## 1. Check for overheating

A reactor is too hot at 800 kelvin or more.

Define the monad `is_too_hot`.
Its argument `y` is either a single temperature, or a list of temperatures from several sensors.
It returns `1` or `0` for each temperature: an atom for a single temperature, and a list for a list.

```j
   is_too_hot 800
1
   is_too_hot 750 820 799
0 1 0
```

## 2. Check for criticality

A reactor is *balanced in criticality* if all three of these conditions are true:

- The temperature is less than 800 kelvin.
- The number of neutrons emitted per second is greater than 500.
- The temperature multiplied by the number of neutrons is less than 500000.

Define the dyad `is_criticality_balanced`, whose arguments are:

- `x`: the temperature;
- `y`: the number of neutrons emitted per second.

It returns `1` if the reactor is balanced, and `0` otherwise.

```j
   750 is_criticality_balanced 600
1
```

## 3. Check the power output

The output of the reactor is normal if it is at most 10 percent below or 10 percent above the target.
Both limits, 90 percent and 110 percent of the target, are still normal.

Define the dyad `is_output_normal`, whose arguments are:

- `x`: the target;
- `y`: the output.

It returns `1` if the output is normal, and `0` otherwise.

```j
   1000 is_output_normal 1100
1
```

## 4. Find the status code

The control room shows the output as a status code:

| Code | Meaning                                    |
| ---- | ------------------------------------------ |
| `0`  | low: below 90 percent of the target        |
| `1`  | normal: from 90 to 110 percent             |
| `2`  | danger: above 110 percent of the target    |

Define the dyad `status_code`, whose arguments are the target `x` and the output `y`, as in the previous task.
It returns the code, as a number.

```j
   1000 status_code 1200
2
```

## 5. Find the readings that changed

Define the dyad `changed_readings`.
Its arguments are two lists of the same length: `x` has the previous readings of the sensors, and `y` the new ones.
It returns a list with `1` for each reading that has changed, and `0` for each one that has not.

```j
   700 710 705 changed_readings 700 715 705
0 1 0
```

## 6. Compare two sets of readings

The reactor has a second control room, which should receive the same readings.
If the connection is bad, some readings are wrong or missing.

Define the dyad `readings_match`.
Its arguments are two lists of readings, `x` and `y`, which may have different lengths.
It returns a single `1` if the two lists are the same, and a single `0` otherwise.

```j
   700 715 705 readings_match 700 715
0
```
