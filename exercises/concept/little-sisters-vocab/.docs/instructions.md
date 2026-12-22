# Instructions

You are helping your younger sister with her English vocabulary homework, which she finds very boring.
Her class is learning to make new words by adding *prefixes* at the beginning, and *suffixes* at the end.

The words are given as a list of boxes, and each box holds one word, as a string.

## 1. Add a prefix

One of the most common prefixes in English is `un`, which means "not".

Define the monad `add_prefix_un`.
Its argument `y` is a list of boxes with words.
It returns a list of boxes with the same words, each with `un` in front.

```j
   add_prefix_un 'happy' ; 'manageable'
┌───────┬────────────┐
│unhappy│unmanageable│
└───────┴────────────┘
```

## 2. Count the letters

Define the monad `count_letters`.
Its argument `y` is a list of boxes with words.
It returns a list of numbers, without boxes: the length of each word.

```j
   count_letters 'happy' ; 'manageable'
5 10
```

## 3. Make a word group

The class learns other prefixes too, together with words that they go with.

Define the monad `make_word_group`.
Its argument `y` is a list of boxes, with a prefix in the first box, and one or more words in the others.
It returns a string: the prefix alone, followed by each word with its prefix.
Between them is ` :: `, with a space on both sides.

```j
   make_word_group 'en' ; 'close' ; 'joy' ; 'lighten'
en :: enclose :: enjoy :: enlighten
```

## 4. Remove a suffix

The suffix `ness` makes a noun out of an adjective, as in `sadness`.
Your sister has to find the adjectives.
If there is an `i` in front of the suffix, the adjective ends in `y`, as with `happiness` and `happy`.

Define the monad `remove_suffix_ness`.
Its argument `y` is a list of boxes with words that end in `ness`.
It returns a list of boxes with the adjectives.

```j
   remove_suffix_ness 'heaviness' ; 'sadness'
┌─────┬───┐
│heavy│sad│
└─────┴───┘
```

## 5. Make a verb

The suffix `en` can make an English verb out of an adjective, as in `darken`.

Define the dyad `make_verb`, whose arguments are:

- `x`: the index of an adjective in the sentence, which may be negative to count from the end;
- `y`: a string with a sentence.
  It has only letters and spaces, and a period at the end.
  The period is not part of the last word.

It returns a string, without a box: the adjective, with `en` at the end.

```j
   2 make_verb 'It got dark as the sun set.'
darken
   _1 make_verb 'I need to make that bright.'
brighten
```

## 6. Make many verbs

Your sister has a whole page of sentences.

Define the dyad `make_verbs`, whose arguments are:

- `x`: a list of indexes, one for each sentence;
- `y`: a list of boxes with sentences.

It returns a list of boxes with the verbs.

```j
   2 _1 make_verbs 'It got dark today.' ; 'Make that bright.'
┌──────┬────────┐
│darken│brighten│
└──────┴────────┘
```
