# Instructions

In this exercise, you will write verbs that analyze phone numbers.

A phone number is a string of the form `NNN-NNN-NNNN`, where `N` is a digit, such as `212-515-9876`.
It has three parts: the area code, the exchange code, and the line number.

## 1. Split a phone number

Define the monad `split_number`.
Its argument `y` is a phone number.
It returns a list of three boxes with the parts, as strings.

```j
   split_number '631-555-1234'
┌───┬───┬────┐
│631│555│1234│
└───┴───┴────┘
```

## 2. Keep only the digits

Define the monad `digits_only`.
Its argument `y` is a phone number.
It returns a string with the digits, without the hyphens.

```j
   digits_only '631-555-1234'
6315551234
```

## 3. Detect numbers from New York

Define the monad `is_new_york`.
Its argument `y` is a phone number.
It returns `1` if the area code is `212`, and `0` otherwise, as an atom.

```j
   is_new_york '631-555-1234'
0
```

## 4. Detect fake numbers

Phone numbers in films often have the exchange code `555`, since nobody has such a number.

Define the monad `is_fake`.
Its argument `y` is a phone number.
It returns `1` if the exchange code is `555`, and `0` otherwise, as an atom.

```j
   is_fake '631-555-1234'
1
```

## 5. Analyze a phone number

Define the monad `analyze`.
Its argument `y` is a phone number.
It returns a list of three boxes:

- `1` if the number is from New York, and `0` otherwise;
- `1` if the number is fake, and `0` otherwise;
- the line number, as a string.

```j
   analyze '631-555-1234'
┌─┬─┬────┐
│0│1│1234│
└─┴─┴────┘
```

## 6. Check the length of the parts

Sometimes a digit gets lost.

Define the monad `has_valid_lengths`.
Its argument `y` is a string with digits and hyphens, which may have any number of parts.
It returns `1` if there are exactly three parts, with 3, 3 and 4 characters, and `0` otherwise, as an atom.

```j
   has_valid_lengths '631-555-1234'
1
   has_valid_lengths '631-55-1234'
0
```

## 7. Count the fake numbers in a file

Define the monad `count_fakes`.
Its argument `y` is a string with the text of a file.
Every line has one phone number, and every line ends with the line feed character, `LF`.
There is at least one line.

It returns the number of fake phone numbers in the file, as an atom.

```j
   count_fakes '631-555-1234' , LF , '212-515-9876' , LF
1
```
