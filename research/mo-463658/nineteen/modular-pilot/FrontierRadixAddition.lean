module
public import Std

@[expose] public section

set_option autoImplicit false

namespace MO463658.FrontierCounter.RadixAddition

/-- Least significant digit first. -/
def encode (base : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x + base * encode base xs

def decode (base : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | count + 1, word => word % base :: decode base count (word / base)

theorem decode_encode (base : Nat) (positive : 0 < base) (digits : List Nat)
    (bounded : ∀ d ∈ digits, d < base) :
    decode base digits.length (encode base digits) = digits := by
  induction digits with
  | nil => rfl
  | cons x xs ih =>
    have small := bounded x (.head _)
    simp only [List.length_cons, encode, decode, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt small,
      Nat.add_mul_div_left _ _ positive, Nat.div_eq_of_lt small, Nat.zero_add]
    exact congrArg (List.cons x) (ih (fun d member => bounded d (.tail _ member)))

theorem encode_zip_add (base : Nat) (xs ys : List Nat) (length : xs.length = ys.length) :
    encode base (List.zipWith (· + ·) xs ys) = encode base xs + encode base ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys <;> simp_all [encode]
  | cons x xs ih =>
    cases ys with
    | nil => simp at length
    | cons y ys =>
      simp only [List.zipWith_cons_cons, encode, ih _ (Nat.succ.inj length), Nat.mul_add]
      omega

/-- A single kernel integer addition validates all non-overflowing components. -/
theorem decode_add (base : Nat) (positive : 0 < base) (xs ys : List Nat)
    (length : xs.length = ys.length)
    (noCarry : ∀ d ∈ List.zipWith (· + ·) xs ys, d < base) :
    decode base (List.zipWith (· + ·) xs ys).length (encode base xs + encode base ys) =
      List.zipWith (· + ·) xs ys := by
  rw [← encode_zip_add base xs ys length]
  exact decode_encode base positive _ noCarry

#print axioms decode_encode
#print axioms encode_zip_add
#print axioms decode_add

end MO463658.FrontierCounter.RadixAddition
