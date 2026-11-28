# MathOverflow 476278: the inequality holds for every concave f

*Ming-Chih Kao. Preliminary version 0.1.0, 28 November 2026. Written by Claude Code agents (Anthropic) directed by the
author, who is responsible for the content; the mathematics was refereed by Fable (Anthropic), report in `reviews/`.*

**Credits and novelty.** For non-decreasing f the inequality is a known consequence of the Lorenz-order theory of
inequality-accentuating transformations: a non-negative transformation g with g(x)/x non-decreasing increases the
Lorenz order, hence the coefficient of variation (J. Fellman, The effect of transformations of Lorenz curves,
*Econometrica* 44 (1976) 823–824, doi:10.2307/1913450; U. Jakobsson, On the measurement of the degree of progression,
*J. Public Econ.* 5 (1976) 161–168, doi:10.1016/0047-2727(76)90066-9; N. Kakwani, Applications of Lorenz curves in
economic analysis, *Econometrica* 45 (1977) 719–727, doi:10.2307/1911684; see also B. C. Arnold, *Majorization and the
Lorenz Order*, Springer 1987). We do not claim the inequality as new. What this note adds: an elementary
self-contained proof that does not need monotonicity (nor positivity, nor a finite support), the equality case, and a
Lean 4 / Mathlib proof of the finitely supported case. The extension to non-monotone f is a mild one (the same
single-crossing argument proves it).

MathOverflow [476278](https://mathoverflow.net/questions/476278) (Alireza Bakhtiari, 3 August 2024), "Inequality
involving concave monotonic function", had no answers or comments when checked on 28 November 2026.

**Question.** f : ℝ → ℝ₊ concave, non-decreasing, positive; X supported on 0 ≤ x₁ ≤ … ≤ xₙ. Is
  (f(xₙ) − E f(X)) / sd f(X)  ≤  (xₙ − E X) / sd X ?

**Answer: YES, and more generally:** monotonicity and positivity of f, finiteness of the support and
x₁ ≥ 0 are not needed.

## Theorem

**Theorem.** Let f : I → ℝ be concave on an interval I, let X be an I-valued random variable with
E X² < ∞, E f(X)² < ∞, and let M ∈ I with X ≤ M a.s. If Var X > 0 and Var f(X) > 0, then
  (f(M) − E f(X)) / sd f(X)  ≤  (M − E X) / sd X.            (★)
Equality holds iff there is κ > 0 with f(X) = f(M) − κ (M − X) a.s. (for finitely supported X: the points
(x, f(x)), x ∈ supp X, lie on one line of positive slope through (M, f(M))).
Cross-multiplied form (no variance hypotheses): (f(M) − E f(X))·sd X ≤ (M − E X)·sd f(X); if Var f(X) = 0 and
Var X > 0 then concavity forces f(M) − E f(X) ≤ 0 (this is the "x/0 = 0" version proved in Lean).

## Proof

Put Y = M − X ≥ 0 and W = f(M) − f(X). Then sd W = sd f(X), sd Y = sd X,
a := E W = f(M) − E f(X), c := E Y = M − E X ≥ 0.

*Step 0.* If a ≤ 0 the left side of (★) is ≤ 0 ≤ the right side. Assume a > 0. Since Var X > 0, Y is not
a.s. 0, so c > 0. Squaring, (★) ⇔ a² Var Y ≤ c² Var W ⇔ a² E Y² ≤ c² E W².

*Step 1 (chord slopes).* For two values Y = y ≥ y' = Y' ≥ 0 (if y = 0 then y' = 0, w = w' = 0 and all is 0),
for y > 0, with points u = M − y ≤ u' = M − y' ≤ M,
concavity at u' = λu + (1−λ)M, λ = y'/y, gives f(M) − f(u') ≤ λ (f(M) − f(u)), i.e. w' y ≤ y' w.
Hence for all pairs (y − y')(w y' − w' y) ≥ 0.

*Step 2 (Chebyshev).* With (Y',W') an independent copy,
  2 (E Y · E[YW] − E W · E Y²) = E[(Y − Y')(W Y' − W' Y)] ≥ 0,
so c·E[YW] ≥ a·E Y².

*Step 3 (square completion).* 0 ≤ E (cW − aY)² = c² E W² − 2ac E[YW] + a² E Y²
  ≤ c² E W² − 2a² E Y² + a² E Y²  (Step 2 and a ≥ 0: −2ac·E[YW] ≤ −2a²·E Y²),
i.e. c² E W² ≥ a² E Y². ∎

*Equality.* Equality forces E(cW − aY)² = 0, i.e. W = (a/c) Y a.s.; conversely W = κY with κ > 0 gives
equality since both sides equal E Y/sd Y. ∎

## Remarks
1. Reformulation: for Y ≥ 0 and φ convex with φ(0) = 0 and E φ(Y) > 0, CV(φ(Y)) ≥ CV(Y)
   (CV = coefficient of variation). For non-decreasing f this also follows from the classical chain
   star order ⇒ Lorenz order ⇒ CV order (φ(y)/y non-decreasing; see the references above) — for non-decreasing f the
   convex-order strengthening W/EW ≥_cx Y/EY holds. Our proof is elementary and does not need monotonicity.
2. Concavity cannot be dropped (f(x) = x² on {0,1,2}, X uniform, M = 2:
   RHS = 1/√(2/3) = 1.2247; f(X) ∈ {0,1,4}, E = 5/3, sd = √(26/9)=1.700,
   LHS = (4 − 5/3)/1.700 = 1.372 > 1.2247.)
3. M must bound X above (it need not be in the support): X uniform on {0, 2}, M = 1, f(x) = min(x, 1) gives
   LHS = 1 > RHS = 0.
4. (Remark of the referee.) The convex-order strengthening W/EW ≥_cx Y/EY holds whenever a > 0, without
   monotonicity: with U = Y/c and V = W/a = ψ(U), ψ convex with ψ(0) = 0, the difference ψ(u) − u changes sign once,
   and the usual single-crossing argument applies. Taking g(t) = t² recovers the theorem.

## Machine-checked part

`MO476278.lean` (Lean v4.33.1, Mathlib `0df444a`, axioms `propext`, `Classical.choice`, `Quot.sound` only):

- `MO476278.main`: (★), with the variances written as finite sums, for any finite index type, weights p ≥ 0 summing to 1,
  any M ≥ every point, any f concave on a set containing M and the points. With Lean's `x / 0 = 0` it needs no
  variance hypotheses.
- `MO476278.mo476278`: the question's literal hypotheses (points `0 ≤ x₀ ≤ … ≤ xₙ`, `M = xₙ`, f concave,
  non-decreasing, non-negative on `[0, ∞)`; the last two are not used).

`Check.lean` restates both from the question text. **Not formalized:** the general (non-finitely-supported) case,
the equality case and the remarks. The Lean files were not part of the referee's review.

## Numerical checks

`code/t476278.py` (concave non-decreasing piecewise-linear f, 2·10⁵ random laws) and `code/t476278b.py`
(non-monotone concave quadratics, 3·10⁵ random laws) print the smallest value of RHS − LHS found; it is 0 up to
rounding.
