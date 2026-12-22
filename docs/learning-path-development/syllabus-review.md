# Syllabus review, 2026-12-22

## 1. Method

- **Scope**: the whole syllabus at commit `320d660`, with a clean working tree: 41 concepts with an exercise, and 2 that are docs only.
  Practice exercises were left out.
- **Reviewers**: nine student reviewers and one structure reviewer, each a fresh agent, working from a snapshot without the design notes.
  A student reviewer knew only the concepts up each exercise's prerequisite chain, and attempted the exercise before opening its exemplar.
- **Limits**: the reviewers already know J, so "solved on the first run" means that nothing in the material blocks a solution, not that a beginner would pass at once.
  The structure reviewer read `STATUS.md` before reaching the rule against it, and says so; findings that `STATUS.md` already lists are marked *(known)*.
- **Checking**: every Must Fix below was confirmed by the coordinating session, by running the code or searching the docs.
  None was dropped.
  Suggestions and Nits are as reported; about 15 of their claims about J were spot-checked, and all of those held.

| Batch | Concepts |
| ----- | -------- |
| 1 | `basics`, `lists`, `booleans`, `numbers`, `comparison` |
| 2 | `insert-and-scan`, `filtering`, `strings`, `ranges`, `amend` |
| 3 | `sorting`, `tables`, `outer-product`, `rank`, `infixes` |
| 4 | `characters`, `formatting`, `boxes`, `sets`, `each` |
| 5 | `cutting`, `key`, `composition`, `trains`, `under` |
| 6 | `power`, `agenda`, `modifiers`, `conditionals`, `select-case` |
| 7 | `loops`, `recursion`, `errors`, `objects`, `rational-numbers` |
| 8 | `complex-numbers`, `bitwise-operations`, `matrix-algebra`, `randomness` |
| 9 | `regular-expressions`, `dates-times`, `polynomials`, `folds` |

## 2. Summary

The syllabus is in good shape, and close to ready.
The reviewers solved 36 of the 41 exercises on the first run, and the other 5 on the second (`exercism-matrix`, `squeaky-clean`, `tracks-on-tracks-on-tracks`, `little-sisters-vocab` and `booking-up-for-beauty`).
Every exemplar passes, every stub loads and fails test by test, and every code example that the reviewers ran gives the output shown.

There are 18 Must Fix findings.
Most are single sentences of prose that are untrue; one is a test that cannot catch its mistake, and three are in the track files or the links between concepts.

What blocks a launch is mostly outside the concepts: the single test command in the docs does not work, 11 exercises have no icon, the `status` fields still hide the syllabus, and nothing links to `polynomials` or `folds`.

Three changes to early introductions would settle many of the findings at once: teach `=.` in `basics`, `-` (negate) in `numbers`, and `{` with a list of indexes in `lists`.

## 3. Must Fix

| # | File | Problem | Fix | Confirmed by |
| - | ---- | ------- | --- | ------------ |
| 1 | `concepts/booleans/about.md:56` | Says that "not" in Python applies only to what is next to it. In Python, `not 1 == 2` is `not (1 == 2)`. | "In Python and JavaScript, "not" comes before "and", and "and" comes before "or"." | Running it in Python |
| 2 | `concepts/insert-and-scan/about.md:131` | Says that `-/\` becomes slow. | Say that a verb of your own is slow, since J has fast code only for common verbs. | 0.0008 s for `-/\` on 1,000,000 items; 0.33 s for a user-defined verb on 3,000 |
| 3 | `concepts/strings/about.md:51` | Says that an atom against a list of one item matters only for `-:` and boxes. | Add verbs that work item by item. | `(, 'a') = 'banana'` is a *length error* |
| 4 | `exercises/concept/larrys-winning-checker/.docs/hints.md:34`, `.meta/exemplar.ijs:28` | Task 6 needs `,` (ravel) on a table, which no introduction in the chain teaches. | Teach it in `concepts/tables/introduction.md`, and name it in the hint. | Searching the introductions of the chain |
| 5 | `concepts/boxes/introduction.md:94`, `about.md:114` | Says that a forgotten `<` gives no error. | That is true of `e.` and `i.`; `=` usually gives a *length error*. | `animals = 'horse'` |
| 6 | `concepts/each/introduction.md:26`, `about.md:28` | Says that `each` and `every` need spaces around them. | They need a space only next to another name. | `\|.each animals` and `#every animals` work |
| 7 | `concepts/trains/about.md:70` | Says that `~` lets a hook save the `]`. The example `(+/ %~ ])` is a fork, and still has the `]`. | Say that the plain hook `(% +/)` saves it, and drop or separate the `~` example. | Reading and running the examples |
| 8 | `concepts/agenda/introduction.md:31` | "As with `^:`" relies on `power`, which is on another branch. | "The parentheses around `3` keep the two numbers apart, since `0 3` would be a list." Then regenerate. | Reading; the chain has no `power` |
| 9 | `concepts/modifiers/introduction.md:39` | Says that `u` or `m` makes an adverb, but the next example has `m` and is a conjunction. | Add "With `v` or `n` in it, `{{ }}` defines a conjunction." | Reading; `between` is defined there |
| 10 | `concepts/select-case/introduction.md:75-92` | Does not warn that `case. 4 6 9 11 do.` never matches a single number. Only `about.md:33` does, and the failure is silent. | Add the warning after the example. | Running such a `case.` |
| 11 | `exercises/concept/problematic-probabilities/test.ijs:115-121` | 'every digit is right' cannot fail for its target mistake, converting too late. | Use 20 sides and 25 dice: `335544320000000000000000000000000`. | `x: 6 ^ 30` is exact; `x: 20 ^ 25` ends in `30399297484750848` |
| 12 | `concepts/matrix-algebra/introduction.md:101` | Says that `%.` raises an error if the determinant is `0`. | "Usually"; for some larger matrices, the result is full of `_.` instead. Mention it in `about.md:115` too. | `%. 1 + i. 3 3` gives a table of `_.`, with no error |
| 13 | `concepts/regular-expressions/introduction.md:33`, `exercises/concept/regular-chatbot/.docs/hints.md:5` | An invalid pattern in one verb loses the results of every task, and the message does not mention the pattern. Nothing warns the student. | Add the warning, with J's message from a session, and "try each pattern in a J session first". Record it in `STATUS.md` as a test runner problem. | Leaving one `\(` unescaped in the exemplar: 0 of 0 tests |
| 14 | `concepts/dates-times/about.md:61` | Says that `getdate '07/25/2026'` is July 25. | It gives an empty list. | Running it |
| 15 | `concepts/dates-times/about.md:100` | Says that `tsdiff` counts every month as 30 days. | A month is 1/12 of a year, and each other day 1/365. | Reading the definition of `tsdiff`; `2026 3 1 tsdiff 2026 2 1` is `0.0833333` |
| 16 | `exercises/shared/.docs/tests.md:14`, `docs/TESTS.md:14` and `:47` | The single test command gives `value error: unittest`. | Add `"load 'general/unittest'"` before the `echo`. | Running both forms on `lasagna` |
| 17 | `exercises/shared/.docs/tests.md:17-32` *(known)* | Says that only the first test is enabled, which is untrue of concept exercises. | Say that this applies to practice exercises. | No concept `test.ijs` has `_ignore` |
| 18 | `polynomials` and `folds` | No doc links to either of them, so students will not find them. | Link `folds` from the `about.md` of `insert-and-scan`, `loops` and `power`; link `polynomials` from `complex-numbers`, `matrix-algebra` and `outer-product`. | Searching all docs |

## 4. Themes

### `=.` is used where it has not been taught

The introductions of `amend`, `conditionals`, `loops` and `objects` use `=.`, but most branches have none of them.
The exemplars of `secrets`, `regular-chatbot` and `booking-up-for-beauty` use it without having it in their chain, and every test shows `expected=.`.
Several reviewers reached for it and had to do without.
`=:` works in its place, so nobody is stopped.
The roadmap places `=.` in `amend` and `conditionals`, and notes that they are on different branches.
**Fix**: move a short section on local names into the `basics` introduction.

### Facts that an exercise needs are only in an `about.md`

| Fact | Where it is now | Needed by | Better place |
| ---- | --------------- | --------- | ------------ |
| `-` with one argument (negate) | `numbers` about | `secrets`, `tide-watch`, `coordinate-transformation` tests | `numbers` introduction |
| `{` with a list of indexes | `lists` about, `ranges` | `magician-in-training`, `captains-log`, `ordering-ordeal` | `lists` introduction |
| On the left, a verb takes only the nearest value | `basics` about | every exercise | `basics` introduction |
| An empty test counts as true | `conditionals` about | `factory-sensors`, `cars-assemble` | `conditionals` introduction |
| `,` (ravel) on a table | `tables` about, `outer-product` | `larrys-winning-checker` | `tables` introduction |
| `\|.` (reverse) *(known)* | `strings` about, `ranges` | the introductions of `boxes`, `each` and `under` | `lists` introduction, or name it in words |
| `, < 'cat'` is a list of one box | not shown | tests of `boxes`, `sets` and `each` | `boxes` introduction |
| `*.` always calculates both sides | `booleans` about | `tracks-on-tracks-on-tracks`, task 6 | hint 6 of the exercise |
| `e` notation, as in `1e_16` | `numbers` about | `tracking-turntable` | `complex-numbers` introduction |

### Mistakes that fail silently, or lose every result

A failed `assert` does not show the actual value, which was decided so that the test code stays readable.
The docs therefore have to say what a mistake looks like, and often they give only the correct form.

- **These lose every test result**, because the file does not load, or the runner fails:
  - an invalid regular expression (Must Fix 13);
  - `dltb @: '- '&charsub` without parentheses, in `composition`;
  - `_x` for "minus `x`", in `secrets`.
- **These give no error**, only a wrong answer or a verb on the screen:
  - `3 <= 5`, which is `0`, and `3 >= 5`, which is `1`;
  - `double^:3 5`, `to_minutes^:_1 120` and `12 between 20 15`;
  - `7 i. queue`, with the arguments swapped;
  - `case.` without `;` (Must Fix 10);
  - a missing `[:` in a train;
  - `animals -. 'cat'` and `'un' ,&.> words`, without the box.

**Fix**: one line and one example of the symptom in each introduction.

### False claims are in prose, not in examples

Every example reproduces, but the untrue statements are nearly all sentences without an example beside them.
Other claims made only in prose deserve the same check.

### Unexplained notation in the tests

Students see the test code when a test fails.
These appear without a comment: `0 $ a:` (`ozans-playlist`, `top-scorers`; `''` works as well), `1p1` (`pipers-pie`), `conl 1` (`jedliks-toys`), `%:` (`lucas-numbers`), `(- <.@(0.5&+))` (`captains-log`), and `_expect` with `assert 0` (`factory-sensors`).

### Unlinked concepts in `about.md` files

Boxes is used without a link in `loops`, `recursion`, `errors`, `objects`, `modifiers` and `trains`.
Tables is used without one in `formatting`, `sets` and `dates-times`, and Loops in `recursion` and `objects`.

### Spelling

The track uses American spelling, except for "neighbours" (`infixes`, `characters`, `tide-watch` hints), "colour" (`regular-expressions` about) and "labelling" (`chessboard`).

## 5. Findings by concept

Must Fix findings are in section 3, by number.
"Introduction" and "about" are the concept's files; "instructions", "hints" and "tests" are the exercise's.

### `basics` / `lasagna`

**Ready, with minor fixes.** One run. The order of topics is easy to follow, and "double border" prepares for task 4.

- **Suggestion**, introduction line 46: add the missing half from about line 113, "On the left, a verb takes only the nearest value."
- **Suggestion**, introduction line 151: say what `=.` and `assert` do in the tests.
- **Suggestion**, about lines 204 and 230: a call with two arguments to a `monad define` gives *no dyadic valence*, which is not covered; the sentence at line 204 describes a rarer case.
- **Suggestion**: add a line about trying a verb in a session when a test fails.
- **Nit**, introduction line 29: lower-case names are a convention of this track, not a rule of J.
- **Nit**, introduction line 5: a line that defines a name shows no answer.

### `lists` / `elyses-enchantments`

**Ready, with minor fixes.** One run. Tasks 1 to 7 build confidence, and task 8 is a good step up.

- **Suggestion**, introduction lines 103-109: "Short lists" has no code. Show `, 7` and `# ''`, and say that `{. 7 8` is an atom but `1 {. 7 8` is a list.
- **Suggestion**: add `{` with a list of indexes (section 4).
- **Nit**, introduction line 58: say that one symbol can stand for one verb with one argument, and another with two.

### `booleans` / `annalyns-infiltration`

**Minor fixes** (Must Fix 1). One run. The introduction has exactly what the exercise needs.

- **Nit**, about line 113: `+. 1` gives two numbers, not "a number".
- **Nit**, instructions line 108: "Use only the verbs from this concept" cannot be checked; say "Try it with only ...".

### `numbers` / `currency-exchange`

**Ready, with minor fixes.** One run. The order of the arguments of `|` and `%` is the main trap, and the docs warn about it.

- **Suggestion**, introduction: teach `-` (negate), and say that `_x` is not the negative of `x` (section 4).
- **Suggestion**, introduction lines 23-31: task 5 needs the remainder of a fraction; add `2 | 7.5`, which is `1.5`.
- **Suggestion**, introduction line 66: show a user-defined verb working on a list, which is the point of task 7.
- **Suggestion**, about line 74: for negative numbers, `<.` rounds down, while C and Java round towards zero.
- **Nit**, introduction line 34: "Here they have one argument" hints at another meaning without explaining it.

### `comparison` / `meltdown-mitigation`

**Ready, with minor fixes.** One run. It brings `booleans` and `numbers` together well.

- **Suggestion**, introduction line 15: say that `<=` and `>=` give no error but a wrong answer.
- **Suggestion**, introduction: tasks 3 and 4 compare exactly at the limits, which works only because comparisons are tolerant; say so.
- **Nit**, about line 29: only `<:` and `>:` give a number if the left argument is forgotten; `< 5` gives a box.

### `insert-and-scan` / `bird-watcher`

**Minor fixes** (Must Fix 2). One run.

- **Suggestion**, introduction lines 70-78: `\` is shown only with `+/`, but task 8 needs another verb. Add "Like `/`, it works with other verbs too."
- **Nit**, introduction lines 68-70: connect "scan" with "prefix".

### `filtering` / `elyses-analytic-enchantments`

**Ready.** One run.

- **Suggestion**, introduction lines 56-62: warn that `7 i. queue`, with the arguments swapped, is not an error.
- **Suggestion**, introduction line 25: without the parentheses, you get a *length error*; say so.
- **Nit**, tests: "may be empty" is tested only for tasks 1 and 2.
- **Nit**, introduction line 29: the tally is mentioned but not shown.

### `strings` / `log-levels`

**Minor fixes** (Must Fix 3). One run.

- **Suggestion**, introduction line 43: say why `=` does not do: it gives a list, or a *length error*.
- **Suggestion**, introduction line 34: write "`i.` (index of), from the Filtering concept".

### `ranges` / `chessboard`

**Ready.** One run. Task 5 is the hardest, and easier once `ranks_between` is reused.

- **Suggestion**, introduction lines 54-62: remind students how to go from a character to its index.
- **Nit**, tests: no `files` test uses the documented limit, 26.

### `amend` / `magician-in-training`

**Minor fixes.** One run. Task 4 is the best puzzle.

- **Suggestion**, introduction lines 52-90: local names and unpacking take almost half the page; move `=.` to `basics` (section 4).
- **Suggestion**, introduction line 22: name the *rank error* that missing parentheses give.
- **Nit**: the introduction and about write calculated indexes in two different ways.
- **Nit**, about lines 127 and 153: link "string" to the Strings concept.

### `sorting` / `ordering-ordeal`

**Ready, with minor fixes.** One run. Task 5, the grade of a grade, is the real puzzle.

- **Suggestion**, hints line 29: "You can search in the list" needs `i. # y`, from another branch; keep only the grade.
- **Suggestion**, about line 102: explain `|.` (reverse).
- **Suggestion**, introduction: `~` is taught in no introduction, though `/:~`, `#/.~` and `=/~` all use it; add two lines here.
- **Nit**, about line 45: name `|` with one argument (magnitude).
- **Nit**, about line 155: `$` is used before the text says where tables come from.
- **Nit**, introduction line 37: say that `{` also accepts a list of indexes.

### `tables` / `exercism-matrix`

**Minor fixes.** Two runs: `y * +/ y` in task 5 is the obvious attempt, and a *length error*.

- **Suggestion**, introduction line 101: explain how a list and a table combine, and that `$` can make a table of the list. For a square table, the mistake is silent.
- **Suggestion**, tests line 107: add a square case with different column totals, such as `2 2 $ 1 1 1 0`.
- **Suggestion**, introduction: teach `,` (ravel) (Must Fix 4).
- **Nit**, instructions line 27: "tasks 2 to 6" should be "2 to 7".
- **Nit**, introduction line 33: show `{` with several indexes, for several rows.

### `outer-product` / `boutique-suggestions`

**Ready.** One run. The best fit of docs and exercise in its batch.

- **Nit**, introduction lines 57-63: task 4 needs `-.` on a whole mask; one example is enough.
- **Nit**, introduction line 50: name `,` (ravel).

### `rank` / `larrys-winning-checker`

**Needs one fix** (Must Fix 4). One run. Tasks 7 and 8 are satisfying.

- **Nit**, introduction lines 58-59: the warning about `"1 2 3` has no example, and belongs in about.

### `infixes` / `tide-watch`

**Minor fixes.** One run.

- **Suggestion**, exemplar lines 8 and 28: uses `-` (negate), which has not been taught (section 4).
- **Suggestion**, introduction line 79: for an incomplete block, `]\` shows padding with zeros, which seems to contradict "it is shorter"; bring the sentence from about line 101 forward.
- **Suggestion**, about line 54: `(1 , 2 ~:/\ list) # list` gives the same result without `~` and `{`.
- **Nit**: mixed spelling (section 4).

### `characters` / `squeaky-clean`

**Minor fixes.** Two runs: `0 , }: y = '-'` fails task 4 for the empty string.

- **Suggestion**, about line 123: `1 , }: ' ' = text` has the same bug; use `}: 1 , ' ' = text`.
- **Suggestion**, introduction lines 59-72: show how to move a mask by one place.

### `formatting` / `party-robot`

**Ready, with small improvements.** One run.

- **Suggestion**, introduction lines 49-57: `{.` with a negative number is new here; say so.
- **Suggestion**, about line 81: explain `rplc`, and link Boxes for `;`.
- **Suggestion**, about lines 17, 21 and 60-67: link Tables, or use a list.
- **Nit**, about line 24: "6 significant digits" is not true of whole numbers.
- **Nit**, introduction line 61: name `".` (numbers).

### `boxes` / `tracks-on-tracks-on-tracks`

**Minor fixes** (Must Fix 5). Two runs: `1 { y` in task 6 is an index error for a list with one language, since `*.` calculates both sides.

- **Suggestion**, introduction line 8: `;` does not box a right argument that is boxed already.
- **Suggestion**, introduction lines 20-27: show `, < 'cat'`, a list of one box.
- **Suggestion**, introduction line 29: warn that `;:` keeps punctuation, as in `bright.`.
- **Suggestion**, hints lines 32-35: say that both sides of `*.` are always calculated.
- **Nit**, about lines 90, 124 and 125: link Sorting, Strings and Cutting.

### `sets` / `ozans-playlist`

**Ready.** One run. The best match of introduction and exercise in its batch.

- **Suggestion**, introduction lines 34-46: warn that `animals -. 'cat'` removes nothing, without an error.
- **Suggestion**, tests 14, 17 and 21: use `''` instead of `0 $ a:`.
- **Nit**, about line 30: link Tables.

### `each` / `little-sisters-vocab`

**Minor fixes** (Must Fix 6). Two runs: `;:` kept the period in task 5, and the message was only `assertion failure`.

- **Suggestion**, introduction lines 60-67: show what a forgotten box does in `'un' ,&.> words`.
- **Suggestion**, hints line 11: "Under" is a concept on another branch; say that `&.>` works with two arguments.
- **Suggestion**, introduction lines 69-77: task 6 needs a list of numbers, one for each box; show one.
- **Suggestion**, instructions lines 72-73: say that the period is not part of a word.
- **Nit**, test 12: every word there ends in "ness", so its name says nothing.
- **Nit**, introduction line 14: a section has the same name as the concept.

### `cutting` / `phone-number-analysis`

**Ready.** One run.

- **Suggestion**, introduction lines 44-45: show `LF` with `;._2`, which task 7 needs.
- **Suggestion**, about line 87: explain `]`.
- **Nit**, about lines 62-65 and 84: link the concepts that teach `deb` and `-.` (less).

### `key` / `top-scorers`

**Minor fixes.** One run. Task 7, a chain of `,&.>`, is the hardest, and practises `each` more than `key`.

- **Suggestion**, test 10: "every player has one goal" is wrong, since Mario has two; say "at least one".
- **Suggestion**, instructions line 26: "tally" already means `#`; use another word.
- **Suggestion**, instructions line 48: say that the list may be empty.
- **Nit**, test 11: use `''` instead of `0 $ a:`.
- **Nit**, introduction line 8: say that `/.` is an adverb.

### `composition` / `high-school-sweetheart`

**Minor fixes.** One run.

- **Suggestion, important**, introduction line 79: show the error for missing parentheses, and say that it loses every result (section 4).
- **Suggestion**, exemplar: `0&":` is taught only in the `formatting` about; use `0j0&":`.
- **Suggestion**, about line 75: "outside a definition" should be "in an ordinary sentence, without the parentheses".
- **Nit**, about line 52: name `*:` (square).

### `trains` / `joiners-journey`

**Minor fixes** (Must Fix 7). One run. Some examples are close to the answers, which suits a hard topic.

- **Suggestion**, introduction lines 83-94: warn that leaving out `[:` makes a hook, with an example.
- **Suggestion**, about lines 47 and 159: link Boxes and Key, or remove the examples.

### `under` / `kitchen-calculator`

**Minor fixes.** One run. The most satisfying exercise of its batch.

- **Suggestion**, instructions line 16: "tasks 1 to 6" should be "1 to 5", since task 6 gives its own inverse.
- **Suggestion**, introduction line 61: write "`|.` (reverse)" *(known)*.
- **Suggestion**, introduction line 18: say that `to_minutes^:_1 120` just shows a verb.
- **Nit**: `to_minutes` means different things in the introduction and in task 6.

### `power` / `lucas-numbers`

**Ready.** One run. Task 3 is the hard one.

- **Suggestion**, introduction lines 79-91: with a list of times, a state that is a list gives a table; say so, here or in hint 3.
- **Suggestion**, introduction line 18: say what `double^:3 5` shows.
- **Nit**, introduction line 65: `_` alone is infinity.
- **Nit**, tests 17 and 18: explain `%:` in a comment.

### `agenda` / `calculator-conundrum`

**Minor fixes** (Must Fix 8). One run.

- **Suggestion**, introduction lines 81-95: say that a constant verb works with two arguments too, as tasks 4 and 6 need.
- **Suggestion**, introduction line 17: explain "boxes", or say that J draws a frame.
- **Nit**, introduction line 38: say whether the parentheses around the whole agenda are needed (they are not).
- **Nit**, about lines 14 and 91: use `#` instead of `$`, and explain the hook in the tacit factorial or link Trains.
- **Nit**, exemplar lines 15, 25 and 34: the spacing around `@.` varies.

### `modifiers` / `coordinate-transformation`

**Minor fixes** (Must Fix 9). One run. `zoom` is a satisfying finish.

- **Suggestion**, introduction line 77: say that `12 between 20 15` shows a verb, with no error.
- **Suggestion**, test 11: use verbs that have been taught instead of `-` and `-:` with one argument.
- **Suggestion**, about lines 55-76: link Each and Boxes.
- **Nit**, about lines 88 and 126: use `(1&+)` instead of `>:`, and make clear that other arguments work but are not remembered.

### `conditionals` / `cars-assemble`

**Ready.** One run. A clear, well-paced introduction.

- **Suggestion**, introduction lines 112-128: add that an empty test counts as true.
- **Suggestion**, about line 110: `{. ''` is a space, not `0`.
- **Nit**, introduction line 29: the last sentence run does not count the tests.

### `select-case` / `blackjack`

**Minor fixes** (Must Fix 10). One run. Task 4 can be done without `select.`.

- **Suggestion**, instructions lines 55-66: ask for `select.` if that is the aim.
- **Nit**, introduction line 54: "Put it last", rather than "It has to be the last one".
- **Nit**, introduction line 71: "no useful result" is vague.

### `loops` / `interest-is-interesting`

**Ready.** One run.

- **Suggestion**, introduction lines 63-64: show `_index` in code, since task 6 needs it.
- **Suggestion**, about lines 53-67: link and explain boxes.
- **Nit**, about line 94: name `i.` with two arguments (index of).

### `recursion` / `pipers-pie`

**Ready.** One run.

- **Suggestion**, about lines 61-68: put the tacit factorial into words, or leave it to Agenda.
- **Nit**: link Boxes and Loops in about; move `sum_of_parts` below `pie_part` in the exemplar; explain `1p1` in the tests.

### `errors` / `factory-sensors`

**Minor fixes.** One run.

- **Suggestion**, hints lines 16-17: explain why the broken sensor comes first, and that `#` of an atom is `1`.
- **Suggestion**, instructions: "If a test fails with `assert 0`, your verb did not raise an error."
- **Suggestion**, introduction lines 43-46 and 64-69: mention J's extra line, `Press ENTER to inspect`.
- **Suggestion**, about lines 28-33: explain and link boxes.
- **Nit**, about lines 117-120: show what `careful` raises.

### `objects` / `jedliks-toys`

**Ready.** One run. The `counter` class is an excellent model.

- **Suggestion**, introduction lines 48-56: say what `clicks` itself shows.
- **Suggestion**, about lines 66 and 99-107: link Boxes and Loops.
- **Nit**, instructions line 26: the object `car` has the same name as its class.
- **Nit**, tests line 223: explain `conl 1`.

### `rational-numbers` / `problematic-probabilities`

**Minor fixes** (Must Fix 11). One run.

- **Suggestion**, tests: `x: x % y` passes every test of the first tasks; add `1234567 % 7654321`.
- **Suggestion**, introduction lines 60-61: use the same pair, since the present example shows no difference.
- **Suggestion**, introduction: show `datatype`, and that `x:` is not the argument `x`.
- **Suggestion**, tests lines 123-129: 'the number is exact' fails for a *rational* number, which the hint also calls exact.
- **Nit**, introduction line 58: one exact side is enough only if the other is a whole number.

### `complex-numbers` / `tracking-turntable`

**Minor fixes.** One run.

- **Suggestion**, introduction lines 95-102: explain `3.67394e_16`.
- **Suggestion**, instructions line 84: say that `x` can be negative.
- **Suggestion**, tests: add the three untested examples from the instructions.
- **Nit**, introduction lines 46 and 67: simpler wording, and an example of an angle.

### `bitwise-operations` / `secrets`

**Minor fixes.** One run.

- **Suggestion, important**, introduction lines 83-96: show `(- places) shift 20`, and warn about `_x`, which loses every result.
- **Suggestion**, exemplar lines 39-41: uses `=.` (section 4).
- **Suggestion**, introduction line 63: the mask is not always the second number; it is `x` in the exercise.
- **Nit**, introduction lines 29 and 58: "combines", not "compares"; label the row `exclusive or`.

### `matrix-algebra` / `robot-revolution`

**Needs one correction** (Must Fix 12). One run.

- **Suggestion**, introduction lines 78-79: say more simply what `y %. m` finds, and that `y` can be a table.
- **Suggestion**, introduction line 61: explain `=/~`.
- **Suggestion**, introduction line 22: without the space before `.`, there is often a wrong result, and no error.
- **Nit**, about lines 4 and 50: wording.

### `randomness` / `captains-log`

**Minor fixes.** One run.

- **Suggestion, important**, introduction lines 76-77: show `2 0 { colors`, since task 5 needs it (section 4).
- **Suggestion**, tests lines 63 and 71: replace the tacit rounding with a named helper.
- **Suggestion**, instructions line 48: say that 42000 is not included.
- **Nit**, tests line 106, instructions line 10 and about line 84: an unused name, a remark about the Markdown, and an unexplained `]`.

### `regular-expressions` / `regular-chatbot`

**Needs work** (Must Fix 13). One run. The teaching is good.

- **Suggestion**, tests lines 163-193: add a website with a digit and a capital letter.
- **Suggestion**, introduction line 28: show that `rxall` returns the whole match, not the group.
- **Suggestion**, exemplar, `greet`: uses `=.` (section 4).
- **Nit**: `^` also matches at the beginning of a line; positions are in bytes; `\w` also matches digits and `_`; link Strings for `E.` and `rplc`; "also the spaces" in the instructions; `require` is laid out as session input.

### `dates-times` / `booking-up-for-beauty`

**Needs work in the about file** (Must Fix 14 and 15). Two runs: `0 ". '13:45'` is `0`, not two numbers.

- **Suggestion**, about lines 28 and 64-80: dates before 1800 are silently wrong; `weekday 1776 7 4` is `3`, but it was a Thursday.
- **Suggestion**, hints lines 11-12: say that the hour and the minute have to be read separately.
- **Suggestion**, stub and instructions line 8: say that `day_name` and `month_name`, which use boxes, need not be understood.
- **Suggestion**, exemplar and hints line 34: use `=.` (section 4).
- **Nit**, introduction line 78, tests lines 131-161, and about lines 8 and 34: name the *length error*, test a negative number of days, and link Sorting and Tables.

### `polynomials` (docs only)

**Minor fixes** (Must Fix 18). Accurate, short and readable; it fits after `boxes`.

- **Suggestion**, introduction lines 28-39: show how to get the roots out of the box.
- **Suggestion**, about lines 83 and 115-119: explain the tolerance of `=` more simply, and name `/.` (oblique).
- **Nit**, introduction line 57: `_5 + 2x` mixes J's notation with school notation.

### `folds` (docs only)

**Minor fixes** (Must Fix 18). A good explanation of a hard topic; it fits after `loops` and `composition`.

- **Suggestion**, introduction lines 45-62: if `_2 Z:` stops the fold at the first item, there is an error, *no result*.
- **Suggestion**, introduction lines 6-8 and 22: say which concepts to read first, and explain "conjunction" and `]`.
- **Nit**, introduction line 43: explain the last character of `F..`.

## 6. Structure and readiness

### Order

The order is sensible for a newcomer from Python, JavaScript or Java: lists first, control flow late, and explicit code before tacit code.
All of these are Suggestions.
The prerequisites that they question are the ones agreed in the roadmap, so changing them is the maintainer's decision.

- `loops` needs only `conditionals`, so a student can reach it before the array verbs that make most loops unnecessary.
  Add `insert-and-scan` or `ranges` as a prerequisite.
- `recursion` has `ranges` as a prerequisite, but only its about file uses it.
- `complex-numbers` opens right after `numbers`, although it needs radians, polar form and rotation.
  Consider `comparison` as a prerequisite.
- `matrix-algebra` uses `=/~`; consider `outer-product` as a prerequisite, or explain it there.

### Difficulty

It rises steadily up to `strings`, and then varies by branch.
The hardest for their place are `exercism-matrix` (task 5), `kitchen-calculator` (tasks 6 and 7), `top-scorers` (task 7), `joiners-journey` (task 4) and `tracking-turntable`.
None is too easy to keep.

### Track files

- **Suggestion**: `docs/ABOUT.md:5` calls adverbs and conjunctions monads or dyads; only verbs are.
- **Suggestion**: `docs/LEARNING.md` does not mention the syllabus.
- **Suggestion**: `bin/check-prerequisites` has no pattern for `boxes`, `conditionals` or `=.`, which is why it reports no warnings about `=.`.
- **Nit**: `docs/LEARNING.md:15-16` has an ungrammatical sentence.
- **Nit**: `README.md` says that the track is not launched, while `config.json` has `active: true`.

### Before a launch

1. Fix the test command and the text about skipped tests (Must Fix 16 and 17).
2. Set `icon` for the 11 exercises whose own icon answers 403:

   | Exercise | Icon that exists |
   | -------- | ---------------- |
   | `currency-exchange` | `hyperia-forex` |
   | `high-school-sweetheart` | `high-school-sweethearts` |
   | `little-sisters-vocab` | `two-fer` |
   | `meltdown-mitigation` | `circular-buffer` |
   | `ordering-ordeal` | `two-product-production-decision` or `sorting-room` |
   | `pipers-pie` | `kitchen-calculator` |
   | `problematic-probabilities` | `die` |
   | `robot-revolution` | `recycling-robot` or `party-robot` |
   | `top-scorers` | `football-match-reports` |
   | `lucas-numbers` | none found; choose one |
   | `tide-watch` | needs a new one *(known)* |

   Check that each picture suits its story: only the addresses were tested.
3. Change the 41 exercises from `wip`, and set `status.concept_exercises` to `true`.
4. Give the 51 practice exercises `practices` and `prerequisites` *(known)*.
5. Link `polynomials` and `folds` (Must Fix 18).

Good to have, but not blocking: `task_id` in the test runner *(known)*, practice stubs that load *(known)*, and a check by hand of the J wiki links *(known)*.

**Recommendation**: not ready to publish yet, but close.

### A crash in J

One reviewer found that `6!:2 'r=: {{ y }}"0 i. 100'` crashes J itself with a segmentation fault, and this was reproduced in the test runner's image.
No student doc uses such a sentence, but it could be reported to the J forum.

## 7. Checks

| Check | Result |
| ----- | ------ |
| `review_tool.py verify`: exemplars and stubs of the 41 exercises, in the test runner's image | 0 exercises with problems |
| Every `j` example in the introductions, abouts and instructions | the output matches, apart from J's extra line `Press ENTER to inspect` after three errors, and one value that the `jedliks-toys` instructions leave out on purpose |
| `bin/configlet lint` | passed |
| `bin/configlet generate` | every introduction is up to date |
| `bin/configlet fmt` | every exercise config is formatted |
| `bin/check-prerequisites` | 0 errors, 0 warnings |
| External links | those on `jsoftware.com` that were tried answer 200 |
| **Not checked**: links to `code.jsoftware.com` | 403 for scripts |
| **Not checked fully**: links to Wikipedia | some answered 429 for scripts |
| **Not checked**: `concept-` links to `exercism.org` | broken until the track is published |

## 8. Decisions

On 2026-12-22, the user asked for all the findings to be applied, and they were, with these exceptions.
The text above describes the syllabus as it was before that, so its line numbers no longer fit.

Not done, since they belong to a launch or need the maintainer:

- changing the exercises from `wip`, and `status.concept_exercises`;
- `practices` and `prerequisites` for the 51 practice exercises;
- the practice stubs that raise an error when they are loaded, and `task_id` in the test runner, which is another repository;
- a new icon for `tide-watch`, which needs a public issue in `exercism/website-icons`;
- `README.md` against `active: true`, since it is not clear which is right;
- the J wiki links, which have to be checked by hand;
- the crash in J, which was not reported.

Done in another way:

- `blackjack` task 4 still does not ask for `select.`, since the earlier tasks practise it, and `if.` suits the ranges there.
- `matrix-algebra` explains `=/~` itself, instead of requiring `outer-product`.
- `loops` requires `ranges`, rather than only `insert-and-scan`.
- `lucas-numbers` uses the icon `fibonacci-iterator`.
