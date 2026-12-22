# Introduction

## Regular Expressions

A *regular expression* is a pattern for strings, such as "three digits and then a dash".
Many languages have them, with nearly the same patterns.

In J, they come from a script in the standard library, so a solution that uses them starts with this line:

```j
require 'regex'
```

The pattern is always a string on the left, and the text to search is on the right.

### Patterns

| Pattern    | Matches                                    |
| ---------- | ------------------------------------------ |
| `cat`      | exactly these characters                   |
| `.`        | any character                              |
| `[aeiou]`  | one of these characters                    |
| `[a-z]`    | one character from `a` to `z`              |
| `\d`       | a digit                                    |
| `\w`       | a letter without an accent, a digit or `_` |
| `*`        | what is before it, any number of times     |
| `+`        | what is before it, at least once           |
| `?`        | what is before it, once or not at all      |
| `{3}`      | what is before it, exactly 3 times         |
| `(ab)+`    | a *group*, here `ab` at least once         |
| `cat\|dog` | either `cat` or `dog`                      |
| `^` and `$` | the beginning and the end of the text     |
| `\b`       | the beginning or the end of a word         |

Some characters have a meaning in a pattern, such as `.`, `+`, `(` and `)`.
Put a `\` in front of one of them to search for the character itself, as in `\.`.

If a pattern has a mistake, such as a missing `)`, the tests stop with an error, and there are no results for any task.
So try each pattern in a J session first, where J shows the place of the mistake with a `^`:

```j
   '(+34)' rxeq '(+34)'
|quantifier does not follow a repeatable item at offset 1
(+34)
 ^
: regerror
|   m     13!:8[12
```

If a pattern starts with `(?i)`, there is no difference between capital and small letters.

### Yes or no

`rxin` tells you whether the pattern is *somewhere in* the text.
`rxeq` tells you whether it matches the *whole* text:

```j
   '\d+' rxin 'room 101'
1
   '\d+' rxeq 'room 101'
0
   '\d+' rxeq '101'
1
```

### Getting the matches

`rxfirst` returns the first match as a string.
If there is no match, the string is empty.

```j
   '\d+' rxfirst 'from 10 to 25'
10
```

`rxall` returns all the matches.
They can have different lengths, so the result is a list of boxes:

```j
   '\d+' rxall 'from 10 to 25'
┌──┬──┐
│10│25│
└──┴──┘
   # '\d+' rxall 'no numbers'
0
```

If the pattern has a group, you still get the whole match, and not only the group:

```j
   '(ab)+' rxall 'ab abab'
┌──┬────┐
│ab│abab│
└──┴────┘
```

### Replacing

`rxrplc` replaces every match.
On its left are two boxes, with the pattern and the new text:

```j
   ('\d+' ; '?') rxrplc 'from 10 to 25'
from ? to ?
```
