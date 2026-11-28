# Erdős #64 for Minimum Degree ≥ 4 and Diameter ≤ 3 (Lean 4)

A complete, machine-checked Lean 4 formalization of Murat Can Temeller's October 2026 partial result on **Erdős Problem #64** (the [Erdős–Gyárfás conjecture](https://www.erdosproblems.com/64)):

> **Theorem.** Every finite simple graph $G$ with minimum degree $\delta(G) \ge 4$ and diameter at most $3$ contains a simple cycle of length $4$ or $8$, and therefore contains a cycle of length $2^k$ for some $k \ge 2$.

This extends Avery Carr's diameter-2 theorem ([arXiv:2508.19302](https://arxiv.org/abs/2508.19302)) to diameter $\le 3$ for graphs with minimum degree at least $4$.

**Registered on Palomar** as [PALOMAR-2026-11-28-000017](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-28-000017) (commit `2fa0db3`), after `lake comparator` with Lean's kernel, NanoDa and con-ron and Palomar's automated review of the statements.

## Main Theorems (`Erdos64Diam3.lean`)

```lean
theorem Erdos64Diam3.exists_cycle_four_or_eight_of_edist_le_three
    {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hdiam : ∀ u v : V, G.edist u v ≤ 3) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ (c.length = 4 ∨ c.length = 8)

theorem Erdos64Diam3.exists_cycle_four_or_eight_of_ediam_le_three
    {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hediam : G.ediam ≤ 3) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ (c.length = 4 ∨ c.length = 8)

theorem Erdos64Diam3.exists_cycle_four_or_eight_of_connected_diam_le_three
    {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hconn : G.Connected) (hdiam : G.diam ≤ 3) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ (c.length = 4 ∨ c.length = 8)

theorem Erdos64Diam3.erdos_64_of_minDegree_ge_four_ediam_le_three
    {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hediam : G.ediam ≤ 3) :
    ∃ (k : ℕ) (v : V) (c : G.Walk v v), k ≥ 2 ∧ c.IsCycle ∧ c.length = 2 ^ k

theorem Erdos64Diam3.erdos_64_of_minDegree_ge_four_connected_diam_le_three
    {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hconn : G.Connected) (hdiam : G.diam ≤ 3) :
    ∃ (k : ℕ) (v : V) (c : G.Walk v v), k ≥ 2 ∧ c.IsCycle ∧ c.length = 2 ^ k
```

### Formalization Note on Mathlib's `SimpleGraph.diam`
In Mathlib, `G.diam := G.ediam.toNat` evaluates to `0` on disconnected graphs (where `G.ediam = ⊤`). Therefore the mathematically faithful hypothesis "diameter at most 3" is stated as `G.ediam ≤ 3` (equivalently `G.Connected ∧ G.diam ≤ 3`, or `∀ u v, G.edist u v ≤ 3`). For an empty vertex type `V`, `G.minDegree = 0 < 4`, so `hmin` cannot hold and the theorems are vacuously true.

## Verification & Axioms

Pinned toolchain: `leanprover/lean4:v4.36.0` with Mathlib pinned at commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

```bash
lake exe cache get   # optional: fetch prebuilt Mathlib oleans
lake build
```

`AxiomCheck.lean` is part of `defaultTargets` and uses `#guard_msgs` to assert at build time that all five theorems depend strictly on `[propext, Classical.choice, Quot.sound]`. The project contains zero `sorry`, zero `native_decide`, and zero custom axioms.

## Statement file and Comparator

`Challenge.lean` restates the five theorems using only Mathlib definitions, with `sorry` in place of proofs. `comparator.json` tells Lean's Comparator to check that the proofs in `Erdos64Diam3.lean` prove exactly those statements using only `propext`, `Classical.choice` and `Quot.sound`. `formalization.yaml` records sources, authorship and AI use in the [formalization.yaml](https://github.com/mathlib-initiative/formalization.yaml) format. The layout follows the [Palomar registry](https://palomar-registry.org/) template, and the GitHub Actions workflow runs the same checks (`scripts/verify-comparator.sh` needs Linux with `bubblewrap`).

## Provenance & Credits
* **Mathematical proof:** Murat Can Temeller (`murican` / `@zey9310`, with Claude Opus 5.5), posted 2026-10-02 as `proof-claim-383` on [erdosproblems.com/forum/thread/64/proof-claims](https://www.erdosproblems.com/forum/thread/64/proof-claims) ([zey9310/zey9310-math#1](https://github.com/zey9310/zey9310-math/issues/1)).
* **Lean 4 formalization:** David I. Goldstick ([ORCID 0009-0000-3722-2887](https://orcid.org/0009-0000-3722-2887)), 2026-11-27.

### AI use
Temeller's proof claim states that the theorem, proof and computations were produced with Claude Opus 5.5 (Anthropic). This formalization was produced with the AI coding agent `verifex` (Antigravity CLI, Gemini 4 Neon) under the direction of David I. Goldstick, who is responsible for it. The Lean kernel checks the proof; whether the Lean statements match the intended theorem can be reviewed in `Erdos64Diam3.lean`.

## How to cite
Goldstick, D. I. (2026). *Lean 4 Formalization of Temeller's Erdős #64 Partial Result (δ ≥ 4, diam ≤ 3)*. Zenodo. https://doi.org/10.5281/zenodo.24603414 (all versions). See also [`CITATION.cff`](CITATION.cff).

## License
Apache-2.0. See [LICENSE](LICENSE).
