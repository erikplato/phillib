# Research log

## RQ-001 — Compare criteria for universalization

**Source target:** Kant, Groundwork, Akademie 4:421–424; false promise at 4:422.

**Question:** Does conceivable universal adoption entail that a maxim's end remains attainable? If not, what additional premises suffice?

### Initial toy experiment

The model distinguishes an actual world and a world of universal adoption, with two primitive predicates: coherence and end-attainability. It treats universalization as a designated world rather than deriving it from agent behavior. Coherence here is an uninterpreted predicate, not a fully defined logical conception test. End-attainability is not a causal or probabilistic account of success.

Candidate results in `PhilLib/Kant/Groundwork/Universalization.lean`:

- A two-world model satisfies conceivable universal adoption while its end is attainable only in the actual world.
- A conditional bridge from coherence to universal end-attainability rules out practical self-defeat for conceivable maxims.

These are proposed formal results, not yet compiler-verified. The authoring environment has no Lean toolchain. Run `lake build` and record its actual output before treating the theorems as verified.

### Open work

1. Check the source passage and compare scholarly reconstructions of contradiction in conception and will.
2. Model maxims, agents, circumstances, ends, adoption and causal effects without defining the desired result into existence.
3. Build a false-promise model with explicit assumptions about trust, lending, and universal adoption. Construct a non-vacuous alternative model.
4. Add a rational-will criterion, specifying the theory of rational agency separately.
5. Investigate implications, independence, minimal sufficient assumptions, and alternative logics. A failed proof is not a countermodel.

### Technical decisions

- Lean 4.36.0: a pinned stable release, selected provisionally for reproducibility.
- Core Lean only for the first experiment; evaluate Mathlib when necessary.
- No global philosophical axioms, no canonical interpretation, no license selected yet.
- CI configured; initial build status unverified.
