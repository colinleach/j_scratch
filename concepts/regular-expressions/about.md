# About

[Regular expressions][wiki-regex] are patterns for strings.
J uses the PCRE library, as PHP and R (with `perl = TRUE`) do, so patterns from other languages usually work without a change.

```j
   require 'regex'
```

The pattern is on the left, and the text on the right.

## The verbs

| Verb                       | Result                                          |
| -------------------------- | ----------------------------------------------- |
| `pattern rxin text`        | is there a match in the text?                   |
| `pattern rxeq text`        | does the pattern match the whole text?          |
| `pattern rxindex text`     | where the first match begins                    |
| `pattern rxfirst text`     | the first match                                 |
| `pattern rxall text`       | a list of boxes with all the matches            |
| `(pattern ; new) rxrplc text` | the text with every match replaced           |
| `pattern (u rxapply) text` | the text with `u` applied to every match        |
| `pattern rxmatch text`     | position and length of the first match, and of its groups |
| `pattern rxmatches text`   | the same for all the matches                    |

```j
   '\d+' rxindex 'from 10 to 25'
5
   '\d+' rxindex 'nothing'
7
   '\b[a-z]' (toupper rxapply) 'from here to there'
From Here To There
```

As with `i.` (index of), the length of the text means "not found".

## Patterns

The [PCRE documentation][web-pcre] has the full list, and [regex101][web-regex101] explains a pattern and shows what it matches.
These are the most common parts:

```j
   'colou?r' rxall 'color or colour'
┌─────┬──────┐
│color│colour│
└─────┴──────┘
   '\d{4}' rxall 'from 1999 to 2026'
┌────┬────┐
│1999│2026│
└────┴────┘
   'cat|dog' rxall 'a cat and a dog'
┌───┬───┐
│cat│dog│
└───┴───┘
   '\w+(\.\w+)+' rxfirst 'see www.jsoftware.com for more'
www.jsoftware.com
```

`*` and `+` take as much as they can.
With a `?` after them, they take as little as possible:

```j
   '<.+>' rxfirst '<b>bold</b>'
<b>bold</b>
   '<.+?>' rxfirst '<b>bold</b>'
<b>
```

In a J string, a `\` is an ordinary character, so there is no need to write it twice, as in Java.
Only a quote has to be doubled, as in every J string.

A pattern with a mistake is an error, and J shows where the problem is.

`^` and `$` also match at the beginning and the end of each line in a text with several lines, and `.` does not match a line feed.

## Groups

Parentheses make a *group*, and `rxmatch` finds it as well as the whole match.
Each row of the result has the position and the length of one part:

```j
   '(\w+), (\w+)' rxmatch 'smith, john'
0 11
0  5
7  4
```

`rxfrom` takes these parts out of the text, and gives a list of boxes:

```j
   ('(\w+), (\w+)' rxmatch 'smith, john') rxfrom 'smith, john'
┌───────────┬─────┬────┐
│smith, john│smith│john│
└───────────┴─────┴────┘
```

To get only one group with `rxfirst` or `rxall`, put its number next to the pattern.
It has to be a list, so a comma is needed for a single number:

```j
   ('(\w+), (\w+)' ; , 2) rxall 'smith, john and doe, jane'
┌────┬────┐
│john│jane│
└────┴────┘
```

In other languages, the new text can contain a group, such as `$1` or `\1`.
`rxrplc` cannot do that, so take the parts out, and put them together with `,`.

## Text that is not English

The patterns see whole characters, and not bytes, so accents and emojis are no problem.
Positions, as in `rxindex`, are still counted in bytes:

```j
   '^.$' rxeq 'é'
1
   # 'é'
2
   '[😀🎉]' rxall 'hi 😀 there 🎉'
┌──┬──┐
│😀│🎉│
└──┴──┘
```

But of the letters, `\w` matches only those of the English alphabet:

```j
   '\w+' rxfirst 'élan'
lan
```

`\p{L}` matches a letter of any language:

```j
   '\p{L}+' rxfirst 'élan'
élan
```

## When not to use them

Simple tasks often do not need a pattern:

- `E.`, from the [Strings concept][concept-strings], finds a fixed string in a text.
- `rplc`, from the same concept, replaces a fixed string.
- `;:` (words) splits a sentence, and `<;._1` cuts a string at a certain character, as in the [Cutting concept][concept-cutting].

Patterns are the better choice if the *form* of the text is known, but not the text itself.

[concept-cutting]: https://exercism.org/tracks/j/concepts/cutting
[concept-strings]: https://exercism.org/tracks/j/concepts/strings
[web-pcre]: https://www.pcre.org/current/doc/html/pcre2syntax.html
[web-regex101]: https://regex101.com/
[wiki-regex]: https://en.wikipedia.org/wiki/Regular_expression
