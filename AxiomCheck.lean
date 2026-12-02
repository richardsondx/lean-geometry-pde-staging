import PseudoRiemannian

-- Axiom check for headline theorems. CI runs this file on every
-- push and fails the job if `sorryAx` appears in the output.
-- Expected: only `propext`, `Classical.choice`, and `Quot.sound`.

#print axioms minkowski_leviCivita
#print axioms sobolevBridge_proved
#print axioms KerrMetric.kerrRicci_eq_zero
