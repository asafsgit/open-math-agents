import Std

set_option autoImplicit false

namespace MO463658.RectangleFlux

private def columnFlux (a b : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => columnFlux a b k + a k * (b (k+1) - b k)

private theorem flux_eq_of_same_edge (a a' b : Nat → Int) (k : Nat)
    (edge : ∀ j < k, a j * (b (j+1) - b j) = a' j * (b (j+1) - b j)) :
    columnFlux a b k = columnFlux a' b k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [columnFlux, columnFlux, ih (fun j hj => edge j (by omega)), edge k (by omega)]

private theorem flux_difference (a b c : Nat → Int) (k : Nat)
    (vertical : ∀ j < k, a (j+1) * (b (j+1) - c (j+1)) =
      a j * (b (j+1) - c (j+1))) :
    columnFlux a b (k+1) - columnFlux a c (k+1) =
      a k * (b (k+1) - c (k+1)) - a 0 * (b 0 - c 0) := by
  induction k with
  | zero =>
      simp only [columnFlux, Int.mul_sub]
      omega
  | succ k ih =>
      have next := vertical k (by omega)
      have prev := ih (fun j hj => vertical j (by omega))
      rw [show columnFlux a b (k+1+1) =
        columnFlux a b (k+1) + a (k+1) * (b (k+1+1) - b (k+1)) from rfl,
        show columnFlux a c (k+1+1) =
        columnFlux a c (k+1) + a (k+1) * (c (k+1+1) - c (k+1)) from rfl]
      simp only [Int.mul_sub] at next prev ⊢
      omega

private theorem constant_flux (a b : Nat → Int) (z : Int) (k : Nat)
    (constant : ∀ j < k, a j = z) :
    columnFlux a b k = z * (b k - b 0) := by
  induction k with
  | zero => simp [columnFlux]
  | succ k ih =>
      rw [columnFlux, ih (fun j hj => constant j (by omega)), constant k (by omega)]
      simp only [Int.mul_sub]
      omega

/-- A pair of markings with opposite terminal values has an edge on which
both markings change. The hypotheses encode that no such edge exists. -/
theorem no_disjoint_cut_marks (w h : Nat) (a b : Nat → Nat → Int)
    (left : ∀ j < h+2, a 0 j = 1) (right : ∀ j < h+2, a (w+1) j = 0)
    (bottom : ∀ x ≤ w, b x 0 = 1) (top : ∀ x ≤ w, b x (h+2) = 0)
    (horizontal : ∀ x ≤ w, ∀ j < h+2,
      a x j * (b x (j+1) - b x j) = a (x+1) j * (b x (j+1) - b x j))
    (vertical : ∀ x < w, ∀ j < h+1,
      a (x+1) (j+1) * (b x (j+1) - b (x+1) (j+1)) =
        a (x+1) j * (b x (j+1) - b (x+1) (j+1))) : False := by
  have shift (x : Nat) (hx : x < w) :
      columnFlux (a x) (b x) (h+2) = columnFlux (a (x+1)) (b (x+1)) (h+2) := by
    rw [flux_eq_of_same_edge _ _ _ _ (horizontal x (by omega))]
    have balance := flux_difference (a (x+1)) (b x) (b (x+1)) (h+1) (vertical x hx)
    rw [top x (by omega), top (x+1) (by omega),
      bottom x (by omega), bottom (x+1) (by omega)] at balance
    simpa using (Int.sub_eq_zero.mp (by simpa using balance))
  have transport (x : Nat) (hx : x ≤ w) :
      columnFlux (a 0) (b 0) (h+2) = columnFlux (a x) (b x) (h+2) := by
    induction x with
    | zero => rfl
    | succ x ih => exact (ih (by omega)).trans (shift x (by omega))
  have zero := transport w (by omega)
  rw [constant_flux _ _ 1 _ left, top 0 (by omega), bottom 0 (by omega),
    flux_eq_of_same_edge _ _ _ _ (horizontal w (by omega)), constant_flux _ _ 0 _ right] at zero
  simp at zero

#print axioms no_disjoint_cut_marks

end MO463658.RectangleFlux
