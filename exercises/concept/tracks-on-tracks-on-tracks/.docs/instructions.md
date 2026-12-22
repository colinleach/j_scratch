# Instructions

In this exercise, you will write code to keep track of the programming languages that you want to learn on Exercism.

The languages are a list of boxes, and each box holds the name of one language, as a string.
The names in this exercise always have at least two characters.

## 1. Write down the languages

You have a piece of paper with the languages that you want to learn: F#, Clojure and Haskell.

Define the noun `existing_list`.
It is a list of three boxes with these names, in this order.

```j
   existing_list
┌──┬───────┬───────┐
│F#│Clojure│Haskell│
└──┴───────┴───────┘
```

## 2. Read a list of languages

A friend sends you some names in one string, with spaces between them.
All of these names have only letters in them.

Define the monad `read_languages`.
Its argument `y` is a string with at least one name.
It returns a list of boxes with the names.

```j
   read_languages 'Elm Rust Nim'
┌───┬────┬───┐
│Elm│Rust│Nim│
└───┴────┴───┘
```

## 3. Add a language

New languages go to the front of the list.

Define the dyad `add_language`, whose arguments are:

- `x`: a string with the name of a language;
- `y`: a list of boxes with at least one language.

It returns the list with the new language at the front.

```j
   'TypeScript' add_language 'JavaScript' ; 'CoffeeScript'
┌──────────┬──────────┬────────────┐
│TypeScript│JavaScript│CoffeeScript│
└──────────┴──────────┴────────────┘
```

## 4. Find the next language

You will learn the languages in the order of the list, so the first one is next.

Define the monad `next_language`.
Its argument `y` is a list of boxes with at least one language.
It returns the name of the first language, as a string, and not in a box.

```j
   next_language 'Nim' ; 'Elm' ; 'Rust'
Nim
```

## 5. Look for a language

Define the dyad `has_language`, whose arguments are:

- `x`: a string with the name of a language;
- `y`: a list of boxes with languages.

It returns `1` if the language is in the list, and `0` otherwise, as an atom.

```j
   'Elm' has_language 'Nim' ; 'Elm' ; 'Rust'
1
```

## 6. Check if the list is exciting

You like all languages, but F# has a special place in your heart.
A list of languages is exciting if one of these is true:

- The first language is F#.
- The second language is F#, and there are two or three languages in the list.

Define the monad `is_exciting`.
Its argument `y` is a list of boxes with at least one language.
It returns `1` if the list is exciting, and `0` otherwise, as an atom.

```j
   is_exciting 'Nim' ; 'F#'
1
```

## 7. Order the stickers

You want to put the names of all the languages on your wall, with one sticker for each character.

Define the monad `count_stickers`.
Its argument `y` is a list of boxes with languages.
It returns the number of characters in all the names together, as an atom.

```j
   count_stickers 'Nim' ; 'Elm' ; 'Rust'
10
```
