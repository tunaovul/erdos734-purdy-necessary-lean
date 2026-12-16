import Erdos734PurdyNecessary

/-! Checks that `Erdos734PurdyNecessary.proof` proves `Erdos734PurdyNecessary.statement` and prints
the axioms the proof depends on. -/

theorem check : Erdos734PurdyNecessary.statement := Erdos734PurdyNecessary.proof

#print axioms check
