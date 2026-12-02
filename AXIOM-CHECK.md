# Axiom check

State as of 1 Dec 2026.

## Source library state

- The source repo (richardsondx/lean-geometry-pde) sets one
  acceptance bar for every checklist item: Lean exit 0, no sorry,
  axioms only `propext`, `Classical.choice`, and `Quot.sound`.
  Its checklist stands at 46 of 48 under that bar
  (docs/CHECKLIST.md in the source repo).
- The bridge file, `PseudoRiemannian/SobolevSlice.lean` in its
  restored form, passed an independent axiom probe on 1 Dec 2026:
  every probe line listed only the three standard axioms, with no
  `sorryAx`. The same run compiled the full root build at exit 0
  against the live carrier files.

## Staged tree state

- The Lean files in this repo match the live source tree file by
  file. Sizes were checked against the live tree listing on
  1 Dec 2026 and matched exactly.
- This repo runs its own axiom check in CI on every push:
  `.github/workflows/lean.yml` runs `AxiomCheck.lean`, which
  prints the axioms of headline theorems, and fails the job if
  `sorryAx` appears in the output.
- The first CI run on this repo is pending at staging time.
  Its output replaces this note's pending line once it lands.
  See BLOCKERS.md item 13.
