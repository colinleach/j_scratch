# Brief: student-perspective review of the Exercism J syllabus

The J track has a concept syllabus: concepts, and concept exercises that teach them.
Your job is a thorough review of part of it, as a student would experience it.

You are given:

- `{{OUT}}/snapshot/`: a copy of the material, with `concepts/<concept>/`, `exercises/concept/<exercise>/` and `config.json`.
  Read everything there, and give file paths relative to it.
- your batch name, and the concepts in your batch.

## Strict rules

1. **Change nothing except in your own directory**, `{{OUT}}/<your batch name>/`.
   Do not edit the snapshot or the repository it came from, `{{REPO}}`, and run no git command that changes anything.
2. **Stay naive.**
   Do not read design notes, the roadmap or `DECISIONS`-style files, the repository's skills, `prompt.md`, the git history, or pull requests.
   They describe the authors' intentions; the review is about what the material itself communicates.
   The structure reviewer also works in the repository, as its own instructions say.
3. **Do not open an exercise's `.meta/exemplar.ijs` until you have attempted the exercise.**
   Students do not see it.
   You may read `test.ijs`, as a student can.
4. Start no other agents.

## The learner you are playing

- Comfortable in a mainstream language (Python, JavaScript or Java), but new to J and to array programming.
- Primitives written as symbols, their different meanings with one argument and two, evaluation from right to left, `_3`, `=:`, `x` and `y`, atoms, lists, tables, shape, rank, boxes, whole-array operations, adverbs, conjunctions, trains, and control words such as `if.` are all new until a concept teaches them.
- When working on a concept, they know **only** the J taught by the concepts in its row of the table below.
  They do not know concepts that come later, or that sit on other branches.
- They read the concept's `introduction.md` and the exercise's `instructions.md`, can open `hints.md` when stuck, fill in the stub, and may read `about.md` afterwards as a fuller reference.

## What the learner knows

{{CHAINS}}

## Workflow, for each concept in your batch, in order

1. Make sure you know what the learner knows: read `concepts/<concept>/introduction.md` for each concept in its row that you have not read.
2. Read the concept's `introduction.md` from start to finish, as a first-time learner.
3. Read the exercise's `.docs/instructions.md`, the stub `<exercise>.ijs`, and `test.ijs`.
4. **Attempt the exercise**, using only what the learner knows.
   Copy the stub to your directory, fill in the verbs there, and run the tests:

   ```sh
   {{TOOL}} run {{OUT}} <exercise> {{OUT}}/<your batch name>/<exercise>.ijs
   ```

   Read `.docs/hints.md` as a stuck student would.
   The output is what the website shows: each test's status, name and failure message, or only an error message if your file did not load.
   To try something out, as a student would in a J session, use `{{REPO}}/bin/run-j`, which reads sentences from standard input or a file.
   J is not on the `PATH`: the `jconsole` there is Java's.
   Note where you got stuck, what you had to guess, what was ambiguous, and which tests or error messages surprised you.
   Report how many runs it took, honestly.
5. Now read `.meta/exemplar.ijs` and `.meta/config.json`, and compare them with your attempt.
6. Read `about.md`, as a learner who has just finished the exercise, then the concept's `links.json` and `.meta/config.json`.
7. Run every code example in `introduction.md`, `about.md` and `instructions.md`: copy the input lines to a file in your directory, run it, and compare the output with the results shown:

   ```sh
   {{REPO}}/bin/run-j example.ijs
   ```

   For a claim about what J does, such as an error, or the shape of a result, test that claim rather than trusting it.

For a concept with no exercise, do only the steps about its docs, and say which concepts they assume and where the concept would fit.

## What to look for

**Concept docs**

- *Hard to understand*: explanations that are abrupt, ambiguous or too brief; examples whose result is not obvious or is not shown; something the exercise needs that the introduction lacks, or describes in words but never shows as code; detail that belongs in `about.md` instead.
- *Not yet taught*: primitives, syntax, terms or kinds of value (strings, booleans, lists, tables, boxes, trains and rank are common slips) that are not in the learner's row; something taught only in an `about.md`; one meaning of a primitive used where only the other was taught; unstated assumptions, such as evaluation from right to left, `=` against `-:`, or an atom against a list of one item; a style convention presented as a rule of the language.
- *Hard to read*: long sentences with several clauses, unclear pronouns, jargon without context, contractions.
- *Too much at once* for one concept and one exercise.
- *Wrong*: any claim or example that is not true.
  Check each comparison with other languages separately for every language it names.
- *Promises*, such as "a later concept": is it named, and do its docs really cover the thing promised?

**Exercise**

- Instructions: each task names the verb, and gives its arguments, their shape, its result and edge cases, including errors, with an example.
- Hints: they help a stuck student, without giving a line that can be copied into the solution.
- Stub: it defines everything the tests use, gives none of the solution away, and loads, so that a student can do the tasks one at a time.
- Tests: they cover every task, every example in the instructions, and sensible edge cases; a correct but different solution passes; each name tells a student what failed.
- Exemplar: idiomatic J, using only the concept and the learner's row, and a style worth copying.
- Fit: the exercise makes the student practise the concept, the story makes sense, and the difficulty suits this point in the syllabus.

## Report

Your final message is the report; it is all that survives.
For each concept in your batch:

```markdown
### <concept> / <exercise>

- **Verdict**: ready, minor fixes or needs work, with a reason in one line.
- **Student experience**: 3 to 6 sentences on your attempt: what was clear, where you got stuck, what you guessed, and how many runs it took.
- **Checks**: what you ran, and the result.
- **Findings**: each tagged **Must Fix**, **Suggestion** or **Nit**, with `file:line`, a quote where useful, what is wrong, and a concrete fix.
```

- **Must Fix**: something wrong, a failing check, or something that stops the learner.
- **Suggestion**: a clear improvement for the learner.
- **Nit**: minor wording, style or Markdown.

End with a **Batch summary**: problems that several concepts share, and how the concepts fit together, including anything that relies on another branch.

Be concrete, and do not pad.
If something is fine, say so in one line; do not invent problems.
If a check could not run, say so, and never report it as passed.
