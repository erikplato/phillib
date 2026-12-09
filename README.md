# PhilLib

An experimental Lean 4 library for comparing philosophical arguments, assumptions, and interpretations. Inspired by formalizations of constitutional law, the goal is to make disagreement inspectable rather than to establish a canonical philosophy.

## Build

Install Lean using [elan](https://lean-lang.org/install/), then run `lake build` at the repository root. The toolchain is pinned; there are no third-party Lean dependencies. GitHub Actions is configured to build on pushes and pull requests.

## Research

**Active experiment:** [Asimov's Three Laws and trolley problems](docs/AsimovTrolley.md). Compare strict feasibility with active-harm priority, passive-harm priority, and aggregate harm minimization in a small deterministic model, then test the effect of orders and robot self-sacrifice. The original Kant experiment remains available.

- [AGENTS.md](AGENTS.md): instructions and context for contributors and Codex.
- [RESEARCH.md](RESEARCH.md): research questions, assumptions, and status.
- [REFERENCES.md](REFERENCES.md): primary texts and related research.
- [Universalization.lean](PhilLib/Kant/Groundwork/Universalization.lean): a deliberately limited first comparative experiment, not a canonical Kantian theory.

The earlier Kant question is whether conceivability and practical self-defeat can be separated, and what bridge principles connect them. The example is a toy semantic abstraction, not yet a reconstruction of Kant's false-promise argument. A checked proof validates an inference within its model, not textual fidelity or philosophical truth.

No license has been selected yet. The project owner should choose one before inviting outside contributions or licensing reuse.
