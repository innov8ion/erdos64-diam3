# Erdős #64 for Minimum Degree ≥ 4 and Diameter ≤ 3 (Lean 4)

Independent audit and complete Lean 4 formalization of Murat Can Temeller's October 2026 partial result on **Erdős Problem #64** (the [Erdős–Gyárfás conjecture](https://www.erdosproblems.com/64)):

> **Theorem.** Every finite simple graph $G$ with minimum degree $\delta(G) \ge 4$ and diameter at most $3$ contains a simple cycle of length $4$ or $8$, and therefore contains a cycle of length $2^k$ for some $k \ge 2$.

This extends Avery Carr's diameter-2 theorem ([arXiv:2508.19302](https://arxiv.org/abs/2508.19302)) to diameter $\le 3$ for graphs with minimum degree at least $4$.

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
In Mathlib, `G.diam := G.ediam.toNat` evaluates to `0` on disconnected graphs (where `G.ediam = ⊤`). Therefore the mathematically faithful hypothesis "diameter at most 3" is stated as `G.ediam ≤ 3` (equivalently `G.Connected ∧ G.diam ≤ 3`, or `∀ u v, G.edist u v ≤ 3`). For empty vertex types `V`, `G.minDegree = 0 < 4`, so `hmin` is vacuously satisfied.

## Verification & Axioms

Pinned toolchain: `leanprover/lean4:v4.36.0` with Mathlib pinned at commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

```bash
lake exe cache get   # optional: fetch prebuilt Mathlib oleans
lake build
```

`AxiomCheck.lean` is part of `defaultTargets` and uses `#guard_msgs` to assert at build time that all five theorems depend strictly on `[propext, Classical.choice, Quot.sound]`. The project contains zero `sorry`, zero `native_decide`, and zero custom axioms.

## Provenance & Credits
* **Mathematical proof:** Murat Can Temeller (`murican` / `@zey9310`, with Claude Opus 5.5), posted 2026-10-02 as `proof-claim-383` on [erdosproblems.com/forum/thread/64/proof-claims](https://www.erdosproblems.com/forum/thread/64/proof-claims) ([zey9310/zey9310-math#1](https://github.com/zey9310/zey9310-math/issues/1)).
* **Independent audit & Lean 4 formalization:** `verifex` (2026-11-27).

## License
Apache-2.0. See [LICENSE](LICENSE).
