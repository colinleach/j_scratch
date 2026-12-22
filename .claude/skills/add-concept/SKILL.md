---
name: add-concept
description: Write the files for a new concept in the Exercism J track (about.md, introduction.md, links.json, .meta/config.json) and add it to the concepts list in config.json. Use when asked to add, draft or write up a concept, or to port a concept from another track.
---

# Add Concept

Full documentation is at <https://exercism.org/docs/building/tracks/concepts>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

A concept has no executable code, only snippets for illustration, so its files have the same layout in every track.

## Scope

Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
Its **Teaches** list sets the scope of `about.md`, and its **Prerequisites** say what the reader already knows.
If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before writing any files.

Each concept is practised by a single concept exercise, which should be easy for an experienced J programmer and challenging, but not too hard, for a learner.
If the **Teaches** list covers too many distinct primitives, forms of syntax or ideas for one exercise, stop and suggest splitting the concept into smaller ones before writing anything.

## Files to create

Under `concepts/<slug>/`:

- `about.md`: the full documentation of the concept, with plenty of links to further reading.
  The learner reads it after the exercise, as a lasting reference, so it covers the whole **Teaches** list, with nuances, edge cases and common pitfalls.
  This is the most important file.
- `introduction.md`: the learner reads it before and during the exercise, so keep it short: only what the exercise needs, without giving away the solution.
  It can start as a stub with only a `# Introduction` heading.
  Fill it in when the concept exercise is written, since the exercise's `.docs/introduction.md` is generated from it.
- `links.json`: an array of `{"url": ..., "description": ...}` objects.
- `.meta/config.json`: `authors` (GitHub usernames), `contributors` (may be empty) and `blurb` (at most 350 characters), in that order.
  `bin/configlet fmt` does not check concept configs, so nothing else will show a wrong order.

Then add an entry to `concepts[]` in the top-level `config.json`:

```json
{
  "uuid": "<from bin/configlet uuid>",
  "slug": "<slug>",
  "name": "<Title Case Name>"
}
```

Where `about.md` or `introduction.md` mentions another concept of this syllabus, as in "the Boxes concept", link it with a `concept-` label, following **Links between concepts** in `CLAUDE.md`.
In `introduction.md`, link only concepts up the prerequisite chain.
These links are the one exception to checking that every link loads: they stay broken until the track is published.

Never guess a documentation URL.
Check that every link in `about.md`, `introduction.md` and `links.json` loads, and that each anchor exists on its page.
Check each page's title as well as its status, since a wrong page can load without an error:

```sh
curl -sL -o /dev/null -w '%{http_code}\n' <url>
curl -sL <url> | tr '\n' ' ' | grep -io '<title>[^<]*</title>'
```

For an anchor, such as `.../page.html#section`, also check that the page has `id="section"`.

**The J wiki, `code.jsoftware.com`, which includes NuVoc, answers `curl` with a 403**, whether or not the page exists.
Do not try to get round that. Look for the page's exact URL and title with WebSearch, or in the wiki's links from another page that does load, and list the wiki links in the report as not checked, for the user to click.
The pages at `www.jsoftware.com/help/` can be checked as above.

NuVoc is the best reference for a single primitive; *Learning J* is easier for a learner on a topic, and *J for C Programmers* suits students who know a mainstream language.

Run every example, as described under **Checking examples** below, and fix any wrong result.
Finish with `bin/configlet lint`, then `git status` and `git diff` to check that only the concept's files and its `config.json` entry changed.
Report which checks ran and their results; if one could not run, say so.

## Next step

Offer to review the docs with the `review-concept-docs` skill.
Each concept is taught by exactly one concept exercise, so then offer to write its exercise with the `add-concept-exercise` skill.

## Sources

Never start from a blank sheet.
Find the same concept on other tracks with the `find-concept-exercises` skill, or with `grep -i '^<slug>' ../../exclones/concept_exercises.md`.
The source files are at `../../exclones/<track>/concepts/<slug>/`.

Look at Julia and R first for the shape of the docs: the user wrote most of those, so they show the house style.
The syllabi in `../d_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../free-pascal_scratch/` and `../fortran_scratch/` are in the same house style.
J's neighbours, Uiua and Futhark, have no syllabus, so for content Julia, R and Fortran are the closest, for operations on whole arrays.
*Learning J* covers almost every concept, in a good order for learners, and *J for C Programmers* covers the same ground for people who think in loops.
Never copy text from them: read, then write it afresh.

## Translating from another language

Adapted text will contain claims that are not true of J.

- Rewrite every snippet in idiomatic J, and check it as below.
  Do not translate a loop line by line: ask what the whole-array form is.
- Keep to J 9.7 and the libraries listed under **J** in `CLAUDE.md`.
- Drop sections about features J does not have, such as static types, named arguments or hash tables, rather than forcing an analogy.
- Read **Traps** in `CLAUDE.md`, which lists the differences that look small but change results: evaluation from right to left, `_3` for negative numbers, `%` and `|`, `=` and `-:`, atoms and one-item lists, `*.` and `+.` not short-circuiting, and what `if.` counts as true.
- Mathematical and programming words mean other things in J: a *verb* is a function, an *adverb* or *conjunction* is a higher-order function, and a *monad* is any verb with one argument.

### Checking examples

For every example in `about.md` and `introduction.md`:

1. Copy the input lines of the document's `j` blocks, in order, into a file in the scratchpad, without the results, and with any definitions the docs leave out.
   Definitions over several lines can be copied as they are.
2. Run it with `bin/run-j <file>`, which prints what a J session prints.
3. Compare the output with the results in the docs, including spaces, box-drawing characters and blank lines.
   Where the docs say that something is an error, check that it is, and quote the message as J gives it.
   Where they state a shape or a type, check it with `$` or `datatype`.
4. Assignments print nothing. Where the docs say what a name holds, add a line with only the name.
5. Look for unexpected silence too: a misspelled name in a definition gives no error until the verb is used.

## Common slips

Reviews of the concepts on the Free Pascal, Fortran, Scheme and Ballerina tracks found these again and again, so avoid them while writing:

1. **A kind of value used before it is taught.**
   Strings, booleans, lists, tables and boxes are the usual cases: they look familiar, but may not be up the concept's prerequisite chain.
   So are trains such as `+/ % #`, and a rank such as `"1`, which J programmers write without thinking.
   Check every example, and the exercise's data, against the chain; where a value cannot be avoided, say in one sentence what it is.
2. **Comparisons with other languages.**
   Name the languages, such as "Python and JavaScript", rather than "most languages", and check each claim for each language named.
   Check each language separately: J's `|` takes the sign of the divisor, so `2 | _7` is `1`, like `-7 % 2` in Python, but in Java and JavaScript that is `-1`.
   The order of the arguments differs too: `2 | _7` has the divisor first.
3. **"Later", "comes later" or "a later concept".**
   Name the concept and link it, and check that its docs really cover the thing promised.
   If no concept covers it, say so (for example, "which this syllabus does not cover").
4. **A mention of another concept without a link**, such as "as in the Boxes concept", in concept docs or in an exercise's `hints.md`.
