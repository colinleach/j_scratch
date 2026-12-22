# Introduction

## Strings

A *string* in J is a list of characters.
It is written between single quotes:

```j
   word=: 'magic'
   word
magic
```

Double quotes do not work: `"` is something quite different in J.

To put a single quote inside a string, write it twice:

```j
   'it''s here'
it's here
```

### Strings are lists

Everything that you know about [lists][concept-lists] works on strings:

```j
   # word
5
   2 }. word
gic
   'a ' , word , ' trick'
a magic trick
```

`i.` (index of), from the [Filtering concept][concept-filtering], finds the first position of a character, and `=` compares the characters one by one:

```j
   word i. 'g'
2
   'a' = 'banana'
0 1 0 1 0 1
```

To ask whether two strings are the same, use `-:` (match):

```j
   word -: 'magic'
1
   word -: 'music hall'
0
```

`=` cannot do this: it gives a list, or a *length error* if the strings have different lengths.

A single character in quotes, such as `'a'`, is an atom.
Two or more characters make a list, and `''` is the empty string.

### Verbs for strings

These verbs come from J's standard library, and are ready to use:

| Verb      | Result                                                 |
| --------- | ------------------------------------------------------ |
| `toupper` | the string in capital letters                          |
| `tolower` | the string in small letters                            |
| `dltb`    | the string without the spaces at the start and the end |

```j
   toupper word
MAGIC
   dltb '   two  words '
two  words
```

`dltb` is short for "delete leading and trailing blanks".
