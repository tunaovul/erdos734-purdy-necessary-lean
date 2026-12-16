import FormalConjectures.ErdosProblems.«734»

/-!
# Necessary conditions for the Erdős–Purdy problem (Erdős #734): the statement

Erdős #734 (the Erdős–Purdy conjecture) asks for non-trivial pairwise balanced designs on `n`
points in which every block size occurs `O(√n)` times. This statement says what any such design
must look like.

Fix `C > 0` and `ε > 0`. For all large `n`, in every non-trivial pairwise balanced design on `n`
points in which every block size occurs at most `C √n` times,
(1) every block has at most `((3/2)(C/3)^{1/3} + ε) √n` points, and
(2) every point lies on at least `((3/C)^{1/3} - ε) √n` blocks.

The statement reuses google-deepmind/formal-conjectures
`FormalConjectures/ErdosProblems/734.lean` @ 54914c8e4fcb429392af49d784274db329ae9feb: the design
notion `Finset.IsPairwiseBalancedDesign` (every block has at least 2 points, every 2-set lies in
exactly one block), the non-triviality condition `∀ e ∈ H, e.card < n`, and the multiplicity bound
`({e ∈ H | e.card = t}.card : ℝ) ≤ C * Real.sqrt n`, with the same quantifier `∀ᶠ n in atTop`.

For `C < 3` no such design exists for large `n`, so the statement then holds vacuously (the proof
does not use this). It is a necessary-conditions theorem, not an existence claim.
-/

open Filter

namespace Erdos734PurdyNecessary

def statement : Prop :=
  ∀ C : ℝ, 0 < C → ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
    ∀ H : Finset (Finset (Fin n)), H.IsPairwiseBalancedDesign →
      (∀ e ∈ H, e.card < n) →
      (∀ t : ℕ, ({e ∈ H | e.card = t}.card : ℝ) ≤ C * Real.sqrt n) →
      (∀ e ∈ H, (e.card : ℝ) ≤ (3 / 2 * (C / 3) ^ ((1 : ℝ) / 3) + ε) * Real.sqrt n) ∧
      (∀ x : Fin n, ((3 / C) ^ ((1 : ℝ) / 3) - ε) * Real.sqrt n ≤ ({e ∈ H | x ∈ e}.card : ℝ))

/- Sanity checks. -/

/-- At `C = 3` the two constants are `3/2` and `1`. -/
example : (3 / 2 * ((3 : ℝ) / 3) ^ ((1 : ℝ) / 3)) = 3 / 2 ∧ ((3 : ℝ) / 3) ^ ((1 : ℝ) / 3) = 1 := by
  norm_num

end Erdos734PurdyNecessary
