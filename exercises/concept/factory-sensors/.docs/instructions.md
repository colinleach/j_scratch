# Instructions

Elena is the new quality manager of a newspaper factory.
She has found out that technicians do a lot of checks by hand, and she asks you to write some code that watches the machines.

Some tests expect an error of a certain kind, which is named in the line above the test.
If such a test stops at `assert 0`, your verb did not raise an error.

## 1. Check the humidity

A sensor measures the humidity of the production room, in percent.

Define the monad `humidity_check`.
Its argument `y` is the humidity, a number.

- If it is higher than 70, raise a *domain error*.
- Otherwise, return the string `humidity level check passed`.

You can choose the message of the error.

```j
   humidity_check 60
humidity level check passed
```

## 2. Check the temperature

Another sensor measures the temperature of a machine, in degrees Celsius.
The machine is too hot if this is higher than 500.
The sensor often breaks, and then it gives an empty list instead of a number.

Define the monad `temperature_check`.
Its argument `y` is what the sensor gives: a number (an atom), or an empty list.

- If the sensor is broken, raise a *value error*.
- If the machine is too hot, raise a *domain error*.
- Otherwise, return the string `temperature check passed`.

You can choose the messages of the errors.

```j
   temperature_check 500
temperature check passed
```

## 3. Report the humidity

An error stops everything, but Elena wants to see a report.

Define the monad `humidity_report`.
Its argument `y` is the humidity, as in task 1.
It returns the string from `humidity_check`, or `humidity level check failed` if this verb raises an error.

```j
   humidity_report 60
humidity level check passed
   humidity_report 82
humidity level check failed
```

## 4. Report the temperature

The technicians need to know what is wrong with a machine.

Define the monad `temperature_report`.
Its argument `y` is what the sensor gives, as in task 2.
It returns one of these strings:

- the string from `temperature_check`, if there is no error;
- `sensor is broken`, if that verb raises a value error;
- `overheating detected`, if that verb raises a domain error.

```j
   temperature_report 450
temperature check passed
   temperature_report ''
sensor is broken
   temperature_report 521
overheating detected
```

## 5. Watch the machine

Elena wants one verb for everything, which stops the factory if necessary.

Define the dyad `machine_monitor`, whose arguments are:

- `x`: the humidity;
- `y`: what the temperature sensor gives.

If one of the checks from tasks 1 and 2 raises an error, or both, raise a *limit error*, whatever the first error was.
Otherwise, return the string `all checks passed`.

```j
   42 machine_monitor 450
all checks passed
```
