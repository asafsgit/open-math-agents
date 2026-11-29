import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Data.Rat.Cast.Order

/-
MathOverflow 353659, user42804 (2020):
https://mathoverflow.net/questions/353659

The source asks whether D(J-J_j)(ybar,0)>0. We use its finite Taylor
polynomials through degree m=n(n+1), the order of D. Each f_i is linear
and homogeneous, so omitted terms have degree >m and contribute zero
after m differentiations and evaluation at zero. The retained powers of
f_i have coefficients y_i^(r+1)/(r+1)! in J and y_i^(r+2)/(r+2)! in
the distinguished factor of J_j. All ybar_i are integers, so this constant
term is rational; its positivity is the same over the reals.

Indices are zero-based. We use n>=2, as in the linked source question.
This is the differential-expression question itself, not a replacement
by the allegedly equivalent polytope integral from MO 353415.
Formalization: Asaf Steier (asafsgit), assisted by OpenAI Codex.
-/

open Finset MvPolynomial
noncomputable section
namespace OMA.S_mo_353659

def linearForm (n : ℕ) (i : Fin n) : MvPolynomial (Fin n) ℚ :=
  2 * X i - ∑ j : Fin n, if j.val + 1 = i.val ∨ i.val + 1 = j.val then X j else 0

def height (n : ℕ) (i : Fin n) : ℚ := (i.val + 1) * (n - i.val) + 1

def factor (n : ℕ) (i : Fin n) (shift : ℕ) : MvPolynomial (Fin n) ℚ :=
  ∑ r ∈ range (n * (n + 1) + 1),
    C (height n i ^ (r + shift) / (Nat.factorial (r + shift) : ℚ)) * linearForm n i ^ r

def J (n : ℕ) : MvPolynomial (Fin n) ℚ := ∏ i : Fin n, factor n i 1

def Jsub (n : ℕ) (j : Fin n) : MvPolynomial (Fin n) ℚ :=
  ∏ i : Fin n, factor n i (if i = j then 2 else 1)

def directional (n : ℕ) (i j : Fin n) (p : MvPolynomial (Fin n) ℚ) :=
  ∑ k : Fin n, if i ≤ k ∧ k ≤ j then pderiv k p else 0

def operatorD (n : ℕ) (p : MvPolynomial (Fin n) ℚ) : MvPolynomial (Fin n) ℚ :=
  ((List.finRange n).flatMap fun i =>
    ((List.finRange n).filter fun j => i ≤ j).map fun j => (i,j)).foldl
      (fun q ij => directional n ij.1 ij.2 (directional n ij.1 ij.2 q)) p

theorem main : ∀ n : ℕ, 2 ≤ n → ∀ j : Fin n,
    0 < constantCoeff (operatorD n (J n - Jsub n j)) := by
  sorry

end OMA.S_mo_353659
