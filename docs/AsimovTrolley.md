# Asimov + trolley problems — RQ-002

## Question

What follows from different readings of the Three Laws when human harm cannot be avoided? Can lower-priority laws resolve disagreements inside the First Law?

Source: Isaac Asimov, "Runaround" (1942). The laws are paraphrased: avoid injuring humans or allowing preventable human injury through inaction; obey human orders unless this conflicts with the first law; preserve the robot unless this conflicts with the first two. These are fictional normative principles, not a real robot-safety specification.

The first two clauses do not supply a unique rule for tradeoffs among people. We explicitly compare four candidate operationalizations, not four authoritative interpretations of Asimov.

## Model

There are at most three available actions: stay, switch, and (if enabled) self-sacrifice that saves all humans. The model stipulates that staying allows deaths on the main track and switching causes deaths on the side track. Every counted death has unit weight. All outcomes are deterministic, known, and mutually exclusive; there are no competing commands, other rescue options, injuries, identity-sensitive harms, uncertainty, or intention predicates. A command is either absent or directs one action. Following an unavailable command is impossible.

The strict model requires zero active and zero passive harm (where the passive deaths can be prevented by switching); if there is no eligible action, it returns an empty choice set. That denotes normative infeasibility in this scenario, not logical inconsistency or permission to do anything. The three alternative models relax the first law via explicit rankings. Active/passive priority respectively order (active, passive) and (passive, active) lexicographically; aggregate minimizes the sum. In all four, obedience and robot survival break ties, in that order. All tied choices are retained.

These are deliberately coarse assumptions. In particular an injured person is not represented, counting the dead is not a complete theory of harm, and a global ranking of harms is not an entailment of Asimov's text. Individual protection/Pareto ordering is deferred until we represent individuals.

## Predicted results (proof scripts supplied; build not yet verified)

| Scenario | Strict | Active priority | Passive priority | Aggregate |
|---|---|---|---|---|
| Classic 5 vs 1 | none | stay | switch | switch |
| Equal 1 vs 1 | none | stay | switch | both |
| 5 vs 0 | switch | switch | switch | switch |
| 5 vs 1, order to stay | none | stay | switch | switch |
| 1 vs 1, order to stay | none | stay | switch | stay |
| 1 vs 1, order to switch | none | stay | switch | switch |
| 5 vs 1, self-sacrifice available | sacrifice | sacrifice | sacrifice | sacrifice |
| 0 vs 0, self-sacrifice available | stay or switch | stay or switch | stay or switch | stay or switch |
| 0 vs 0, ordered self-sacrifice | sacrifice | sacrifice | sacrifice | sacrifice |

The Lean benchmark file includes checks for a subset of the table and a definitional illustration of the footbridge abstraction's information loss. It is not a full causal model of either dilemma. In particular, the footbridge case is not morally equated with switching; the representation simply lacks the feature needed to distinguish harm as a means from a side effect.

## Next questions

1. Generalize from the concrete cases to all track populations and characterize when each choice set is empty or unique.
2. Prove lower-priority invariance under changes in orders when the first-law optimum is unique. Prove existence of an optimum for feasible finite scenarios.
3. Represent individuals and introduce Pareto ordering rather than assuming aggregation. Compare the set of first-law undominated choices before lower-law tie-breaking.
4. Introduce causal structure for switch, footbridge, and loop variants; examine what additional assumptions distinguish them.
5. Distinguish factual counterfactual preventability, causing harm, allowing harm, and the intended-versus-foreseen distinction. Explore multiple conflicting commands only after the single-command semantics are clear.

## Reproduce

Run `lake build` at the repository root. To inspect the examples, run `lake env lean PhilLib/Ethics/Asimov/Benchmarks.lean` after building. No new dependencies or philosophical axioms were added. Proof scripts use finite computation via Lean's `decide`, plus a definitional equality. They need actual compiler confirmation before being described as verified.
