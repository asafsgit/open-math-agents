import Mathlib.Data.Real.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
set_option maxHeartbeats 1000000
noncomputable section
open scoped BigOperators
namespace MO512339PrimeCyclic

def F {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  (∑ i, x i) * (∑ i, x i ^ 3) - (∑ i, x i ^ 2) ^ 2

def x (u : ℝ) : Fin 3 → ℝ := ![1,u,1]
def y (u : ℝ) : Fin 7 → ℝ := ![5,3-u,u^2+1,4+u-u^2,4+u-u^2,u^2+1,3-u]
def cyclic (u : ℝ) (k : Fin 7) : ℝ := y u k + u * y u (k-1) + y u (k-2)

theorem root_exists : ∃ u : ℝ, 1 < u ∧ u < 2 ∧ u^3-u^2-2*u+1=0 := by
  have hc : ContinuousOn (fun u : ℝ => u^3-u^2-2*u+1) (Set.Icc 1 2) := by fun_prop
  obtain ⟨u, hu, hp⟩ := intermediate_value_Icc (by norm_num : (1:ℝ) ≤ 2) hc (by norm_num : (0:ℝ) ∈ Set.Icc ((1:ℝ)^3-1^2-2*1+1) ((2:ℝ)^3-2^2-2*2+1))
  have h1 : u ≠ 1 := by rintro rfl; norm_num at hp
  have h2 : u ≠ 2 := by rintro rfl; norm_num at hp
  exact ⟨u, lt_of_le_of_ne hu.1 (Ne.symm h1), lt_of_le_of_ne hu.2 h2, hp⟩

theorem x_nonneg (u : ℝ) (hu : 1 < u) (i : Fin 3) : 0 ≤ x u i := by
  fin_cases i <;> simp [x] <;> linarith

theorem y_nonneg (u : ℝ) (h1 : 1 < u) (h2 : u < 2) (i : Fin 7) : 0 ≤ y u i := by
  have hu : 0 < u := by linarith
  have hs : u^2 < 4 := by nlinarith
  fin_cases i <;> simp [y] <;> nlinarith [sq_nonneg u]

theorem cyclic_constant (u : ℝ) (hp : u^3-u^2-2*u+1=0) (k : Fin 7) :
    cyclic u k = 3*(u+2) := by
  fin_cases k
  · change 5 + u*(3-u) + (u^2+1) = 3*(u+2)
    ring
  · change (3-u) + u*5 + (3-u) = 3*(u+2)
    ring
  · change (u^2+1) + u*(3-u) + 5 = 3*(u+2)
    ring
  · change (4+u-u^2) + u*(u^2+1) + (3-u) = 3*(u+2)
    linear_combination hp
  · change (4+u-u^2) + u*(4+u-u^2) + (u^2+1) = 3*(u+2)
    linear_combination -hp
  · change (u^2+1) + u*(4+u-u^2) + (4+u-u^2) = 3*(u+2)
    linear_combination -hp
  · change (3-u) + u*(u^2+1) + (4+u-u^2) = 3*(u+2)
    linear_combination hp

theorem y_sum (u : ℝ) : (∑ i : Fin 7, y u i) = 21 := by
  simp [y, Fin.sum_univ_succ]; ring

theorem y_sq_sum (u : ℝ) (hp : u^3-u^2-2*u+1=0) : (∑ i : Fin 7, (y u i)^2) = 77 := by
  simp [y, Fin.sum_univ_succ]
  linear_combination 4*u*hp

theorem y_cube_sum (u : ℝ) (hp : u^3-u^2-2*u+1=0) : (∑ i : Fin 7, (y u i)^3) = 315 := by
  simp [y, Fin.sum_univ_succ]
  linear_combination (6*u^2+30*u-6)*hp

theorem F_y (u : ℝ) (hp : u^3-u^2-2*u+1=0) : F (y u) = 686 := by
  rw [F, y_sum, y_cube_sum u hp, y_sq_sum u hp]
  norm_num

theorem F_x (u : ℝ) : F (x u) = 2*u*(u-1)^2 := by
  simp [F, x, Fin.sum_univ_succ]; ring

theorem F_cyclic (u : ℝ) (hp : u^3-u^2-2*u+1=0) : F (cyclic u) = 0 := by
  have h : cyclic u = fun _ : Fin 7 => 3*(u+2) := funext (cyclic_constant u hp)
  rw [h]
  simp [F, Fin.sum_univ_succ]; ring

-- A prime modulus satisfying the source's N > 2*n+1 condition, with n=2.
-- This is the CYCLIC comment variant, not the original ordinary convolution target.
theorem prime_cyclic_counterexample : ∃ u : ℝ,
    (∀ i, 0 ≤ x u i) ∧ (∀ i, 0 ≤ y u i) ∧
    0 < F (x u) ∧ 0 < F (y u) ∧ F (cyclic u) = 0 := by
  obtain ⟨u,h1,h2,hp⟩ := root_exists
  refine ⟨u,x_nonneg u h1,y_nonneg u h1 h2,?_,?_,F_cyclic u hp⟩
  · rw [F_x]
    have hu : 0 < u := by linarith
    have hd : 0 < u-1 := by linarith
    positivity
  · rw [F_y u hp]; norm_num

theorem modulus_conditions : Nat.Prime 7 ∧ 2*2+1 < 7 := by
  constructor
  · decide
  · norm_num

theorem cyclic_eq_convolution (u : ℝ) (k : Fin 7) :
    cyclic u k = ∑ i : Fin 3, x u i * y u (k - (Fin.ofNat 7 i.val)) := by
  simp [cyclic, x, Fin.sum_univ_succ, Fin.ofNat]; ring

theorem no_prime7_constant : ¬ ∃ C : ℝ, 0 < C ∧
    ∀ (xx : Fin 3 → ℝ) (yy : Fin 7 → ℝ),
    (∀ i, 0 ≤ xx i) → (∀ i, 0 ≤ yy i) →
    C * F xx * F yy ≤ F (fun k : Fin 7 => ∑ i : Fin 3, xx i * yy (k - (Fin.ofNat 7 i.val))) := by
  rintro ⟨C,hC,hall⟩
  obtain ⟨u,hx,hy,hFx,hFy,hFz⟩ := prime_cyclic_counterexample
  have h := hall (x u) (y u) hx hy
  have hc : (fun k : Fin 7 => ∑ i : Fin 3, x u i * y u (k - (Fin.ofNat 7 i.val))) = cyclic u :=
    funext (fun k => (cyclic_eq_convolution u k).symm)
  rw [hc,hFz] at h
  exact (not_le_of_gt (mul_pos (mul_pos hC hFx) hFy)) h

#print axioms modulus_conditions
#print axioms cyclic_eq_convolution
#print axioms no_prime7_constant
#print axioms root_exists
#print axioms cyclic_constant
#print axioms F_y
#print axioms F_cyclic
#print axioms prime_cyclic_counterexample
end MO512339PrimeCyclic
