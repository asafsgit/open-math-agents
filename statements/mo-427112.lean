import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Algebra.Polynomial.Basic

/-
MO-427112, MathArt (2022):
https://mathoverflow.net/questions/427112/an-inequality-for-integrals-involving-laguerre-polynomials

For every positive integer n and real k >= n, the stated reciprocal-Laguerre
integral is strictly below 1. At n = 0 the expression is exactly 1, so the
positive-degree range (including the source's n = 2,3,...) is essential.

Mathlib has no Laguerre polynomial in the pinned revision. We use the standard
three-term recurrence, factorial-scaled to avoid divisions, then divide by n!.
This is the ordinary alpha = 0 Laguerre polynomial at -x, equivalently
sum_{j=0}^n binomial(n,j) * x^j / j!, as in the source. See DLMF 18.9.1,
Table 18.9.1 (alpha = 0, replace x by -x), and DLMF 18.5.12.
https://dlmf.nist.gov/18.9.T1
https://dlmf.nist.gov/18.5.E12

Formalization: Asaf Steier (asafsgit), assisted by OpenAI Codex (GPT-6).
-/

open Polynomial Real Set MeasureTheory
noncomputable section
namespace OMA.S_mo_427112

/-- `scaledLaguerreNeg n` is `n! L_n(-X)`, using the standard Laguerre recurrence. -/
def scaledLaguerreNeg : ℕ → ℝ[X]
  | 0 => 1
  | 1 => X + 1
  | n + 2 => (X + C (2 * (n : ℝ) + 3)) * scaledLaguerreNeg (n + 1) - C ((n + 1 : ℝ)^2) * scaledLaguerreNeg n

/-- The ordinary Laguerre polynomial evaluated at `-x`.
The numerator is `n! * L_n(-x)` by the standard Laguerre recurrence. -/
def Lneg (n : ℕ) (x : ℝ) := (scaledLaguerreNeg n).eval x / (n.factorial : ℝ)

theorem main : ∀ (n : ℕ), 0 < n → ∀ (k : ℝ), (n : ℝ) ≤ k →
    Real.Gamma (k+1) / ((n.factorial : ℝ) * Real.Gamma (k-n+1)^2) *
      (∫ x in Ioi 0, Real.exp (-x) * x^(k-n) / Lneg n x) < 1 := by
  sorry

end OMA.S_mo_427112
