# Instructions

Once there was an eccentric programmer who lived in a strange house with barred windows.
One day, the programmer accepted a job from an online job board, to build a party robot.
The robot is supposed to greet people and to help them to their seats.

In this exercise, you will write the verbs that make the robot talk.

## 1. Welcome a guest

Define the monad `welcome`.
Its argument `y` is a string with the name of a guest.
It returns a string with a welcome message.

```j
   welcome 'Christiane'
Welcome to my party, Christiane!
```

## 2. Congratulate a guest

The programmer is a bit of a show-off, so the robot knows the birthday of every guest.

Define the dyad `happy_birthday`, whose arguments are:

- `x`: a string with the name of the guest;
- `y`: the age of the guest, a whole number.

It returns a string with a birthday message.

```j
   'Frank' happy_birthday 58
Happy birthday Frank! You are now 58 years old!
```

## 3. Write a table number

The tables have signs with three digits.

Define the monad `table_sign`.
Its argument `y` is a whole number from 1 to 999.
It returns a string with three characters, with zeros at the start if the number is smaller than 100.

```j
   table_sign 27
027
```

## 4. Write a distance

Define the monad `distance`.
Its argument `y` is a number of meters.
It returns a string with the number, rounded to one decimal, and the word `meters`.

```j
   distance 23.7834298
23.8 meters
```

## 5. Give directions

Define the dyad `directions`, whose arguments are:

- `x`: a string with the name of the guest;
- `y`: a list of two numbers, which are the number of the table and its distance in meters.

It returns a string with directions for the guest.

```j
   'Christiane' directions 27 23.7834298
Christiane, please go to table 027, exactly 23.8 meters from here.
```

## 6. Count the guests

The guests have told the robot how many people they will bring.
The robot has written down all the numbers in one string, with spaces between them.

Define the monad `count_guests`.
Its argument `y` is a string with at least one number.
It returns the total of the numbers, as an atom.
If something in the string is not a number, the robot ignores it.

```j
   count_guests '2 1 many 4 2'
9
```
