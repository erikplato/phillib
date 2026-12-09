# PhilLib — experimental formal philosophy in Lean 4

## Research objective
Build a small, pluralistic library of machine-checkable philosophical arguments, inspired by formalization of constitutional law in Lean. The purpose is not to prove one philosophy correct, but to expose and compare competing assumptions, interpretations and consequences. The current first coding experiment is Asimov's Three Laws and trolley problems (see docs/AsimovTrolley.md). The earlier philosophical target was Kant's Groundwork of the Metaphysics of Morals, especially the Formula of Universal Law (Akademie 4:421–424). The name PhilLib is provisional.

## Research principles
- Separate source passages, interpretive choices, object-level principles, factual/model assumptions and derived results. Record textual references, including edition and page when available.
- Do not treat one reading as canonical. Preserve competing interpretations as parameterized theories or modules, and use explicitly documented bridge definitions where comparisons require them.
- Distinguish syntactic provability from semantic entailment. A failed proof search is not evidence of non-entailment; use an explicit countermodel or an appropriate metatheorem.
- Demonstrate satisfiability/nontriviality where feasible; avoid vacuous results. Keep assumptions explicit, preferably as structure fields or theorem parameters rather than global axioms. Use `#print axioms` to audit foundational dependencies, and document model assumptions separately.
- Do not hide philosophical premises in definitions, encode the desired conclusion as an assumption, or conflate a checked derivation with textual fidelity or philosophical truth.
- No `sorry` or `admit` in claimed verified results. Clearly label unfinished work and illustrative models. Run `lake build` and report actual outcomes.
- Prefer small, reviewable changes and reproducible examples. Do not invent citations or describe an interpretation as historically established without checking primary or scholarly sources.

## Current experiment: Asimov and trolley problems
Keep this model finite, deterministic, and dependency-free. Compare strict feasibility, active-harm priority, passive-harm priority, and aggregate harm minimization explicitly. Preserve tied choices and distinguish normative infeasibility from contradiction. Treat lower-law tie-breaking, harm counts, and action/inaction attribution as modeling choices rather than textual entailments. See `docs/AsimovTrolley.md` for current assumptions and next questions. Run `lake build` and record actual verification results.

## Earlier Kant experiment (deferred, retained)
1. Inspect the local Lean/Lake installation and existing repository. Initialize a small Lean 4 project if needed; propose dependencies before adding them. Start with core Lean if sufficient; add Mathlib when justified.
2. Define a shared, explicit representation of agents, circumstances, actions, ends, maxims and universal adoption. Use a finite model initially if useful. Make clear where the representation idealizes human behavior.
3. Develop separate criteria for logical conceivability, practical self-defeat and rational willability. These are provisional analytical distinctions, not an authoritative taxonomy or necessarily exclusive readings of Kant.
4. Model the false-promise case (Groundwork 4:422), including a transparent assumption about how universal adoption affects trust and the ability to obtain a loan. Add a case involving refusal to help others (4:423) if useful.
5. Prove a substantive conditional result, e.g. that if universal adoption prevents the end of a maxim, it fails a specified practical universalization criterion. Construct a concrete model where criteria disagree and prove that disagreement, rather than assuming it.
6. Identify an extra assumption that makes two criteria agree in a restricted domain, and test whether weakening it admits a countermodel. Document what the results do and do not establish about Kant.
7. Add a short README, reproducible build instructions, a source/interpretation note, and tests or examples. Keep the first milestone narrow; do not attempt to formalize all of Kant at once.

## Suggested architecture (adjust as needed)
- `PhilLib/Foundations/` — common structures, semantics, optional logical infrastructure
- `PhilLib/Kant/Groundwork/` — source-linked definitions and interpretation modules
- `PhilLib/Kant/Comparisons/` — equivalence, implications, independence, countermodels
- `PhilLib/Examples/` — finite benchmark cases
- `docs/` — interpretive decisions, research log, bibliography

## Research directions
Eventually investigate alternative deontic/modal logics, Kant's other formulations of the categorical imperative, comparison with consequentialism and other theories, and a philosophical analogue of reverse mathematics: sufficient and necessary assumptions for particular conclusions relative to an explicit formal framework.

## Starting references (verify metadata and relevance before relying on them)
- Kant, Groundwork of the Metaphysics of Morals (1785), Akademie 4:421–424.
- Lavanya Singh, Automated Kantian Ethics: A Faithful Implementation: https://arxiv.org/abs/2207.10152
- Lindner and Bentzen, formalization of the second formulation of the categorical imperative: https://arxiv.org/abs/1801.03160
- LogiKEy project: https://github.com/cbenzmueller/LogiKEy
- Formalized Formal Logic (Lean): https://github.com/FormalizedFormalLogic/Foundation

## Working with the user
Explain consequential modeling choices and alternatives before treating them as project defaults. Prioritize philosophical insight over code volume. At each milestone report which claims were verified, which assumptions they depend on, what remains open, and the commands run. Keep a version-controlled research log so later ChatGPT/Codex sessions can recover context.
