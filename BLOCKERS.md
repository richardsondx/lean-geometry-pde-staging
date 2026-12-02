# Review blockers

Every open blocker between this staging repo and a Mathlib merge.
Each blocker names its owner and its current state.
First written 1 Dec 2026, from the staging plan draft, refreshed
against the reviewer-ease checklist the same day.

## Ruling blockers: a Mathlib maintainer or trusted reviewer decides

1. Design ruling not yet given.
   Owner: Mathlib maintainers. State: not sought.
   The Zulip draft is prepared. Richardson posts it in his own
   words; Mathlib bans LLM-written posts. The ruling covers the
   four open decisions below (items 2 to 5).
2. Migration shape for the Riemannian API.
   Owner: unassigned, waits on the design ruling. State: open.
   Is `Bundle.ContMDiffRiemannianMetric` replaced by the (n, 0)
   case of the general structure, or kept and wrapped?
3. Signature encoding, data versus predicate.
   Owner: design ruling. State: open.
   The code carries signature (p, q) as data. The alternative is a
   `HasSignature` predicate on a signature-free structure.
4. Curvature naming.
   Owner: design ruling. State: open.
   The code uses `riemannComponents`, `ricciComponents`, and
   `scalarCurvature`. The RFC naming list now says so; the earlier
   proposals `riemannCurvature` and `ricciTensor` are not names in
   the code.
5. Sobolev build order.
   Owner: design ruling. State: open.
   The work built weak derivatives first, under the swap the RFC
   itself allows. The RFC text now records the swap. A ruling
   confirms the order or sends it back to Bessel first.

## Project blockers: this project owns the fix

6. Musical isomorphisms missing from the code.
   Owner: this project. State: not built.
   No `flatEquiv` and no `sharp` exist in the library. The RFC
   states them as design. PR set 1 cannot open without them.
7. File splits not done.
   Owner: this project. State: not split.
   `KerrMetric.lean` runs 6472 lines and `SobolevEmbeddings.lean`
   runs 1047 lines, against the review guide rule of thumb of
   about 1000 lines per file. `EnergyCurrents.lean` runs 979
   lines, at the edge. Split in dependency order before the PRs.
8. Header pass not done.
   Owner: this project. State: not done.
   Copyright headers, the `module` token, and module docstrings
   are inconsistent across files. `SobolevSlice.lean` carries the
   full Mathlib shape. `SobolevSpace.lean` has none of it.
9. Docstring metadata not stripped.
   Owner: this project. State: not stripped.
   Module docstrings carry internal run names and baseline labels:
   "stage2-mathlib-geometry-phase3-bridge-01" in
   `SobolevSlice.lean`, "stage2-mathlib-geometry-phase3-embeddings-01"
   in `SobolevSpace.lean`, and restore notes dated by run. Strip
   them in the header pass. Keep the statement lists.
10. Version-suffixed file not merged.
    Owner: this project. State: not merged.
    `SobolevUnweightedV03.lean` must merge into
    `SobolevUnweighted.lean` before any PR. Mathlib takes one
    canonical file per topic.
11. Linter counts not yet measured on the staged tree.
    Owner: this project. State: not run.
    The Mathlib linter set must report no errors on every file
    before a PR. The source CI reports warning counts only.
12. Rename pass for curvature names.
    Owner: this project. State: waiting on the ruling (item 4).
    If the ruling picks other names, one rename pass lands before
    PR set 3.
13. Axiom check output for the staged tree not yet produced.
    Owner: this project. State: pending the first CI run here.
    The source library state sits in AXIOM-CHECK.md. CI runs
    `AxiomCheck.lean` on every push in this repo.
14. Import coverage of the root file.
    Owner: this project. State: open.
    `PseudoRiemannian.lean` imports 13 of the 27 library files by
    name; the rest build through the library glob. In Mathlib
    shape, `lake exe mk_all` must import every file from the root.

## Notes

- Test and showcase files (`MinkowskiTest.lean`, `SphereTest.lean`,
  `SphereTestSpherical.lean`, `Showcase.lean`) stay in this repo as
  evidence. They do not enter Mathlib PRs.
- Route A (merge) waits on item 1. This staging repo is Route B:
  it closes checklist item 48 of the source repo with the blockers
  listed, and it does not block Route A.
