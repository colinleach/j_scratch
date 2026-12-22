# About

J has no separate type for strings.
A string is a list of characters, so the verbs for [lists][concept-lists] are also the verbs for strings.

## Writing strings

Strings are written between single quotes, and a quote inside the string is written twice:

```j
   'magic'
magic
   'it''s here'
it's here
```

There are no escape sequences such as `\n`.
A backslash in a string is just a backslash.
The standard library has names for the special characters, such as `LF` (line feed, which starts a new line), `CR` and `TAB`:

```j
   'first line' , LF , 'second line'
first line
second line
```

A longer text can go between `{{)n` and `}}`, each on a line of its own.
Every line of the text then ends with `LF`:

```j
poem=: {{)n
Roses are red,
it's not a haiku.
}}
```

Quotes are not doubled there.

## Characters and strings

One character in quotes is an atom, but two or more make a list:

```j
   # 'ab'
2
   'a' -: , 'a'
0
```

So `'a'` is not a string with one character: that is `, 'a'`.
The [Lists concept][concept-lists] explains this difference, which matters for [`-:` (match)][ref-dict-match] and for boxes.
It also matters for verbs that work item by item: `'a' = 'banana'` compares `'a'` with every character, but `(, 'a') = 'banana'` is a *length error*.

`''` is the empty string.
It also matches an empty list of numbers.

## Using the list verbs

```j
   word=: 'abracadabra'
   3 {. word
abr
   |. word
arbadacarba
   ('a' ~: word) # word
brcdbr
   +/ 'a' = word
5
   word i. 'c'
4
   'xyz' e. word
0 0 0
```

`|.` (reverse) is new here, and gives the items in the opposite order.
The [Ranges concept][concept-ranges] says more about it.

`,` joins strings, but only with other strings:

```j
   'chapter ' , 7
|domain error, executing dyad ,
|arguments are incompatible: character and numeric
|   'chapter '    ,7
```

The [Formatting concept][concept-formatting] turns numbers into strings.

If `{.` takes more characters than there are, it fills up with spaces, just as it fills a list of numbers with zeros.
That is an easy way to make strings equally long:

```j
   (8 {. 'magic') , '|'
magic   |
   '|' , _8 {. 'magic'
|   magic
```

## Comparing strings

`=` compares character by character, and needs strings of the same length.
Use `-:` to compare whole strings:

```j
   'cat' = 'cot'
1 0 1
   'cat' -: 'cot'
0
   'cat' -: 'cats'
0
```

`<` and `>` do not work on characters.
To put strings in order, use the verbs of the [Sorting concept][concept-sorting].

## The standard library

J's [standard library][web-stdlib] has more verbs for strings, which need no `require`:

| Verb               | Result                                          |
| ------------------ | ----------------------------------------------- |
| `toupper`          | capital letters                                 |
| `tolower`          | small letters                                   |
| `dlb`, `dtb`       | without the spaces at the start, or at the end  |
| `dltb`             | without the spaces at both ends                 |
| `deb`              | like `dltb`, and with single spaces inside      |
| `rplc`             | with one piece of text replaced by another      |

```j
   deb '  too   many    spaces '
too many spaces
```

These verbs remove only spaces, not tabs or line ends.

`rplc` takes the old and the new text on its right, with a `;` between them:

```j
   'one fish, two fish' rplc 'fish';'cat'
one cat, two cat
```

The [Boxes concept][concept-boxes] explains the `;`.

## Finding text

[`E.` (find)][ref-dict-find] marks each place where one string starts inside another:

```j
   'ab' E. 'abracadabra'
1 0 0 0 0 0 0 1 0 0 0
   +/ 'ab' E. 'abracadabra'
2
   I. 'ab' E. 'abracadabra'
0 7
```

For patterns, there are [regular expressions][concept-regular-expressions].

## Characters are bytes

Each item of a string is one byte.
A letter outside ASCII, such as `é`, takes two or more bytes, so the tally is not always the number of letters that you see:

```j
   # 'cafe'
4
   # 'café'
5
```

`toupper` and `tolower` change only the letters `a` to `z`.
The [Characters concept][concept-characters] shows how to work with other letters.

[concept-boxes]: https://exercism.org/tracks/j/concepts/boxes
[concept-characters]: https://exercism.org/tracks/j/concepts/characters
[concept-formatting]: https://exercism.org/tracks/j/concepts/formatting
[concept-lists]: https://exercism.org/tracks/j/concepts/lists
[concept-ranges]: https://exercism.org/tracks/j/concepts/ranges
[concept-regular-expressions]: https://exercism.org/tracks/j/concepts/regular-expressions
[concept-sorting]: https://exercism.org/tracks/j/concepts/sorting
[ref-dict-find]: https://www.jsoftware.com/help/dictionary/decapdot.htm
[ref-dict-match]: https://www.jsoftware.com/help/dictionary/d122.htm
[web-stdlib]: https://www.jsoftware.com/help/user/library.htm
