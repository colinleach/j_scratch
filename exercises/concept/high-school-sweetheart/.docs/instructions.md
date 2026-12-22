# Instructions

In this exercise, you will help high school sweethearts to show their love on social media, with a heart that has their initials in it:

```text
❤ J.  +  M. ❤
```

Try to write the verbs in tasks 1 to 4 as *tacit* definitions, without `x` or `y`.
The stub has explicit definitions, because it has to raise an error, so replace the whole definition, from the name to the closing parenthesis.
The tests cannot see how a verb is written, so this is up to you.

## 1. Clean up the name

Define the monad `clean_name`.
Its argument `y` is a string with a name.
It returns the name with a space in the place of every hyphen, `-`, and without any spaces at the start and the end.

```j
   clean_name ' Jane-Ann '
Jane Ann
```

## 2. Get the first letter

Define the monad `first_letter`.
Its argument `y` is a string with a name, as in task 1.
It returns the first letter of the cleaned name, as a single character (an atom).

```j
   first_letter ' Jane'
J
```

## 3. Write an initial

Define the monad `initial`.
Its argument `y` is a string with a name, as in task 1.
It returns a string with the first letter as a capital letter, and a period.

```j
   initial 'robert'
R.
```

## 4. Show how well they fit

A website has calculated how well the two sweethearts fit together.

Define the monad `percentage`.
Its argument `y` is a number from 0 to 1.
It returns a string with the number as a percentage, rounded to a whole number, and with a `%` at the end.

```j
   percentage 0.874
87%
```

## 5. Put the initials into the heart

Define the dyad `couple`.
Its arguments `x` and `y` are strings with the names of the two sweethearts.
It returns a string: a heart, the first initial, a plus sign, the second initial, and another heart.
There is one space between a heart and an initial, and there are two spaces on each side of the plus sign.

This verb is easier to write as an explicit definition.

```j
   'Blake Miller' couple 'Riley Lewis'
❤ B.  +  R. ❤
```

You can copy the heart from the example.
