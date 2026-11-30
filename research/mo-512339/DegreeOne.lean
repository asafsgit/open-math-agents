import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
namespace MO512339
 def f2 (a b : ℝ) := a*b*(a-b)^2
 def f3 (a b c : ℝ) := a*b*(a-b)^2 + a*c*(a-c)^2 + b*c*(b-c)^2
private theorem cert0 (b d u v : ℝ) (hb : 0 ≤ b) (hd : 0 ≤ d) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ f3 ((b + u)*(d + v)) (b*(d + v) + d*(b + u)) (b*d) - f2 (b + u) (b) * f2 (d + v) (d) := by
  have hid : f3 ((b + u)*(d + v)) (b*(d + v) + d*(b + u)) (b*d) - f2 (b + u) (b) * f2 (d + v) (d) = 4*b^4*d^4 + 8*b^4*d^3*v + 6*b^4*d^2*v^2 + 2*b^4*d*v^3 + 8*b^3*d^4*u + 10*b^3*d^3*u*v + 3*b^3*d^2*u*v^2 + b^3*d*u*v^3 + 6*b^2*d^4*u^2 + 3*b^2*d^3*u^2*v + 3*b^2*d*u^2*v^3 + b^2*u^2*v^4 + 2*b*d^4*u^3 + b*d^3*u^3*v + 3*b*d^2*u^3*v^2 + 4*b*d*u^3*v^3 + b*u^3*v^4 + d^2*u^4*v^2 + d*u^4*v^3 := by unfold f2 f3; ring
  rw [hid]
  positivity
private theorem cert1 (b d u v : ℝ) (hb : 0 ≤ b) (hd : 0 ≤ d) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ f3 (d*(b + u)) (b*d + (b + u)*(d + v)) (b*(d + v)) - f2 (b + u) (b) * f2 (d) (d + v) := by
  have hid : f3 (d*(b + u)) (b*d + (b + u)*(d + v)) (b*(d + v)) - f2 (b + u) (b) * f2 (d) (d + v) = 4*b^4*d^4 + 8*b^4*d^3*v + 6*b^4*d^2*v^2 + 2*b^4*d*v^3 + 8*b^3*d^4*u + 22*b^3*d^3*u*v + 21*b^3*d^2*u*v^2 + 7*b^3*d*u*v^3 + 6*b^2*d^4*u^2 + 21*b^2*d^3*u^2*v + 27*b^2*d^2*u^2*v^2 + 12*b^2*d*u^2*v^3 + b^2*u^2*v^4 + 2*b*d^4*u^3 + 7*b*d^3*u^3*v + 12*b*d^2*u^3*v^2 + 7*b*d*u^3*v^3 + b*u^3*v^4 + d^2*u^4*v^2 + d*u^4*v^3 := by unfold f2 f3; ring
  rw [hid]
  positivity
private theorem cert2 (b d u v : ℝ) (hb : 0 ≤ b) (hd : 0 ≤ d) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ f3 (b*(d + v)) (b*d + (b + u)*(d + v)) (d*(b + u)) - f2 (b) (b + u) * f2 (d + v) (d) := by
  have hid : f3 (b*(d + v)) (b*d + (b + u)*(d + v)) (d*(b + u)) - f2 (b) (b + u) * f2 (d + v) (d) = 4*b^4*d^4 + 8*b^4*d^3*v + 6*b^4*d^2*v^2 + 2*b^4*d*v^3 + 8*b^3*d^4*u + 22*b^3*d^3*u*v + 21*b^3*d^2*u*v^2 + 7*b^3*d*u*v^3 + 6*b^2*d^4*u^2 + 21*b^2*d^3*u^2*v + 27*b^2*d^2*u^2*v^2 + 12*b^2*d*u^2*v^3 + b^2*u^2*v^4 + 2*b*d^4*u^3 + 7*b*d^3*u^3*v + 12*b*d^2*u^3*v^2 + 7*b*d*u^3*v^3 + b*u^3*v^4 + d^2*u^4*v^2 + d*u^4*v^3 := by unfold f2 f3; ring
  rw [hid]
  positivity
private theorem cert3 (b d u v : ℝ) (hb : 0 ≤ b) (hd : 0 ≤ d) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ f3 (b*d) (b*(d + v) + d*(b + u)) ((b + u)*(d + v)) - f2 (b) (b + u) * f2 (d) (d + v) := by
  have hid : f3 (b*d) (b*(d + v) + d*(b + u)) ((b + u)*(d + v)) - f2 (b) (b + u) * f2 (d) (d + v) = 4*b^4*d^4 + 8*b^4*d^3*v + 6*b^4*d^2*v^2 + 2*b^4*d*v^3 + 8*b^3*d^4*u + 10*b^3*d^3*u*v + 3*b^3*d^2*u*v^2 + b^3*d*u*v^3 + 6*b^2*d^4*u^2 + 3*b^2*d^3*u^2*v + 3*b^2*d*u^2*v^3 + b^2*u^2*v^4 + 2*b*d^4*u^3 + b*d^3*u^3*v + 3*b*d^2*u^3*v^2 + 4*b*d*u^3*v^3 + b*u^3*v^4 + d^2*u^4*v^2 + d*u^4*v^3 := by unfold f2 f3; ring
  rw [hid]
  positivity
theorem degree_one (a b c d : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) :
    f2 a b * f2 c d ≤ f3 (a*c) (a*d+b*c) (b*d) := by
  apply sub_nonneg.mp
  rcases le_total b a with hba | hab
  · rcases le_total d c with hdc | hcd
    · convert cert0 b d (a-b) (c-d) hb hd (sub_nonneg.mpr hba) (sub_nonneg.mpr hdc) using 1 <;> unfold f2 f3 <;> ring
    · convert cert1 b c (a-b) (d-c) hb hc (sub_nonneg.mpr hba) (sub_nonneg.mpr hcd) using 1 <;> unfold f2 f3 <;> ring
  · rcases le_total d c with hdc | hcd
    · convert cert2 a d (b-a) (c-d) ha hd (sub_nonneg.mpr hab) (sub_nonneg.mpr hdc) using 1 <;> unfold f2 f3 <;> ring
    · convert cert3 a c (b-a) (d-c) ha hc (sub_nonneg.mpr hab) (sub_nonneg.mpr hcd) using 1 <;> unfold f2 f3 <;> ring
theorem f2_moments (a b : ℝ) : f2 a b = (a+b)*(a^3+b^3)-(a^2+b^2)^2 := by unfold f2; ring
theorem f3_moments (a b c : ℝ) : f3 a b c = (a+b+c)*(a^3+b^3+c^3)-(a^2+b^2+c^2)^2 := by unfold f3; ring
#print axioms degree_one
#print axioms f2_moments
#print axioms f3_moments
end MO512339
