import FiniteExitCore

set_option autoImplicit false

namespace MO463658.GeodesicWalk

open MO463658.FiniteExit

inductive Walk {V : Type} (edge : V → V → Prop) : V → V → Nat → Prop
  | nil (x : V) : Walk edge x x 0
  | cons {x y z : V} {n : Nat} : edge x y → Walk edge y z n → Walk edge x z (n + 1)

theorem Walk.append {V : Type} {edge : V → V → Prop} {a b c : V} {m n : Nat}
    (first : Walk edge a b m) (last : Walk edge b c n) : Walk edge a c (m + n) := by
  induction first with
  | nil => simpa using last
  | @cons x y z i step _ ih =>
    have equal : i + 1 + n = i + n + 1 := by omega
    rw [equal]
    exact .cons step (ih last)

theorem Path.exists_walk {V : Type} {edge : V → V → Prop} {a b : V}
    (path : Path edge a b) : ∃ n, Walk edge a b n := by
  induction path with
  | nil => exact ⟨0, .nil _⟩
  | snoc _ edge ih =>
    obtain ⟨n, first⟩ := ih
    exact ⟨n + 1, first.append (.cons edge (.nil _))⟩

def Shortest {V : Type} (edge : V → V → Prop) (a b : V) (n : Nat) : Prop :=
  ∀ m, Walk edge a b m → n ≤ m

theorem exists_shortest {V : Type} {edge : V → V → Prop} {a b : V}
    (path : Path edge a b) : ∃ n, Walk edge a b n ∧ Shortest edge a b n := by
  classical
  obtain ⟨n, witness⟩ := Path.exists_walk path
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : Shortest edge a b n
    · exact ⟨n, witness, h⟩
    · simp only [Shortest, Classical.not_forall, Nat.not_le] at h
      obtain ⟨m, smaller, lt⟩ := h
      exact ih m lt smaller

theorem shortest_prefix {V : Type} {edge : V → V → Prop} {a b c : V} {m n : Nat}
    (suffix : Walk edge b c n) (shortest : Shortest edge a c (m + n)) :
    Shortest edge a b m := by
  intro k path
  have h := shortest _ (path.append suffix)
  omega

theorem shortest_suffix {V : Type} {edge : V → V → Prop} {a b c : V} {m n : Nat}
    (first : Walk edge a b m) (shortest : Shortest edge a c (m + n)) :
    Shortest edge b c n := by
  intro k path
  have h := shortest _ (first.append path)
  omega

/-- An edge from an earlier prefix vertex to a vertex of a shortest walk
    forces their walk indices to differ by at most one. -/
theorem no_late_neighbor {V : Type} {edge : V → V → Prop} {root u v : V} {i j : Nat}
    (earlier : Walk edge root u i) (minimal : Shortest edge root v j) (step : edge u v) :
    j ≤ i + 1 :=
  minimal _ (earlier.append (.cons step (.nil v)))

/-- The analogous length bound for a candidate shortcut through two sites. -/
theorem no_three_edge_shortcut {V : Type} {edge : V → V → Prop} {root a b c d : V}
    {i j : Nat} (earlier : Walk edge root a i) (minimal : Shortest edge root d j)
    (first : edge a b) (middle : edge b c) (last : edge c d) : j ≤ i + 3 :=
  minimal _ (earlier.append (.cons first (.cons middle (.cons last (.nil d)))))

#print axioms exists_shortest
#print axioms shortest_prefix
#print axioms shortest_suffix
#print axioms no_late_neighbor
#print axioms no_three_edge_shortcut

end MO463658.GeodesicWalk
