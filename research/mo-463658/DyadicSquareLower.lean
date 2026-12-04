import SquareLowerCount

set_option autoImplicit false

namespace MO463658.StripCrop

open MO463658.FiniteExitCounting MO463658.FiniteFiberAssignments MO463658.FrontierDecay

private theorem pow_add_one_bound (d n : Nat) :
    (d+1+n)*d^n ≤ (d+1)^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have compare : (d+1+(n+1))*d ≤ (d+1)*(d+1+n) := by
      let a := d+1+n
      change (a+1)*d ≤ (d+1)*a
      rw [Nat.add_mul a 1 d, Nat.add_mul d 1 a, Nat.one_mul, Nat.one_mul, Nat.mul_comm d a]
      exact Nat.add_le_add_left (by dsimp [a]; omega) _
    calc
      _ = (d+1+(n+1))*d*d^n := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ ((d+1)*(d+1+n))*d^n := Nat.mul_le_mul_right _ compare
      _ = (d+1)*((d+1+n)*d^n) := by rw [Nat.mul_assoc]
      _ ≤ (d+1)*((d+1)^(n+1)) := Nat.mul_le_mul_left _ ih
      _ = _ := (Nat.mul_comm _ _).trans (Nat.pow_succ _ _).symm

private theorem fraction_bound {d n factor : Nat} (enough : factor*(d+1) ≤ n) :
    factor*d^n ≤ (d+1)^n := by
  apply Nat.le_of_mul_le_mul_right (c := d+1) _ (by omega)
  calc
    _ = (factor*(d+1))*d^n := by ac_rfl
    _ ≤ (d+1+n)*d^n := Nat.mul_le_mul_right _ (Nat.le_trans enough (by omega))
    _ ≤ (d+1)^(n+1) := pow_add_one_bound d n
    _ = _ := Nat.pow_succ _ _

private theorem column_scale {n r factor : Nat} (enough : factor * 2^(2*r+1) ≤ n) :
    factor * (2^(2*r+2)-2)^n ≤ 2^(n*(2*r+2)) := by
  let b := 2^(2*r+1)
  have hb : 0 < b := Nat.pow_pos (by decide)
  have e : 2^(2*r+2) = 2*b := by
    rw [show 2*r+2 = (2*r+1)+1 by omega, Nat.pow_succ]
    exact Nat.mul_comm b 2
  have sub : 2*b-2 = 2*(b-1) := by omega
  have h := fraction_bound (d := b-1) (n := n) (factor := factor)
    (by simpa only [show b-1+1 = b by omega] using enough)
  rw [show b-1+1 = b by omega] at h
  rw [e, sub, Nat.mul_pow, Nat.mul_comm n (2*r+2), Nat.pow_mul, e, Nat.mul_pow]
  calc
    _ = 2^n*(factor*(b-1)^n) := by ac_rfl
    _ ≤ 2^n*b^n := Nat.mul_le_mul_left _ h

/-- A quarter of the integer binary logarithm is a lower radius for
the source crossing with high probability. -/
def dyadicLowerRadius (n : Nat) : Nat := n.log2 / 4

open Classical in
/-- The probability of crossing at this lower radius is at most one
part in two to the power of the chosen radius, in the source-square model. -/
theorem square_success_tally_dyadic (n : Nat) (hn : 16 ≤ n) :
    2^(dyadicLowerRadius n) *
      tally (colorings (translatedSquareSites n (dyadicLowerRadius n)) (fun _ => false))
        (fun c => decide (boundedCrossing
          (sourceColoring (n := n) (dyadicLowerRadius n) c) (dyadicLowerRadius n))) ≤ 2^(n*n) := by
  let k := n.log2
  let r := dyadicLowerRadius n
  have nz : n ≠ 0 := by omega
  have big : 4 ≤ k := (Nat.le_log2 nz).2 hn
  have below := Nat.log2_self_le nz
  have ksmall : k + 2 ≤ 2^k := by
    obtain ⟨a, he⟩ := Nat.exists_eq_add_of_le big
    rw [he]
    clear he big nz below r k
    induction a with
    | zero => decide
    | succ a ih =>
      rw [show 4+a.succ = (4+a)+1 by omega, Nat.pow_succ]
      omega
  have small : k + 2 ≤ n := Nat.le_trans ksmall below
  have div : r = k/4 := rfl
  have fit : r < n/2 := by omega
  have top : n/2+r+1 ≤ n := by omega
  have factor : 2^r * 2^(2*r+1) ≤ n := by
    rw [← Nat.pow_add]
    exact Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : r+(2*r+1) ≤ k)) below
  let outside := n*n - n*(2*r+2)
  have shape : n*(2*r+2) ≤ n*n := Nat.mul_le_mul_left n (by omega)
  have same : 2^(n*(2*r+2)) * 2^outside = 2^(n*n) := by
    rw [← Nat.pow_add, show n*(2*r+2)+outside = n*n by omega]
  calc
    _ ≤ 2^r * ((2^(2*r+2)-2)^n * 2^outside) :=
      Nat.mul_le_mul_left _ (square_success_tally n r fit top)
    _ = (2^r * (2^(2*r+2)-2)^n) * 2^outside := (Nat.mul_assoc _ _ _).symm
    _ ≤ 2^(n*(2*r+2)) * 2^outside := Nat.mul_le_mul_right _ (column_scale factor)
    _ = _ := same

#print axioms square_success_tally_dyadic

end MO463658.StripCrop
