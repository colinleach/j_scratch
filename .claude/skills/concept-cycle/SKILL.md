---
name: concept-cycle
description: Do the next concept in the J syllabus end to end without stopping between steps - write the concept's docs and its concept exercise, review both, apply every finding, commit and push - then stop and report. Use when asked to do the next concept, run the cycle, or do a concept end to end.
---

# Concept cycle

This skill chains the existing skills, so that the user is out of the loop until the end.
It doesn't replace them: each step loads its own skill and follows it, and each skill can still be used on its own.

Each cycle writes one concept, its docs and its exercise together, so that what one exercise teaches us can shape the docs of the next.
(The user chose this order for the OCaml track; on the tracks before it, the docs of every concept were written first.)

## Before starting

1. Run `git status`.
   If the working tree has uncommitted changes from an earlier cycle, stop: each cycle is committed before the next one starts.
   Untracked files the user is working on, outside `concepts/`, `exercises/` and `config.json`, can be left alone.
2. Find the concept to do.
   If the roadmap does not exist yet, stop: run `syllabus-design` with the user first.
   If the user named one, use it.
   Otherwise take the first entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` that has no ✅, and check that every one of its prerequisites has a ✅.
3. Read the entry, and stop to ask the user if any of these is true:
   - it has no **Concept Exercise** line, or offers a choice of source exercises ("X, or Y");
   - its **Note** or **Open questions** leaves a decision to the user;
   - its **Teaches** list looks too big for one exercise.
4. Tell the user in one line which concept and exercise the cycle will do, then start without waiting.
   A *docs-only* concept, whose **Concept Exercise** line says "None: docs only", has nothing to do: say so and stop.

## The steps

Run these in order, each with the Skill tool, and follow that skill's instructions in full, including its checks:

1. `add-concept <concept>`, which writes `about.md`, `introduction.md`, `links.json`, `.meta/config.json` and the entry in `config.json`.
   Skip it if the concept's files already exist.
2. `add-concept-exercise <concept> <exercise>`.
   If the exercise needs something that the new docs do not teach, change the docs.
3. `review-concept-docs <concept>` and `review-concept-exercise <exercise>`.
4. Apply every finding from step 3.
   After changing `introduction.md`, run `bin/configlet generate -e <exercise> -u -y`.

The review skills are read-only and end by asking which findings to apply.
In this cycle the user has already answered: apply all of them.
So don't stop after the review; go straight on to applying its findings.

Where the review offers a choice, take the option it recommends, and list it under **Decisions made for you** in the final report, so the user can reverse it.

After applying findings, rerun the checks they affect: the exemplar check, the stub check, the accretive check and the wrong-solution check for exercise changes, and `bin/configlet lint`, `bin/configlet generate` and `bin/check-prerequisites` for any change.

Between steps, write one short line saying which step is next.
Don't write a full report for each step: the user reads one report at the end.

## When to stop early

Stop, report what has been done so far, and ask the user, if:

- a step needs a decision the roadmap and the review don't settle;
- a check still fails after fixing, or a Must Fix finding can't be fixed;
- the work needs a change to a concept or exercise already marked ✅;
- the exercise needs something the concept's **Teaches** list doesn't cover.

## Finish

1. Run the `flowchart` skill, to regenerate `docs/learning-path-development/flowchart.md` from the roadmap.
2. Update the progress note in memory: the exercise is written, reviewed, findings applied, committed and pushed; and the next concept in the roadmap.
3. Commit and push, without waiting for the user, if every check passed and nothing under **When to stop early** applies.
   - Look at `git status` and `git diff` first, and stage only this cycle's files, by name.
     Leave out, and mention in the report, any change that this cycle did not make.
   - Use one commit for the cycle, with a message such as "Add the lists concept and elyses-enchantments".
   - Push to `origin master`, never with force.
     If the push is rejected, stop and tell the user.
4. Write one report with these sections:
   - **Concept**: what the docs cover, and anything that depends on the J version or the test runner.
   - **Exercise**: the tasks, the source it was adapted from, and what changed from the source.
   - **Review findings applied**: the findings in one line each, with their severity.
   - **Decisions made for you**: every choice taken without asking, with how to reverse it.
   - **Checks**: each check that ran and its result, and any that could not run, with the J wiki links for the user to click.
   - **Files changed**: with the commit, and whether it was pushed.
5. Stop: the user starts the next cycle.
   If the user asked for a loop, go straight on to the next concept until one of the reasons under **When to stop early** applies.
