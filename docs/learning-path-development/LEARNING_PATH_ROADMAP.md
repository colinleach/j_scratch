# J Track Learning Path Roadmap

This document is the plan for the J track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
  The **Prerequisites** lines list only the direct ones.
- **J 9.7 and the runner's libraries**: everything must run in the test runner's Docker image, which has no network and few addons.
- **Arrays come first**: lists follow `basics` directly, and `if.` and loops come late, so that students learn to work on whole arrays before they can reach for a loop.
- **Explicit before tacit**: verbs are written with `monad define`, `dyad define` or `{{ }}` until `composition` introduces tacit definitions, and forks and hooks come only in `trains`.
  Exemplars before that use no trains.
- **Few symbols at a time**: each concept introduces a handful of primitives, always named in words as well.
  Where a primitive means different things with one argument and two, the docs teach only the meaning that is needed, and say that there is another.
- **Reuse existing Exercism stories** where they fit, Julia and R first, and invent new ones only where none does.
- **Stubs load**: every name the tests use is defined in the stub, so that a student can do the tasks one at a time.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **Size and order (decided, 2026-12-22)**: 41 concepts with an exercise and 2 that are docs only, with tacit J written before control flow.
  The two branches do not depend on each other, so students can take either first.
- **A new story for `infixes` (decided, 2026-12-22)**: *Tide Watch*, since no existing story fits.
- **Left out**: static types, records, dictionaries and pattern matching, which J does not have; sparse arrays, file input and output, and graphics.

Memoisation (`M.`) and gerunds beyond `@.` are covered only in the docs of a related concept.
Choices to make while writing one exercise are in that concept's **Note**.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Naming values with `=:`, `+`, `-` and `*`, evaluation from right to left without precedence, nouns and verbs, defining a verb with `monad define` or `dyad define` ended by `)`, `{{ }}` as the short form, `=.` for local names, `y` and `x`, a monad as a verb with one argument and a dyad as a verb with two, `NB.` comments, and `snake_case` names.
  It also says what `13!:8` in the stub means: only that the verb is not written yet.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple verbs.
- **Note**: The expected oven time is a noun, whose stub is a wrong placeholder value.
  Say that a J monad has nothing to do with Haskell's.

### `lists` ✅

- **Prerequisites**: `basics`
- **Teaches**: List literals such as `1 2 3`, an atom against a list, `#` (tally), `{` (from) with indexes that start at 0 and negative ones that count from the end, a list of indexes, `{.` and `}.` (head and behead; take and drop), `{:` and `}:` (tail and curtail), and `,` (append).
  Also `, 7` (ravel) for a list of one item and `''` for an empty one, which the tests use.
  `about.md` also covers the index error and overtaking.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `r/elyses-enchantments`): look up, add and remove cards in a stack.
- **Note**: Exchanging a card is left out: it needs `amend`.
  Removing the card at a given position is built from take, drop and append.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: True and false as the numbers `1` and `0`, `*.` (and), `+.` (or), `-.` (not), both arguments always being evaluated, and parentheses with right-to-left evaluation.
  `about.md` also covers `*:` (not-and), `+:` (not-or) and `~:` as exclusive or.
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible.
- **Note**: The tasks with three and four flags are split into steps with two, since `lists` is not a prerequisite.
  A last task, "exactly one kidnapper is awake", needs all three verbs.

### `numbers` ✅

- **Prerequisites**: `lists`
- **Teaches**: Integers and floating-point numbers, `_3` for a negative number, `-` with one argument (negate), `%` (divide), `|` (residue) with the divisor on the left, `<.` (floor) and `>.` (ceiling), `^` (power), `_` for infinity, and arithmetic on whole lists: list with atom, and list with list of the same length.
  `about.md` also covers monadic `%`, `|` and `*:`, the length error, division by zero, overflow into floating point, and six-digit display.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The last Julia task, with four arguments, is split into `add_fee` and `plan_trip`, which works on two lists.

### `comparison` ✅

- **Prerequisites**: `booleans`, `numbers`
- **Teaches**: `=` and `~:` (equal and not equal), `<`, `>`, `<:` and `>:`, comparison item by item giving a list of `0` and `1`, `-:` (match) for whole values, and arithmetic with the results.
  `about.md` also covers tolerant comparison, and `<:` and `>:` with one argument (decrement and increment).
- **Concept Exercise**: *Meltdown Mitigation* (`meltdown-mitigation`, existing story, from `python/meltdown-mitigation`): check whether a reactor is in a safe state.
- **Note**: The Python tasks that choose strings by band became a status code from `0` to `2`, and checks on lists of readings.

### `insert-and-scan` ✅

- **Prerequisites**: `comparison`
- **Teaches**: Adverbs, as symbols that modify a verb; `/` (insert) as in `+/`, `*/`, `*./` and `+./`; `<.` and `>.` with two arguments (lesser and larger) for `<./` and `>./`; `\` (prefix) as in `+/\` for running totals; and counting with `+/` on a comparison.
  `about.md` also covers `\.` (suffix), insert on an empty list, and why `-/` gives an alternating sum.
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `r/bird-watcher`): total and query daily bird counts, with a running total.
- **Note**: Leave out sorting the day names, which needs `sorting` and strings.

### `filtering` ✅

- **Prerequisites**: `insert-and-scan`
- **Teaches**: `#` (copy) with a list of `0` and `1`, `e.` (member), `i.` (index of), its result when nothing is found, `I.` (indices), and an empty list.
  `about.md` also covers `#` with counts greater than 1, `i:` (last index) and `*@#`-style tests for emptiness.
- **Concept Exercise**: *Elyse's Analytic Enchantments* (`elyses-analytic-enchantments`, existing story, from `r/elyses-analytic-enchantments`): search a stack of cards, and pick out the ones wanted.
- **Note**: A card that is not found gives the length of the stack, as `i.` does, and not `_1`.

### `strings` ✅

- **Prerequisites**: `filtering`
- **Teaches**: Strings as lists of characters, quotes and `''`, an atom `'a'` against a list `'ab'`, the list verbs on strings, `-:` for comparing strings, and the library verbs `toupper`, `tolower`, `dltb` and `rplc`.
  `about.md` also covers `LF`, `{{)n ... }}` for longer text, `E.` (find), and strings being bytes.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`): extract the level and message from log lines, and reformat them.
- **Note**: The level is found with `i.` and take or drop.
  `rplc` takes a boxed pair, which `boxes` teaches later: show it as a fixed pattern in `about.md` only.

### `ranges` ✅

- **Prerequisites**: `strings`
- **Teaches**: `i.` with one argument (integers), arithmetic on the result to change its start and step, `|.` (reverse), a negative argument to `i.`, and using a range to index a string.
  `about.md` also covers `i:` (steps) and `|.` with two arguments (rotate).
- **Concept Exercise**: *Chessboard* (`chessboard`, existing story, from `julia/chessboard`): define the ranks and files of a chessboard.

### `amend` ✅

- **Prerequisites**: `filtering`
- **Teaches**: `}` (amend) as in `9 (1}) list`, amending several positions at once, the original list being unchanged, and unpacking a list of arguments with `'position card'=. x`.
  `about.md` also covers in-place amendment, `list=: ...`, and amending with a mask.
- **Concept Exercise**: *Magician in Training* (`magician-in-training`, existing story, from `elm/magician-in-training`): change, add and remove cards in a deck.
- **Note**: This is where students first pack several arguments into one: `x` holds the position and the new card.

### `sorting` ✅

- **Prerequisites**: `strings`
- **Teaches**: `/:~` and `\:~` (sort up and down), `/:` and `\:` with one argument (grade), and with two (sort one list by another), and using a grade as indexes.
  `about.md` also covers ties keeping their order, `~` (reflex and passive), and sorting tables by row.
- **Concept Exercise**: *Ordering Ordeal* (`ordering-ordeal`, existing story, from `julia/ordering-ordeal`): sort orders by quantity, and customers to match.
- **Note**: Customers are single characters in a string, since boxes are not a prerequisite.
  The in-place sort becomes two verbs: one gives the sorted list, the other the permutation.

### `tables` ✅

- **Prerequisites**: `ranges`
- **Teaches**: `$` (shape and reshape), tables of numbers and of characters, `i. 2 3`, `|:` (transpose), `,.` (stitch), `,` for adding rows, `|.` on rows, `+/` adding down the columns, `{` for a row, how a list and a table combine, and `,` (ravel).
  `about.md` also covers `,:` (laminate), arrays of three or more dimensions, and tables padding short rows.
- **Concept Exercise**: *Exercism Matrix* (`exercism-matrix`, existing story, from `julia/exercism-matrix`): build, transform and draw a pixel logo.
- **Note**: Drawing the logo indexes a two-character string with the table.
  `|."1` needs `rank`, so flip left to right only through `|:`, if at all.

### `outer-product` ✅

- **Prerequisites**: `tables`
- **Teaches**: `/` with two arguments (table), as in `1 2 */ 3 4`, with `+`, `=` and `<:`, reading the shape of the result, and counting or totalling over the table.
  `about.md` also covers `/~` for a table of a list with itself, and why `,/` and verbs of your own need `"0`.
- **Concept Exercise**: *Boutique Suggestions* (`boutique-suggestions`, existing story, from `julia/boutique-suggestions`): price every combination of tops and bottoms, and find the affordable ones.
- **Note**: The Julia version uses dictionaries; here the clothes are lists of prices and of colors as single characters.

### `rank` ✅

- **Prerequisites**: `tables`
- **Teaches**: The rank of a verb, cells, `"` as in `+/"1` and `|."1`, `"0` for atoms, different ranks for the two arguments as in `,"0 1`, and why some verbs already work item by item.
  `about.md` also covers `b. 0` for a verb's own ranks, frames, negative ranks, and `"_`.
- **Concept Exercise**: *Larry's Winning Checker* (`larrys-winning-checker`, existing story, from `common-lisp/larrys-winning-checker`): find the winner on the board of a game like tic-tac-toe.
- **Note**: Only one task makes a board; the others check the rows, the columns, the diagonals, and several boards at once.

### `infixes` ✅

- **Prerequisites**: `tables`
- **Teaches**: `\` with a left argument (infix), as in `2 -/\ y` and `3 +/\ y`, `]\` to see the windows, the number of windows, and a negative left argument for blocks that do not overlap.
  `about.md` also covers `\.` with a left argument (outfix), and `-~/` for the later value minus the earlier.
- **Concept Exercise**: *Tide Watch* (`tide-watch`, new story): follow the changes, trends and moving averages in a harbour's tide readings.
- **Note**: No existing story fits, so this one is new and needs an icon.

### `characters` ✅

- **Prerequisites**: `ranges`
- **Teaches**: `a.` (alphabet) and `a. i.` for character codes, turning codes back into characters, ranges of letters, `e.` for testing kinds of character, `-.` with two arguments (less) for removing characters, and choosing between two lists by arithmetic on a mask.
  `about.md` also covers `u:`, UTF-8 and its effect on `#`.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers.
- **Note**: Greek letters take several bytes in a string, so replace that task with one on ASCII characters.
  Look for a camelCase task that needs no boxes.

### `formatting` ✅

- **Prerequisites**: `strings`
- **Teaches**: `":` (format), its left argument for width and decimals as in `8j2 ": x`, joining formatted numbers to strings with `,`, `".` with a left argument for reading numbers, and `echo`.
  `about.md` also covers `8!:2`, `_` in formatted negative numbers, `".` as execute and its danger with untrusted text, and `fmt`-style padding with `{.`.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): welcome guests and give directions.
- **Note**: The directions task has five arguments on Go: give the names as `x`, and the numbers as a list in `y`.

### `boxes` ✅

- **Prerequisites**: `strings`
- **Teaches**: Why strings of different lengths need boxes, `<` (box) and `>` (open), `;` (link), `;` with one argument (raze), `;:` (words), `#` and `,` on lists of boxes, comparing boxes, `{::` (fetch), and how boxes are displayed.
  `about.md` also covers `a:` (ace), nested boxes, padding when opening, and `L.`.
- **Concept Exercise**: *Tracks on Tracks on Tracks* (`tracks-on-tracks-on-tracks`, existing story, from `fsharp/tracks-on-tracks-on-tracks`): manage a list of programming languages to learn.
- **Note**: An atom such as `'C'` against a list `,'C'` makes one-letter names fail to match: avoid them in the tests, and explain it in `about.md`.

### `sets` ✅

- **Prerequisites**: `boxes`
- **Teaches**: `~.` (nub), `-.` (less), `e.` on lists of boxes, union as `~.@,` written explicitly, intersection as `(x e. y) # x`, and comparing lists without regard to order.
  `about.md` also covers `~:` with one argument (nub sieve), and sets of numbers, characters and rows.
- **Concept Exercise**: *Ozan's Playlist* (`ozans-playlist`, existing story, from `r/ozans-playlist`): keep a playlist free of duplicates.

### `each` ✅

- **Prerequisites**: `boxes`
- **Teaches**: `&.>` (each) and its library name `each`, `&>` (`every`), using them with one argument and with two, one boxed value against many, and when no `each` is needed because the verb already works item by item.
  `about.md` also covers results of different shapes, and `L:0`.
- **Concept Exercise**: *Little Sister's Vocabulary* (`little-sisters-vocab`, existing story, from `python/little-sisters-vocab`): build and take apart words with prefixes and suffixes.
- **Note**: Taking an adjective from a sentence can use `;:` and `{::`.
  Restoring the `y` in `happiness` needs a choice: do it with arithmetic or a lookup, not `if.`.

### `cutting` ✅

- **Prerequisites**: `boxes`
- **Teaches**: `;._1` and `;._2` (cut) as in `<;._1 ',',y`, the first or last item as the separator, verbs other than `<` as in `#;._1`, and joining the pieces again.
  `about.md` also covers `;.1` and `;.2`, which keep the separator, a mask as left argument, and `cutopen` and `splitstring`.
- **Concept Exercise**: *Phone Number Analysis* (`phone-number-analysis`, existing story, from `csharp/phone-number-analysis`): split phone numbers, and check their parts.
- **Note**: The C# version has two tasks and returns a tuple: here the result is three boxes, and a task on a list of phone numbers, separated by commas or line ends, is added.

### `key` ✅

- **Prerequisites**: `sets`, `each`, `formatting`
- **Teaches**: `/.` (key) as in `x +//. y`, `#/.~` for counting, keys coming out in the order of `~.`, and a boxed key.
  `about.md` also covers `</.` for seeing the groups, `(~. ,. #/.~)`-style frequency tables, and sorting by frequency.
- **Concept Exercise**: *Top Scorers* (`top-scorers`, existing story, from `elm/top-scorers`): count the goals each player scores, and combine games.
- **Note**: With no dictionaries, a tally is a list of names and a list of counts.
  Keep players in order of first appearance, since `sorting` is not a prerequisite.

### `composition` ✅

- **Prerequisites**: `formatting`
- **Teaches**: Tacit definitions such as `total=: +/`, `@:` (at), `&` (bond) with a noun as in `10&*`, `@:` with several verbs, and reading a chain from right to left.
  `about.md` also covers `@`, `&:` and `&` between verbs, and how they differ in rank, which is the usual cause of surprises.
- **Concept Exercise**: *High School Sweetheart* (`high-school-sweetheart`, existing story, from `julia/high-school-sweetheart`): turn two names into initials in a heart.
- **Note**: This is the first tacit code in the syllabus, apart from primitives with adverbs.

### `trains` ✅

- **Prerequisites**: `composition`
- **Teaches**: The fork, as in `+/ % #`, with one argument and with two, `[` and `]`, the hook, longer trains read as nested forks, `[:` (cap), and a noun at the left of a fork.
  `about.md` also covers parentheses making a difference, a name for each part, and when explicit code is clearer.
- **Concept Exercise**: *Joiner's Journey* (`joiners-journey`, existing story, from `factor/joiners-journey`): work out allowances and cut cards for a furniture workshop.
- **Note**: The Factor tasks leave several values on a stack; here they return lists.
  The mean is the classic example for the introduction, so no task may ask for it.

### `under` ✅

- **Prerequisites**: `composition`
- **Teaches**: `&.` (under), inverses with `^:_1`, primitives that have an inverse, and `:.` (obverse) for giving a verb one.
  `about.md` also covers `&.:`, `b. _1` to see an inverse, `^.` (logarithm), and `&.>` as under open.
- **Concept Exercise**: *Kitchen Calculator* (`kitchen-calculator`, existing story, from `elixir/kitchen-calculator`): convert between cups, spoons and millilitres.
- **Note**: The Elixir version matches on units; here each unit has its own conversion verb.

### `power` ✅

- **Prerequisites**: `composition`
- **Teaches**: `^:n` for repeating a verb, `^:(i. n)` for keeping every step, `^:_` for repeating until nothing changes, `^:` with a test as the right argument, and giving a verb its state as a list.
  `about.md` also covers `^:a:`, infinite loops, and `^:_1` as the inverse.
- **Concept Exercise**: *Lucas Numbers* (`lucas-numbers`, existing story, from `elixir/lucas-numbers`): generate a sequence like the Fibonacci numbers.
- **Note**: Checking for bad arguments belongs to `errors`, so replace that task with one that uses `^:_` or a list of counts.

### `agenda` ✅

- **Prerequisites**: `composition`
- **Teaches**: A gerund, made with `` ` ``, as a list of verbs, `@.` (agenda) for choosing one, an index calculated with a comparison or with `i.`, constant verbs such as `0:` and `'text'"_`, and a last case for everything else.
  `about.md` also covers other uses of gerunds, `$:`, and the choice between `@.` and `if.`.
- **Concept Exercise**: *Calculator Conundrum* (`calculator-conundrum`, existing story, from `csharp/calculator-conundrum`): carry out the operation that a symbol asks for.
- **Note**: The operator is `x`, and the two operands a list in `y`.
  Raising errors belongs to `errors`: an unknown operator gives a fixed message.

### `modifiers` ✅

- **Prerequisites**: `composition`
- **Teaches**: Writing an adverb with `u` or `m`, a conjunction with `v` or `n` as well, `{{ }}`, `adverb define` and `conjunction define`, and giving names to the verbs they produce.
  `about.md` also covers how J tells which kind `{{ }}` defines, and modifiers without `x` or `y`.
- **Concept Exercise**: *Coordinate Transformation* (`coordinate-transformation`, existing story, from `clojure/coordinate-transformation`): make reusable verbs that move and scale points.
- **Note**: Closures become conjunctions, so `translate2d` is used as in `2 translate2d 0`.
  Saving results is `M.` (memo): mention it in `about.md` only.

### `conditionals` ✅

- **Prerequisites**: `comparison`
- **Teaches**: `if.`, `do.`, `else.`, `elseif.` and `end.`, the last sentence run giving the result, only the first atom of the test counting, an empty test being true, changing a local name, and `return.`.
  `about.md` also covers `*.` not short-circuiting where nested `if.`s do, `if.` with lists, and the choice by arithmetic or indexing that J programmers often prefer.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.
- **Note**: `=.` itself is taught in `basics`.

### `select-case` ✅

- **Prerequisites**: `conditionals`, `strings`
- **Teaches**: `select.`, `case.`, `fcase.` and `end.`, a list of values in one case, a `case.` with no value as the default, and comparing strings.
  `about.md` also covers how a case is matched, with `e.` on boxes, and lookup in a table as an alternative.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): value cards and decide the first move.
- **Note**: Several cards' names in one case need `;`, which `boxes` teaches: explain it in a sentence.

### `loops` ✅

- **Prerequisites**: `conditionals`, `ranges`
- **Teaches**: `while.`, `for.`, `for_name.` with its index, `break.` and `continue.`, and updating a local name.
  `about.md` also covers `whilst.`, and which whole-array form replaces each common loop.
- **Concept Exercise**: *Interest is Interesting* (`interest-is-interesting`, existing story, from `csharp/interest-is-interesting`): compute interest, and the years needed to reach a balance.
- **Note**: The docs must say plainly that loops are rare in J.
  The story needs `while.`, so `for.` is taught but may not be practised.

### `recursion` ✅

- **Prerequisites**: `conditionals`, `insert-and-scan`
- **Teaches**: An explicit verb that calls itself by name, base cases, recursion on a list with `{.` and `}.`, and the stack error.
  `about.md` also covers `$:` in tacit verbs, `M.` (memo), and `!` for the factorial.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`): compute factorials, double factorials and an approximation of π.
- **Note**: Inside an explicit verb, `$:` does not refer to the verb itself: use the name.

### `errors` ✅

- **Prerequisites**: `conditionals`, `strings`
- **Teaches**: Reading J's error messages, `13!:8` for raising an error with a number and a message, `assert.` and `assert`, `try.` and `catch.`, and finding which error it was with `13!:11`.
  `about.md` also covers `throw.` and `catcht.`, `13!:12`, `::` (adverse), and the table of error numbers.
- **Concept Exercise**: *Factory Sensors* (`factory-sensors`, existing story, from `julia/factory-sensors`): check sensors and report problems.
- **Note**: Different error numbers take the place of Julia's kinds of exception, and a returned string that of the log.
  A broken sensor needs a value of its own, such as an empty list.
  Every test of an error ends with `assert 0`.

### `objects` ✅

- **Prerequisites**: `conditionals`, `formatting`
- **Teaches**: Locales, `coclass` and `cocurrent`, `create` and `destroy`, `conew`, `codestroy`, names ending in `__object`, and state held in `=:` names inside an object.
  `about.md` also covers `coinsert`, numbered locales, the `z` locale, and paths.
- **Concept Exercise**: *Jedlik's Toys* (`jedliks-toys`, existing story, from `go/jedliks-toys`): drive a remote-controlled car, and show its distance and battery.
- **Note**: The solution goes back to the `base` locale, and `test.ijs` has `coinsert 'base'`, so that the tests can find names there.
  J 9.7 has no `coextend` without an addon.

### `rational-numbers` ✅

- **Prerequisites**: `insert-and-scan`
- **Teaches**: Exact integers with the suffix `x`, fractions such as `1r3`, `x:` for converting, exact arithmetic with `+/`, and results that become inexact.
  `about.md` also covers `2 x:` for the numerator and denominator, `!` and `^` with exact numbers, and their cost.
- **Concept Exercise**: *Problematic Probabilities* (`problematic-probabilities`, existing story, from `julia/problematic-probabilities`): compare exact and inexact probabilities.

### `complex-numbers` ✅

- **Prerequisites**: `comparison`
- **Teaches**: Literals such as `3j4`, arithmetic, `+.` (real and imaginary parts) and `*.` (length and angle) with one argument, `|` (magnitude), `+` (conjugate), `j.` for making one from parts, and `r.` for one from an angle.
  `about.md` also covers `ad` and `ar` in literals, `o.`, and roots of negative numbers.
- **Concept Exercise**: *Tracking Turntable* (`tracking-turntable`, existing story, from `julia/tracking-turntable`): rotate and move a point on a turntable.

### `bitwise-operations` ✅

- **Prerequisites**: `comparison`
- **Teaches**: Binary with `#:` and `#.` (antibase and base), `b.` as in `17 b.` (and), `23 b.` (or), `22 b.` (exclusive or), `26 b.` (not) and `33 b.` (shift), and names for them.
  `about.md` also covers `34 b.`, literals such as `2b101` and `16bff`, and how the numbers from 16 to 31 are chosen.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits, and convert numbers to bits and back.

### `matrix-algebra` ✅

- **Prerequisites**: `tables`
- **Teaches**: `+/ . *` (matrix product), `=/~ i. n` for the identity matrix, `%.` (inverse and matrix divide), `-/ . *` (determinant), and `-:` for comparing the results.
  `about.md` also covers least squares with `%.`, and `.` with other verbs.
- **Concept Exercise**: *Robot Revolution* (`robot-revolution`, existing story, from `julia/robot-revolution`): turn a robot, combine and undo movements, and solve equations for its motors, without the trigonometry of the source.

### `randomness` ✅

- **Prerequisites**: `formatting`
- **Teaches**: `?` (roll) with one argument, on a number, a list and `0`, `?` with two (deal), choosing a random item, scaling a random fraction, and `?.` for a fixed seed.
  `about.md` also covers `9!:1` for the seed, shuffling, and `$` with `?`.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): generate random planets, registry numbers and stardates.
- **Note**: Each new J session starts from the same seed, so `?` gives the same numbers in every run: the tests must not depend on them, and `about.md` should explain it.

### `regular-expressions` ✅

- **Prerequisites**: `boxes`
- **Teaches**: `require 'regex'`, `rxeq`, `rxin`, `rxfirst`, `rxall` and `rxrplc`, the common syntax of patterns, and a list of boxes as the result.
  `about.md` also covers `rxmatch`, `rxmatches`, `rxfrom` and groups, `rxapply`, and PCRE.
- **Concept Exercise**: *Regular Chatbot* (`regular-chatbot`, existing story, from `julia/regular-chatbot`): check commands and phone numbers, tidy up messages, and extract names and links.
- **Note**: The emojis in the exercise are words such as `emoji3465`; the patterns also match real ones as whole characters.

### `dates-times` ✅

- **Prerequisites**: `formatting`
- **Teaches**: `require 'dates'`, a date as a list of numbers, `todayno` and `todate`, `getdate`, `weekday`, date arithmetic with day numbers, and `6!:0` for the current time.
  `about.md` also covers `valdate`, `tsrep`, `tsdiff`, `isotimestamp`, and leap years.
- **Concept Exercise**: *Booking up for Beauty* (`booking-up-for-beauty`, existing story, from `julia/booking-up-for-beauty`): parse, check, postpone and describe appointments; the names of days and months are given in the stub.
- **Note**: `types/datetime` is not in the test runner's image, so only the standard `dates` script is used.

### `polynomials` ✅

- **Prerequisites**: `numbers`
- **Teaches**: `p.` for evaluating a polynomial from its coefficients and for finding its roots, the boxed form with a multiplier and roots, and `p..` for its derivative.
- **Concept Exercise**: None: docs only

### `folds` ✅

- **Prerequisites**: `composition`, `loops`
- **Teaches**: The fold conjunctions `F.`, `F..`, `F.:`, `F:`, `F:.` and `F::`, how they compare with `/` and `\`, and stopping early with `Z:`, without which `F:` and `F.` never end.
- **Concept Exercise**: None: docs only
