import MO476278

/-!
# Independent restatements for MathOverflow 476278

The statements below are written out from the question text, with expectations and standard deviations spelled
out as finite sums (the law of `X` is given by weights `p i ≥ 0` summing to `1` on the points `x i`), and are proved
by the theorems of `MO476278.lean`.
-/

namespace MO476278Check

open Finset

/-- General form: any concave `f : ℝ → ℝ`, any finitely supported `X`, any upper bound `M` of its values
(monotonicity, positivity and `M ∈ supp X` are not needed). Lean's `x / 0 = 0` covers zero variances. -/
theorem general (n : ℕ) (x p : Fin n → ℝ) (hp : ∀ i, 0 ≤ p i) (h1 : ∑ i, p i = 1) (M : ℝ)
    (hM : ∀ i, x i ≤ M) (f : ℝ → ℝ) (hf : ConcaveOn ℝ Set.univ f) :
    (f M - ∑ i, p i * f (x i)) / Real.sqrt (∑ i, p i * (f (x i) - ∑ j, p j * f (x j)) ^ 2) ≤
      (M - ∑ i, p i * x i) / Real.sqrt (∑ i, p i * (x i - ∑ j, p j * x j) ^ 2) :=
  MO476278.main p x hp h1 M hM f hf (Set.mem_univ _) (fun _ => Set.mem_univ _)

/-- The question as asked: points `0 ≤ x₀ ≤ … ≤ xₙ`, `f` concave, non-decreasing and non-negative on `[0, ∞)`,
`M = xₙ`. -/
theorem as_asked (n : ℕ) (x : Fin (n + 1) → ℝ) (hx0 : ∀ i, 0 ≤ x i) (hmono : Monotone x)
    (p : Fin (n + 1) → ℝ) (hp : ∀ i, 0 ≤ p i) (h1 : ∑ i, p i = 1)
    (f : ℝ → ℝ) (hf : ConcaveOn ℝ (Set.Ici 0) f) (hfm : MonotoneOn f (Set.Ici 0))
    (hfpos : ∀ t, 0 ≤ t → 0 ≤ f t) :
    (f (x (Fin.last n)) - ∑ i, p i * f (x i)) /
        Real.sqrt (∑ i, p i * (f (x i) - ∑ j, p j * f (x j)) ^ 2) ≤
      (x (Fin.last n) - ∑ i, p i * x i) / Real.sqrt (∑ i, p i * (x i - ∑ j, p j * x j) ^ 2) :=
  MO476278.mo476278 n x hx0 hmono p hp h1 f hf hfm hfpos

end MO476278Check

#print axioms MO476278Check.general
#print axioms MO476278Check.as_asked
#print axioms MO476278.main
