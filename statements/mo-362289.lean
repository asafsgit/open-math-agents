import Mathlib.Probability.Distributions.Beta
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-
MO-362289, Holden Lee (2020), alternate formulation (2):
https://mathoverflow.net/questions/362289
Formalization: Asaf Steier (asafsgit), assisted by OpenAI Codex (GPT-6).

The product beta measure represents independent draws. All finite positive
sample sizes and nonnegative weights summing to one are included. Mathlib's
normalized beta density supplies the omitted normalization constant in the
source, which does not change logarithmic derivatives. A density is a
nonnegative measurable function giving the actual weighted-sum law. Local
positivity and differentiability specify the classical meaning of the displayed
second logarithmic derivative; they do not assume its value or bound. We state
formulation (2), not the source's stronger global formulation (1) or its claimed
equivalence. The body is a placeholder for human translation review.
-/
open MeasureTheory ProbabilityTheory
open scoped ENNReal
namespace OMA.S_mo_362289
noncomputable def averageLaw (n : ℕ) (w : Fin n → ℝ) : Measure ℝ :=
  Measure.map (fun x : Fin n → ℝ => ∑ i, w i * x i)
    (Measure.pi (fun _ : Fin n => betaMeasure (1/2) (1/2)))

def regularAtCenter (q : ℝ → ℝ) : Prop :=
  (∃ ε : ℝ, 0 < ε ∧ ∀ x : ℝ, |x-1/2| < ε →
    0 < q x ∧ DifferentiableAt ℝ (fun t => Real.log (q t)) x) ∧
  DifferentiableAt ℝ (deriv (fun t => Real.log (q t))) (1/2)

theorem main : ∀ (n : ℕ), 0 < n → ∀ (w : Fin n → ℝ),
    (∀ i, 0 ≤ w i) → (∑ i, w i) = 1 → ∀ (q : ℝ → ℝ),
    Measurable q → (∀ x, 0 ≤ q x) →
    averageLaw n w = volume.withDensity (fun x => ENNReal.ofReal (q x)) →
    regularAtCenter q → -(deriv (deriv (fun x => Real.log (q x))) (1/2)) ≥ -4 := by
  sorry
end OMA.S_mo_362289
