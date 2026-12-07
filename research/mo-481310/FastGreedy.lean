import IndexedGreedy

set_option autoImplicit false

namespace MO481310.Indexed

def usedMask : List Nat → Nat
  | [] => 0
  | a :: rest => 2 ^ a ||| usedMask rest

theorem testBit_usedMask (xs : List Nat) (m : Nat) :
    (usedMask xs).testBit m = true ↔ m ∈ xs := by
  induction xs with
  | nil => simp [usedMask]
  | cons a xs ih =>
    rw [usedMask, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, ih]
    rw [decide_eq_true_eq, List.mem_cons, eq_comm (a := a)]

theorem coprime_prod_iff (m : Nat) (xs : List Nat) :
    m.Coprime xs.prod ↔ ∀ a ∈ xs, m.Coprime a := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.prod_cons, List.mem_cons, forall_eq_or_imp, ← ih]
    refine ⟨?_, fun h => h.1.mul_right h.2⟩
    intro h
    constructor
    · have hd := Nat.gcd_dvd_gcd_of_dvd_right m (Nat.dvd_mul_right a xs.prod)
      change m.gcd (a * xs.prod) = 1 at h
      exact Nat.dvd_one.mp (h ▸ hd)
    · have hd := Nat.gcd_dvd_gcd_of_dvd_right m (Nat.dvd_mul_left xs.prod a)
      change m.gcd (a * xs.prod) = 1 at h
      exact Nat.dvd_one.mp (h ▸ hd)

def fastAccepts (used product last m : Nat) : Bool :=
  decide (0 < m) && !(used.testBit m) && (Nat.gcd (m * last + 1) product == 1)

theorem fastAccepts_iff (h : List Nat) (m : Nat) :
    fastAccepts (usedMask h) h.prod (h.headD 1) m = true ↔ Eligible h m := by
  simp only [fastAccepts, Bool.and_eq_true_iff, decide_eq_true_eq, beq_iff_eq,
    Eligible, and_assoc]
  have absent : (!(usedMask h).testBit m) = true ↔ m ∉ h := by
    simp only [Bool.not_eq_true', ← testBit_usedMask h m]
    cases (usedMask h).testBit m <;> decide
  rw [absent]
  exact and_congr_right (fun _ => and_congr_right (fun _ => coprime_prod_iff _ _))

/-- Check the supplied holes and cover every smaller index with their mask or the
mask of values already used. Zero is included because it is never eligible. -/
def holesCheck (used product last a : Nat) (holes : List Nat) : Bool :=
  let smaller := 2 ^ a - 1
  fastAccepts used product last a &&
    (((used ||| usedMask holes) &&& smaller) == smaller) &&
    holes.all (fun m => !fastAccepts used product last m)

theorem holesCheck_sound (h : List Nat) (a : Nat) (holes : List Nat)
    (checked : holesCheck (usedMask h) h.prod (h.headD 1) a holes = true) :
    LeastEligible h a := by
  simp only [holesCheck, Bool.and_eq_true_iff, beq_iff_eq] at checked
  refine ⟨(fastAccepts_iff h a).mp checked.1.1, ?_⟩
  intro m below admissible
  have bit := congrArg (fun n : Nat => n.testBit m) checked.1.2
  simp only [Nat.testBit_and, Nat.testBit_or, Nat.testBit_two_pow_sub_one,
    decide_eq_true below, Bool.and_true, Bool.or_eq_true] at bit
  rcases bit with used | listed
  · exact admissible.2.1 ((testBit_usedMask _ _).mp used)
  · have rejected := List.all_eq_true.mp checked.2 m ((testBit_usedMask _ _).mp listed)
    rw [(fastAccepts_iff h m).mpr admissible] at rejected
    contradiction

def fastChecks (used product last : Nat) : List (Nat × List Nat) → Bool
  | [] => true
  | (a, holes) :: rest =>
    holesCheck used product last a holes &&
    fastChecks (2 ^ a ||| used) (a * product) a rest

theorem fastChecks_sound (h : List Nat) (steps : List (Nat × List Nat))
    (checked : fastChecks (usedMask h) h.prod (h.headD 1) steps = true) :
    ValidExtension h (steps.map Prod.fst) := by
  induction steps generalizing h with
  | nil => trivial
  | cons data xs ih =>
    rcases data with ⟨a, holes⟩
    obtain ⟨thisStep, rest⟩ := Bool.and_eq_true_iff.mp checked
    refine ⟨holesCheck_sound h a holes thisStep, ?_⟩
    apply ih (a :: h)
    simpa only [usedMask, List.prod_cons, List.headD_cons] using rest

#print axioms testBit_usedMask
#print axioms coprime_prod_iff
#print axioms holesCheck_sound
#print axioms fastChecks_sound

end MO481310.Indexed
