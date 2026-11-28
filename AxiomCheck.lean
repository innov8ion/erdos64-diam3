module

import Erdos64Diam3

/-!
# Axiom Audit for `Erdos64Diam3`

Verifies at build time that every headline theorem in `Erdos64Diam3` depends strictly
on the three standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with
no `sorryAx`, no `Lean.ofReduceBool` (`native_decide`), and no custom axioms.
-/

/-- info: 'Erdos64Diam3.exists_cycle_four_or_eight_of_edist_le_three' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Erdos64Diam3.exists_cycle_four_or_eight_of_edist_le_three

/-- info: 'Erdos64Diam3.exists_cycle_four_or_eight_of_ediam_le_three' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Erdos64Diam3.exists_cycle_four_or_eight_of_ediam_le_three

/-- info: 'Erdos64Diam3.exists_cycle_four_or_eight_of_connected_diam_le_three' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs in
#print axioms Erdos64Diam3.exists_cycle_four_or_eight_of_connected_diam_le_three

/-- info: 'Erdos64Diam3.erdos_64_of_minDegree_ge_four_ediam_le_three' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Erdos64Diam3.erdos_64_of_minDegree_ge_four_ediam_le_three

/-- info: 'Erdos64Diam3.erdos_64_of_minDegree_ge_four_connected_diam_le_three' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs in
#print axioms Erdos64Diam3.erdos_64_of_minDegree_ge_four_connected_diam_le_three
