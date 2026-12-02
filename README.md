# lean-geometry-pde-staging

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT) [![Mathlib review](https://img.shields.io/badge/Mathlib_review-not_submitted-lightgrey)](https://github.com/richardsondx/lean-geometry-pde/blob/main/docs/CHECKLIST.md)

Staging repo for the Mathlib submission of the lean-geometry-pde library.
It holds the library in the shape Mathlib would receive it, with every
open review blocker listed in BLOCKERS.md.

## Review state

- This library is not merged into Mathlib.
- Mathlib does not endorse this repo.
- No Mathlib maintainer has ruled on the design yet.
- Review was first sought: not yet. As of 1 Dec 2026 the design
  discussion for the Lean Zulip `#mathlib` channel is prepared and
  not posted. The three design RFCs sit in docs/, with stale lines
  corrected on 1 Dec 2026.
- Source repo: https://github.com/richardsondx/lean-geometry-pde
  Its checklist stands at 46 of 48. The two open items are the
  Mathlib design ruling and the Mathlib merge.

## Contents

- `PseudoRiemannian/` and `PseudoRiemannian.lean`: the full library,
  byte-identical to the live source tree on 1 Dec 2026.
- `MAPPING.md`: where each file would land in Mathlib.
- `BLOCKERS.md`: every open review blocker, with owner and state.
- `docs/RFC_PseudoRiemannian.md`, `docs/RFC_Sobolev.md`,
  `docs/RFC_Conventions.md`: the design RFCs, stale lines corrected.
- `AXIOM-CHECK.md`: the axiom state of the library, dated.
- CI on every push: `lake build`, a sorry check, and an axiom check
  (`.github/workflows/lean.yml`, `AxiomCheck.lean`).

## Build

The project pins Mathlib v4.36.0 (see `lakefile.toml` and
`lean-toolchain`).

```sh
lake exe cache get
lake build
```

Acceptance for every library item: Lean exit 0, no sorry, axioms
only `propext`, `Classical.choice`, and `Quot.sound`.

## AI disclosure

This library was built with heavy AI assistance: Muse, run as
orchestrated agent runs with independent verification and judge
rulings against written acceptance predicates. Any Mathlib PR opened
from this staging repo will disclose the tools and how they were
used, and will carry the `LLM-generated` label, as Mathlib's Use of
AI policy requires. Richardson Dackam owns the submission and
answers design questions himself.
