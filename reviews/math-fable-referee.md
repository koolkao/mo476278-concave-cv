# Verdict: FIXABLE (trivially) — the theorem is true and the argument is sound, but Step 3 as written has a reversed inequality sign

I checked the mathematics by hand. The cited Lean and numerics files are not in the working directory, so I could not check them; those claims are unverified.

## Step-by-step check

**Step 0 — correct.** If a ≤ 0 then LHS ≤ 0 ≤ RHS. Since Y ≥ 0 and Var Y > 0, c > 0. The reduction a² Var Y ≤ c² Var W ⇔ a² EY² ≤ c² EW² is right, because the a²c² terms cancel.

**Step 1 — correct, one small gap.** λ = y'/y needs y > 0. The case y = 0 forces y' = 0 and w = w' = 0, so the inequality is 0 ≤ 0; say so in one clause. The convex combination and the resulting w'y ≤ y'w are right, and the product inequality for all pairs follows by symmetry.

**Step 2 — correct.** The expansion gives 2·EY·E[YW] − 2·EW·EY² as claimed. All four terms are integrable, since Y, W ∈ L² and the copies are independent. Concave f is Borel, so measurability is fine.

**Step 3 — the error.** The displayed chain reads

 0 ≤ E(cW − aY)² = c²EW² − 2ac·E[YW] + a²EY² **≥** c²EW² − 2a²EY² + a²EY².

Step 2 with a ≥ 0 gives −2ac·E[YW] ≤ −2a²EY², so the sign must be **≤**. As written, "0 ≤ A ≥ B" implies nothing about B. The corrected chain is

 0 ≤ E(cW − aY)² ≤ c²EW² − a²EY²,

which is the claim. This is a typo-level slip, but it sits at the decisive line.

**Equality — correct, with cosmetic issues.**
- **Logic:** With the corrected chain, equality forces E(cW − aY)² = 0. The converse is right. Equality with a ≤ 0 is impossible because RHS > 0.
- **Redundancy:** The condition "f(M) − E f(X) > 0" follows from the slope being positive, so it can be dropped.
- **Notation clash:** c is both EY and the slope. Rename the slope (the equality proof already uses κ).
- **Parenthetical is slightly false:** "for all x ∈ supp X" does not follow from "P_X-a.e." in general. A concave f can jump down at an endpoint of I. Example: I = [0,1], f(0) = −5, f(x) = x otherwise, X uniform, M = 1. Equality holds, but (0, f(0)) is off the line. The support also need not lie in I if I is not closed. The parenthetical is exact for finite support, or for atoms and interior points of I.

## Remarks

**Remark 1 — correct but undersold.** The reformulation is right. However, the convex-order strengthening does not need monotonicity either:

1. Put U = Y/c, V = W/a = ψ(U), so EU = EV = 1 and ψ(u)/u is non-decreasing (convexity plus ψ(0) = 0).
2. Then D(u) = ψ(u) − u changes sign once, from − to +, at some u₀.
3. For convex g, g(V) − g(U) ≥ g'(U)·D(U), and (g'(U) − g'(u₀))·D(U) ≥ 0.
4. Hence E g(V) − E g(U) ≥ g'(u₀)·E D(U) = 0.

So W/EW ≥_cx Y/EY holds whenever a > 0 (given integrability), and g(t) = t² recovers the theorem. Steps 2–3 of the proof are this argument specialised to g(t) = t². The sentence "for non-decreasing f the convex-order strengthening holds" is true but suggests a limitation that is not there. Lorenz and star order in the textbook sense do need W ≥ 0, which is what monotone f provides.

**Remark 2 — correct.** I recomputed: Var X = 2/3, Var f(X) = 17/3 − 25/9 = 26/9, LHS ≈ 1.373 > RHS ≈ 1.2247.

**Remark 3 — true but unsupported.** Add an example: X uniform on {0, 2}, M = 1, f(x) = min(x, 1) gives LHS = 1 > RHS = 0.

**Suggested improvement.** State the cross-multiplied form (f(M) − E f(X))·sd X ≤ (M − E X)·sd f(X). It holds with no variance hypotheses, since Var f(X) = 0 with Var X > 0 forces a ≤ 0 by concavity. This also justifies the "x/0 = 0" claim on paper, and it covers the 0/0 case in the original question when f is constant on the support.

## Novelty

This is not new in substance. For non-decreasing f it is the classical result that a non-negative transformation g with g(x)/x non-decreasing increases inequality in the Lorenz order, and hence the coefficient of variation:

- J. Fellman, "The effect of transformations on Lorenz curves," *Econometrica* 44 (1976), 823–824.
- U. Jakobsson, "On the measurement of the degree of progression," *J. Public Economics* 5 (1976), 161–168.
- N. Kakwani, "Applications of Lorenz curves in economic analysis," *Econometrica* 45 (1977), 719–727.
- B. C. Arnold, *Majorization and the Lorenz Order* (Springer, 1987), Ch. 4, on inequality-accentuating transformations.
- Barlow–Proschan (1975), for star-ordered distributions with equal means having ordered variances.

These citations, and the section numbers in the write-up (Shaked–Shanthikumar §4.B for the star order; Marshall–Olkin–Arnold Ch. 17 for the Lorenz order), are from memory. I believe they are right but did not look them up, so check them before posting.

The extension to non-monotone f, with W possibly negative, is not covered by the textbook Lorenz statements. It is a minor extension, since the same single-crossing argument proves it. A fair description is: an elementary self-contained proof of a known inequality, with a mild generalisation. That is fine as a MathOverflow answer, but it should not be presented as a new theorem.

## Required fixes

1. Flip "≥" to "≤" in Step 3.
2. Handle y = 0 in Step 1.
3. Rename the slope constant, drop the redundant condition, and correct the supp-X parenthetical.
4. Add a counterexample to Remark 3.
5. Optionally, upgrade Remark 1 to the general convex-order statement and add the Fellman/Jakobsson/Kakwani attribution.
