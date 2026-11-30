import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
noncomputable section
namespace MO512339Tensor

def D (s t q : ℝ) : ℝ := s*t-q^2

theorem tensor_identity (sx tx qx sy ty qy : ℝ) :
    D (sx*sy) (tx*ty) (qx*qy) =
    D sx tx qx * D sy ty qy + D sx tx qx * qy^2 + D sy ty qy * qx^2 := by
  unfold D
  ring

theorem tensor_bound (sx tx qx sy ty qy : ℝ)
    (hx : 0 ≤ D sx tx qx) (hy : 0 ≤ D sy ty qy) :
    D sx tx qx * D sy ty qy ≤ D (sx*sy) (tx*ty) (qx*qy) := by
  rw [tensor_identity]
  exact le_trans (le_add_of_nonneg_right (by positivity)) (le_add_of_nonneg_right (by positivity))

-- x=y=(1,2). Tensor entries (1,2,2,4); convolution entries (1,4,4).
theorem input_defect : D (1+2) (1^3+2^3) (1^2+2^2) = 2 := by norm_num [D]
theorem tensor_defect : D (1+2+2+4) (1^3+2^3+2^3+4^3) (1^2+2^2+2^2+4^2) = 104 := by norm_num [D]
theorem convolution_defect : D (1+4+4) (1^3+4^3+4^3) (1^2+4^2+4^2) = 72 := by norm_num [D]
theorem merging_decreases :
    D (1+4+4) (1^3+4^3+4^3) (1^2+4^2+4^2) <
    D (1+2+2+4) (1^3+2^3+2^3+4^3) (1^2+2^2+2^2+4^2) := by
  rw [convolution_defect,tensor_defect]
  norm_num

#print axioms tensor_identity
#print axioms tensor_bound
#print axioms merging_decreases
end MO512339Tensor
