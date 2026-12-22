---
name: find-concept-exercises
description: Search the other Exercism tracks for concept exercises and concept docs that teach a given concept, and recommend which to adapt for the J track. Use when asked which tracks have an exercise for a concept, what another track did for it, or where to start on a new J concept.
---

# Find Existing Concept Exercises

`../../exclones/` (that is, `/home/colin/Dropbox/code/exclones/`) holds read-only clones of every Exercism track.
Its `CLAUDE.md` describes the layout.

## Search the index

Two index files sit at the top of `../../exclones/`:

- `concept_exercises.md`: one line per concept, `concept [N]: track/exercise, ...`.
  Search it with `grep -i '^<slug>' concept_exercises.md`.
- `concept_exercises.tsv`: one row per exercise, with columns `track`, `exercise`, `status`, `concepts`.

Concept slugs are kept as each track spells them (`string` and `strings` are separate entries).
Keep searches loose: try singular and plural, synonyms (`conditionals` / `if-statements`, `associative-arrays` / `dictionaries` / `maps`), and a partial match.

If the index looks stale, it can be refreshed with `./update-all.sh && python3 concept_exercises.py` in `../../exclones/`; ask before running it, since it pulls every clone.

## Read the content, not only the slug

For each promising candidate, read `exercises/concept/<exercise>/.docs/instructions.md` and `.meta/design.md` in that track.
The syllabi, finished or in progress, in `../ocaml_scratch/`, `../d_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../free-pascal_scratch/` and `../fortran_scratch/` (`concepts/` and `exercises/concept/` in each) are other sources, and newer than their clones.
Many tracks reuse the same story (`lasagna`, `log-levels`, `mixed-juices`, `cars-assemble`).
A story that fits J matters more than an exact slug match.

Also note whether the candidate teaches one concept or several: the J syllabus keeps one concept per exercise.

## What to return

1. A short table of candidates: track, exercise, concepts taught, status (`wip`, `beta`, ...).
2. A recommendation of which to adapt, and why.
   Prefer Julia and R: they are in the user's own style.
   J's neighbours, Uiua and Futhark, have no syllabus, so for content look at Julia, R and Fortran for operations on whole arrays; other tracks are useful mainly for their stories.
   Prefer stories whose data is a list or table of numbers.
   Flag exercises that teach several concepts at once, since they would need splitting, and stories that depend on something J lacks or makes awkward: functions of three or more arguments, records or dictionaries, mutation-heavy class hierarchies, static types, or a library the test runner does not have.
   Flag, too, any task that becomes trivial in J: a loop that is one primitive, such as `+/`, leaves the student little to do.
   A story that already has a website icon saves requesting one: see `../scheme_scratch/docs/website-icon-descriptions.md`.
