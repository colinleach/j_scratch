---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism J track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the J syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. **OCaml**, in `../ocaml_scratch/`, whose skills these were adapted from, **Ballerina**, in `../ballerina_scratch/`, and **Scheme**, in `../scheme_scratch/`: the syllabi the user finished most recently.
   Their `docs/learning-path-development/` show the planning documents this track should end up with: the roadmap, the generated flowchart, `STATUS.md` (OCaml and Ballerina), and `DECISIONS.md`, `REVIEW_GUIDE.md` and `REVIEW_TRACKER.md` (Scheme).
3. **D**, **Free Pascal** and **Fortran**, in their own forks, planned the same way.
   Fortran is the closest of these to J, for its operations on whole arrays.
4. For content, there is no close model: J's neighbours, Uiua and Futhark, have no syllabus, and neither does upstream J.
   Julia and R (vectors, element-wise operations, matrices) come nearest.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
*Learning J*, <https://www.jsoftware.com/help/learning/contents.htm>, which is ordered for learners, and NuVoc, <https://code.jsoftware.com/wiki/NuVoc>, which lists every primitive, are good checks that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia, R, Scheme, Ballerina and OCaml: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

The 1:1 rule makes the start of the syllabus harder to design: `conditionals`, `numbers` and `booleans` compete for which comes first.
On most of the user's other tracks the order is `basics`, `booleans`, `numbers`, then `conditionals`.
Do not assume that it suits J, where comparisons give the numbers `0` and `1`, almost every verb already works on whole lists, and `if.` is rare: put the choice to the user.

## J-specific constraints

- Everything must run on J 9.7 with the libraries listed under **J** in `CLAUDE.md`.
- `basics` needs: `=:` and naming, `+`, `-`, `*`, evaluation from right to left, how to define a verb with `{{ }}` or `monad define` and `dyad define`, `x` and `y`, monads and dyads, and `NB.` comments.
  It should say what `13!:8` in the stub means: only that the verb is not written yet.
  Leave the rest (rank, trains, `=.`) to later concepts, however early J books bring them in.
- Every symbol is new to the student, so the number of primitives a concept introduces is the best measure of its size.
  Aim for about four to eight, and list them by name and symbol in **Teaches**.
  Many have two unrelated meanings, as a monad and as a dyad: say which one is taught.
- J has no static types, records, dictionaries, pattern matching or closures.
  Leave out concepts from other tracks that depend on these, and do not force a replacement.
- A verb takes at most two arguments, which rules out many tasks as they stand on other tracks.
- Features that need their own concepts and stories include: numbers (with extended, rational and complex ones, perhaps separately), booleans and comparison, lists and indexing, whole-list arithmetic, insert (`/`) and scan (`\`), selecting with copy (`#`), sorting and grading, searching, strings, formatting and parsing, shape and tables, rank, boxes, `if.` and `select.`, agenda (`@.`), loops and `each`, power (`^:`) and iteration, recursion, key (`/.`) and grouping, infixes and cutting, sets, composition (`@:`, `@`, `&`, `&.`), hooks and forks, inverses and under, user-defined adverbs and conjunctions, polynomials and matrix operations, errors with `try.` and `13!:8`, randomness, regular expressions, gerunds, locales and objects, and perhaps memoisation, bitwise operations, dates and times, and `F.` folds.
- `docs/learning-path-development/STATUS.md` lists open questions that shape the whole syllabus, such as whether explicit or tacit definitions come first.
  Settle these with the user before proposing an order, and record the answers there.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
If it exists, read it first, and propose changes to it rather than starting again.
If not, this is the first run: create it once the user agrees to a proposal, modelled on `../ocaml_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md` and `../ballerina_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, with their sections **Design principles**, **Open questions** and **Concepts**.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, write it into the roadmap: one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `bin/check-prerequisites` parse:

   ```markdown
   ### `basics`

   - **Prerequisites**: None
   - **Teaches**: ...
   - **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): ...
   - **Note**: (only where needed)
   ```

   A concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A finished concept has ` ✅` at the end of its heading.
   Do not change entries marked ✅ without asking, since their docs and exercise already exist.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
4. On request, a draft of `concepts[]` and `exercises.concept[]` for `config.json`, with `status: "wip"` and placeholder UUIDs that `bin/configlet uuid` will replace.
