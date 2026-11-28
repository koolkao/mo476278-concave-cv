# MathOverflow 476278: (f(M) − E f(X)) / sd f(X) ≤ (M − E X) / sd X for every concave f, with a Lean proof

**Status (v0.1.0, preliminary, 28 November 2026):** answer to MathOverflow 476278. The inequality is **known for
non-decreasing f** (Lorenz-order theory: Fellman 1976, Jakobsson 1976, Kakwani 1977; see `NOTE.md`); this package
gives an elementary proof that needs no monotonicity, the equality case, and a Lean 4 / Mathlib proof of the
finitely supported case. Referee: Fable (Anthropic) on the mathematics, verdict FIXABLE, all fixes applied
(`reviews/math-fable-referee.md`). The Lean files have not yet been refereed. Further reviews and a fuller literature
check may lead to corrected versions. A Left to Solve statement for this question (PR #15282 on
GuillaumeBAUD-coder/open-math-agents) is open and not yet merged.

## 1. The question and the result

MathOverflow [476278](https://mathoverflow.net/questions/476278) (Alireza Bakhtiari, 3 August 2024; no answers when
checked on 28 November 2026): for f : ℝ → ℝ₊ concave, non-decreasing and positive, and X supported on
0 ≤ x₁ ≤ … ≤ xₙ, is (f(xₙ) − E f(X)) / sd f(X) ≤ (xₙ − E X) / sd X?

**Answer: yes.** More generally, let f be concave on an interval I, X an I-valued random variable with E X² and
E f(X)² finite, and M ∈ I with X ≤ M a.s. If both variances are positive, then

    (f(M) − E f(X)) / sd f(X)  ≤  (M − E X) / sd X,

with equality iff f(X) = f(M) − κ(M − X) a.s. for some κ > 0. Monotonicity, positivity, a finite support and
M ∈ supp X are not needed; concavity and X ≤ M are (counterexamples in `NOTE.md`). The proof is a chord-slope
inequality, a Chebyshev-type covariance step with an independent copy, and a square completion.

## 2. How to check

Lean (Lean v4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, the v4.33.1 release used by Left to Solve CI):

```sh
lake exe cache get   # downloads the prebuilt Mathlib
lake build           # builds MO476278.lean and Check.lean
```

The build prints `#print axioms` for the main theorems; each reports only `[propext, Classical.choice, Quot.sound]`.
Neither file contains `sorry`, `admit`, `axiom` or `native_decide`. `BUILD-LOG.txt` records a from-scratch build.

Numerics (Python 3 with numpy): `python3 code/t476278.py`, `python3 code/t476278b.py`.

## 3. The Lean statements

- `MO476278.main`: for any finite index type, weights `p i ≥ 0` with `∑ p i = 1`, points `x i ≤ M`, and `f` concave
  on a set containing `M` and every `x i`, the inequality with expectations and variances written as finite sums.
  With Lean's `x / 0 = 0` no variance hypotheses are needed.
- `MO476278.mo476278`: the question's literal hypotheses (`x : Fin (n+1) → ℝ` non-negative and monotone, `M = xₙ`,
  `f` concave, non-decreasing and non-negative on `[0, ∞)`).
- `Check.lean` restates both from the question text and prints the axioms.

Not formalized: the general (non-finitely-supported) case, the equality case, the remarks.

## 4. Contents

| Path | What it is |
|---|---|
| `NOTE.md` | the answer: theorem, proof, equality case, remarks, credits |
| `MO476278.lean`, `Check.lean` | the Lean proof and the restatement |
| `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` | the Lake project, pinned to Mathlib v4.33.1 |
| `BUILD-LOG.txt` | a from-scratch build |
| `code/` | random numerical checks |
| `reviews/` | the Fable referee report (on the first draft; all required fixes applied) |

## 5. Authorship, AI disclosure, license

- Ming-Chih Kao (Stanford University, GitHub @koolkao).
- The proof, the Lean code, the scripts and this text were written by Claude Code agents (Anthropic) directed by the
  author. Fable (Anthropic) refereed the mathematics.
- The author is responsible for the work.
- License: Apache-2.0 (`LICENSE`). The question is quoted from MathOverflow (CC BY-SA 4.0).
- Cite: see `CITATION.cff`.
