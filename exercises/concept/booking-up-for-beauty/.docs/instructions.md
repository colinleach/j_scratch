# Instructions

In this exercise, you will work on the appointments of a beauty salon in New York, which opened on September 15, 2012.

An *appointment* is a list of five numbers: the year, the month, the day, the hour and the minute.
Hours are from 0 to 23, so there is no "am" or "pm".

The stub has two verbs that are ready to use:

- `day_name` returns the name of a day of the week, from `0` for Sunday to `6` for Saturday;
- `month_name` returns the name of a month, from `1` for January to `12` for December.

You do not need to understand how they work.

## 1. Read an appointment

The customers write the date in the way that is usual in the United States, with the month first.

Define the monad `schedule`.
Its argument `y` is a string in the form `MM/DD/YYYY hh:mm`, always with these 16 characters.
It returns the appointment, a list of five numbers.

```j
   schedule '07/25/2023 13:45'
2023 7 25 13 45
```

## 2. Check if an appointment has passed

Define the monad `has_passed`.
Its argument `y` is an appointment.
It returns `1` if the *day* of the appointment is before today, and `0` if it is today or later.
The time does not matter.

```j
   has_passed 1999 12 31 9 0
1
```

## 3. Check if an appointment is in the afternoon

Define the monad `is_afternoon`.
Its argument `y` is an appointment.
It returns `1` if the appointment is at 12:00 or later, but before 18:00, and `0` otherwise.

```j
   is_afternoon 2023 3 29 15 0
1
```

## 4. Check if the salon is open

The salon is closed on Sundays.

Define the monad `is_open`.
Its argument `y` is an appointment.
It returns `0` if the day of the appointment is a Sunday, and `1` otherwise.

```j
   is_open 2023 3 29 15 0
1
   is_open 2023 4 2 15 0
0
```

## 5. Postpone an appointment

Define the dyad `postpone`, whose arguments are:

- `x`: a number of days, a whole number;
- `y`: an appointment.

It returns a new appointment, which is this number of days later, at the same time.

```j
   7 postpone 2023 3 29 15 0
2023 4 5 15 0
```

## 6. Describe an appointment

Define the monad `describe`.
Its argument `y` is an appointment.
It returns a string with the day of the week, the date and the time.
The hour and the minute always have two digits.

```j
   describe 2023 3 29 9 5
You have an appointment on Wednesday, March 29, 2023 at 09:05
```

## 7. Find the anniversary

Every year on September 15, the salon has a party.

Define the monad `anniversary`.
Its argument `y` is always an empty list, and is not used.
It returns the date of the party in the *current* year, a list of three numbers.

This was the result in 2025:

```text
   anniversary ''
2025 9 15
```
