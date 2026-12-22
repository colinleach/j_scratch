# Concept tree for the J syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Green boxes have the concept and its exercise written; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `polynomials`, `folds`.

```mermaid
graph TD

start(("Start")) -->|basics| basics["lasagna"]
style basics fill:#0f0

basics -->|lists| lists["elyses-enchantments"]
style lists fill:#0f0

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#0f0

lists -->|numbers| numbers["currency-exchange"]
style numbers fill:#0f0

booleans -->|comparison| comparison["meltdown-mitigation"]
numbers -->|comparison| comparison["meltdown-mitigation"]
style comparison fill:#0f0

comparison -->|insert-and-scan| insert-and-scan["bird-watcher"]
style insert-and-scan fill:#0f0

insert-and-scan -->|filtering| filtering["elyses-analytic-enchantments"]
style filtering fill:#0f0

filtering -->|strings| strings["log-levels"]
style strings fill:#0f0

strings -->|ranges| ranges["chessboard"]
style ranges fill:#0f0

filtering -->|amend| amend["magician-in-training"]
style amend fill:#0f0

strings -->|sorting| sorting["ordering-ordeal"]
style sorting fill:#0f0

ranges -->|tables| tables["exercism-matrix"]
style tables fill:#0f0

tables -->|outer-product| outer-product["boutique-suggestions"]
style outer-product fill:#0f0

tables -->|rank| rank["larrys-winning-checker"]
style rank fill:#0f0

tables -->|infixes| infixes["tide-watch"]
style infixes fill:#0f0

ranges -->|characters| characters["squeaky-clean"]
style characters fill:#0f0

strings -->|formatting| formatting["party-robot"]
style formatting fill:#0f0

strings -->|boxes| boxes["tracks-on-tracks-on-tracks"]
style boxes fill:#0f0

boxes -->|sets| sets["ozans-playlist"]
style sets fill:#0f0

boxes -->|each| each["little-sisters-vocab"]
style each fill:#0f0

boxes -->|cutting| cutting["phone-number-analysis"]
style cutting fill:#0f0

sets -->|key| key["top-scorers"]
each -->|key| key["top-scorers"]
formatting -->|key| key["top-scorers"]
style key fill:#0f0

formatting -->|composition| composition["high-school-sweetheart"]
style composition fill:#0f0

composition -->|trains| trains["joiners-journey"]
style trains fill:#0f0

composition -->|under| under["kitchen-calculator"]
style under fill:#0f0

composition -->|power| power["lucas-numbers"]
style power fill:#0f0

composition -->|agenda| agenda["calculator-conundrum"]
style agenda fill:#0f0

composition -->|modifiers| modifiers["coordinate-transformation"]
style modifiers fill:#0f0

comparison -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals -->|select-case| select-case["blackjack"]
strings -->|select-case| select-case["blackjack"]
style select-case fill:#0f0

conditionals -->|loops| loops["interest-is-interesting"]
ranges -->|loops| loops["interest-is-interesting"]
style loops fill:#0f0

conditionals -->|recursion| recursion["pipers-pie"]
insert-and-scan -->|recursion| recursion["pipers-pie"]
style recursion fill:#0f0

conditionals -->|errors| errors["factory-sensors"]
strings -->|errors| errors["factory-sensors"]
style errors fill:#0f0

conditionals -->|objects| objects["jedliks-toys"]
formatting -->|objects| objects["jedliks-toys"]
style objects fill:#0f0

insert-and-scan -->|rational-numbers| rational-numbers["problematic-probabilities"]
style rational-numbers fill:#0f0

comparison -->|complex-numbers| complex-numbers["tracking-turntable"]
style complex-numbers fill:#0f0

comparison -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

tables -->|matrix-algebra| matrix-algebra["robot-revolution"]
style matrix-algebra fill:#0f0

formatting -->|randomness| randomness["captains-log"]
style randomness fill:#0f0

boxes -->|regular-expressions| regular-expressions["regular-chatbot"]
style regular-expressions fill:#0f0

formatting -->|dates-times| dates-times["booking-up-for-beauty"]
style dates-times fill:#0f0
```
