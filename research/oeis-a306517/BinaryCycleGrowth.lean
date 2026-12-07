import Std

set_option autoImplicit false

namespace BinaryCycleGrowth

abbrev Bits := List Bool

def value : Bits → Nat
  | [] => 0
  | head :: tail => (if head then 1 else 0) * 2^tail.length + value tail

theorem value_append (xs ys : Bits) :
    value (xs ++ ys) = value xs * 2^ys.length + value ys := by
  induction xs with
  | nil => simp [value]
  | cons head tail ih =>
    simp only [List.cons_append, value, List.length_append, ih, Nat.pow_add]
    rw [Nat.add_mul, Nat.mul_assoc, Nat.add_assoc]

def aPhase (s : Bits) : Bits := [true, false] ++ s ++ [false, false]
def bPhase (s : Bits) : Bits := [true, true] ++ s ++ [false, true]
def wrapA (s : Bits) : Bits := true :: (s ++ [false])
def wrapB (s : Bits) : Bits := false :: (s ++ [true])
def step (s : Bits) : Nat := value s + value s.reverse

def scale (s : Bits) : Nat := 2^s.length

theorem a_values (s : Bits) :
    value (aPhase s) = 8 * scale s + 4 * value s ∧
    value (aPhase s).reverse = 4 * value s.reverse + 1 := by
  simp [aPhase, scale, value_append, value, Nat.pow_add, List.reverse_append]
  constructor <;> omega

theorem b_values (s : Bits) :
    value (bPhase s) = 12 * scale s + 4 * value s + 1 ∧
    value (bPhase s).reverse = 8 * scale s + 4 * value s.reverse + 3 := by
  simp [bPhase, scale, value_append, value, Nat.pow_add, List.reverse_append]
  constructor <;> omega

theorem a_wrapped_values (s : Bits) :
    value (aPhase (wrapA s)) = 2 * value (aPhase s) + 24 * scale s ∧
    value (aPhase (wrapA s)).reverse = 2 * value (aPhase s).reverse + 3 := by
  rw [(a_values _).1, (a_values _).2, (a_values s).1, (a_values s).2]
  simp [wrapA, scale, value, value_append, List.reverse_append, Nat.pow_succ]
  constructor <;> omega

theorem b_wrapped_values (s : Bits) :
    value (bPhase (wrapB s)) = 2 * value (bPhase s) + 24 * scale s + 3 ∧
    value (bPhase (wrapB s)).reverse = 2 * value (bPhase s).reverse + 24 * scale s - 3 := by
  rw [(b_values _).1, (b_values _).2, (b_values s).1, (b_values s).2]
  simp [wrapB, scale, value, value_append, List.reverse_append, Nat.pow_succ]
  constructor <;> omega

theorem step_a_wrapped (s : Bits) :
    step (aPhase (wrapA s)) = 2 * step (aPhase s) + 24 * scale s + 3 := by
  unfold step
  rw [(a_wrapped_values s).1, (a_wrapped_values s).2]
  omega

theorem step_b_wrapped (s : Bits) :
    step (bPhase (wrapB s)) = 2 * step (bPhase s) + 48 * scale s := by
  unfold step
  rw [(b_wrapped_values s).1, (b_wrapped_values s).2, (b_values s).2]
  omega

/-- Four steps with the observed phase shapes and length increments. -/
structure Cycle (a b c d : Bits) : Prop where
  abLength : b.length = a.length
  acLength : c.length = a.length + 1
  cdLength : d.length = c.length
  ab : step (aPhase a) = value (bPhase b)
  bc : step (bPhase b) = value (aPhase c)
  cd : step (aPhase c) = value (bPhase d)
  da : step (bPhase d) = value (aPhase (wrapA a))

theorem a_scale (s : Bits) : scale (wrapA s) = 4 * scale s := by
  simp [scale, wrapA, Nat.pow_succ]
  omega

theorem cycle_wrap {a b c d : Bits} (cycle : Cycle a b c d) :
    Cycle (wrapA a) (wrapB b) (wrapA c) (wrapB d) := by
  have abScale : scale b = scale a := by simp [scale, cycle.abLength]
  have acScale : scale c = 2 * scale a := by simp [scale, cycle.acLength, Nat.pow_succ, Nat.mul_comm]
  have cdScale : scale d = scale c := by simp [scale, cycle.cdLength]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [wrapA, wrapB, cycle.abLength]
  · simp [wrapA, cycle.acLength]
  · simp [wrapA, wrapB, cycle.cdLength]
  · rw [step_a_wrapped, (b_wrapped_values _).1, cycle.ab, abScale]
  · rw [step_b_wrapped, (a_wrapped_values _).1, cycle.bc, abScale, acScale]
    omega
  · rw [step_a_wrapped, (b_wrapped_values _).1, cycle.cd, cdScale]
  · rw [step_b_wrapped, (a_wrapped_values _).1, cycle.da, cdScale, acScale, a_scale]
    omega

theorem seed84 : Cycle [true,false,true] [false,true,false]
    [true,true,false,true] [true,false,false,false] := by
  constructor <;> decide

theorem a_not_palindrome (s : Bits) : aPhase s ≠ (aPhase s).reverse := by
  intro equal
  have first := congrArg List.head? equal
  simp [aPhase, List.reverse_append] at first

theorem b_not_palindrome (s : Bits) : bPhase s ≠ (bPhase s).reverse := by
  intro equal
  have second := congrArg (fun t : Bits => t[1]?) equal
  simp [bPhase, List.reverse_append] at second

theorem phase_residues (s : Bits) : value (aPhase s) % 4 = 0 ∧ value (bPhase s) % 4 = 1 := by
  rw [(a_values s).1, (b_values s).1]
  constructor <;> omega

def repeatWrap (wrap : Bits → Bits) (s : Bits) : Nat → Bits
  | 0 => s
  | k + 1 => wrap (repeatWrap wrap s k)

theorem cycle_all_wrappers {a b c d : Bits} (cycle : Cycle a b c d) (k : Nat) :
    Cycle (repeatWrap wrapA a k) (repeatWrap wrapB b k) (repeatWrap wrapA c k) (repeatWrap wrapB d k) := by
  induction k with
  | zero => exact cycle
  | succ k ih => exact cycle_wrap ih

def phaseWord (a b c d : Bits) (t : Nat) : Bits :=
  let k := t / 4
  if t % 4 = 0 then aPhase (repeatWrap wrapA a k)
  else if t % 4 = 1 then bPhase (repeatWrap wrapB b k)
  else if t % 4 = 2 then aPhase (repeatWrap wrapA c k)
  else bPhase (repeatWrap wrapB d k)

theorem phaseWord_step {a b c d : Bits} (cycle : Cycle a b c d) (t : Nat) :
    step (phaseWord a b c d t) = value (phaseWord a b c d (t+1)) := by
  have current := cycle_all_wrappers cycle (t/4)
  rcases (show t%4 = 0 ∨ t%4 = 1 ∨ t%4 = 2 ∨ t%4 = 3 by omega) with h | h | h | h
  · have next : (t+1)%4 = 1 := by omega
    have block : (t+1)/4 = t/4 := by omega
    simpa [phaseWord, h, next, block] using current.ab
  · have next : (t+1)%4 = 2 := by omega
    have block : (t+1)/4 = t/4 := by omega
    simpa [phaseWord, h, next, block] using current.bc
  · have next : (t+1)%4 = 3 := by omega
    have block : (t+1)/4 = t/4 := by omega
    simpa [phaseWord, h, next, block] using current.cd
  · have next : (t+1)%4 = 0 := by omega
    have block : (t+1)/4 = t/4+1 := by omega
    simpa [phaseWord, h, next, block, repeatWrap] using current.da

theorem wrapped_a_residue (s : Bits) : value (aPhase (wrapA s)) % 8 = 0 := by
  rw [(a_wrapped_values s).1, (a_values s).1]
  omega

/-- A phase ending in `100` occurs only at time zero or two, before wrapping. -/
theorem seed_suffix_time {a b c d : Bits} {t : Nat}
    (ends100 : value (phaseWord a b c d t) % 8 = 4) : t = 0 ∨ t = 2 := by
  rcases (show t%4 = 0 ∨ t%4 = 1 ∨ t%4 = 2 ∨ t%4 = 3 by omega) with h | h | h | h
  · left
    cases blocks : t/4 with
    | zero => omega
    | succ k =>
      have residue := wrapped_a_residue (repeatWrap wrapA a k)
      simp [phaseWord, h, blocks, repeatWrap, residue] at ends100
  · have residue := (phase_residues (repeatWrap wrapB b (t/4))).2
    simp [phaseWord, h] at ends100
    omega
  · right
    cases blocks : t/4 with
    | zero => omega
    | succ k =>
      have residue := wrapped_a_residue (repeatWrap wrapA c k)
      simp [phaseWord, h, blocks, repeatWrap, residue] at ends100
  · have residue := (phase_residues (repeatWrap wrapB d (t/4))).2
    simp [phaseWord, h] at ends100
    omega

#print axioms a_wrapped_values
#print axioms b_wrapped_values
#print axioms cycle_wrap
#print axioms seed84
#print axioms a_not_palindrome
#print axioms b_not_palindrome
#print axioms phase_residues
#print axioms cycle_all_wrappers
#print axioms phaseWord_step
#print axioms seed_suffix_time

end BinaryCycleGrowth
