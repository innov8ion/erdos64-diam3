module

public import Mathlib.Combinatorics.SimpleGraph.Diam
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.Paths

/-!
# Erdős Problem #64 for minimum degree at least 4 and diameter at most 3

The statements proved in this repository, using only Mathlib's definitions.

Erdős Problem #64 (the Erdős–Gyárfás conjecture) asks whether every finite graph with minimum
degree at least 3 contains a cycle whose length is a power of 2. Murat Can Temeller (October
2026, erdosproblems.com proof claim 383) proved the special case below: every finite simple graph
with minimum degree at least 4 and diameter at most 3 contains a cycle of length 4 or 8.

*Formalization notes.*
* `G.minDegree` is Mathlib's minimum degree. For an empty vertex type it is `0`, so the
  hypothesis `G.minDegree ≥ 4` cannot hold and the theorems are vacuously true there.
* Mathlib's `G.diam` is `G.ediam.toNat`, which is `0` for a disconnected graph. "Diameter at
  most 3" is therefore stated as `G.ediam ≤ 3`, as `∀ u v, G.edist u v ≤ 3`, or as
  `G.Connected ∧ G.diam ≤ 3`; the three forms are equivalent.
* A cycle is a closed walk `c : G.Walk v v` with `c.IsCycle`, Mathlib's notion of a simple
  cycle (length at least 3, no repeated vertices or edges).
-/

public section

namespace Erdos64Diam3

variable {V : Type*} [Fintype V]

/-- Every finite simple graph with minimum degree at least 4 in which any two vertices are at
distance at most 3 contains a cycle of length 4 or 8. -/
theorem exists_cycle_four_or_eight_of_edist_le_three
    (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hdiam : ∀ u v : V, G.edist u v ≤ 3) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ (c.length = 4 ∨ c.length = 8) := by
  sorry

/-- The same statement with the hypothesis "diameter at most 3" written as `G.ediam ≤ 3`. -/
theorem exists_cycle_four_or_eight_of_ediam_le_three
    (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hediam : G.ediam ≤ 3) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ (c.length = 4 ∨ c.length = 8) := by
  sorry

/-- The same statement for a connected graph with `G.diam ≤ 3`. -/
theorem exists_cycle_four_or_eight_of_connected_diam_le_three
    (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hconn : G.Connected) (hdiam : G.diam ≤ 3) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ (c.length = 4 ∨ c.length = 8) := by
  sorry

/-- Consequently such a graph has a cycle of length `2 ^ k` for some `k ≥ 2`: the conclusion of
Erdős Problem #64 (`G.ediam ≤ 3` form). -/
theorem erdos_64_of_minDegree_ge_four_ediam_le_three
    (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hediam : G.ediam ≤ 3) :
    ∃ (k : ℕ) (v : V) (c : G.Walk v v), k ≥ 2 ∧ c.IsCycle ∧ c.length = 2 ^ k := by
  sorry

/-- The conclusion of Erdős Problem #64 for a connected graph with `G.diam ≤ 3`. -/
theorem erdos_64_of_minDegree_ge_four_connected_diam_le_three
    (G : SimpleGraph V) [DecidableRel G.Adj]
    (hmin : G.minDegree ≥ 4) (hconn : G.Connected) (hdiam : G.diam ≤ 3) :
    ∃ (k : ℕ) (v : V) (c : G.Walk v v), k ≥ 2 ∧ c.IsCycle ∧ c.length = 2 ^ k := by
  sorry

end Erdos64Diam3

end
