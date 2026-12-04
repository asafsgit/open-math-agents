import FiniteExitCore

set_option autoImplicit false

namespace MO463658.StripArm

open FiniteExit

abbrev Vertex (w r : Nat) := Fin (w + 2) × Fin (2 * r + 2)

def Adjacent {w r : Nat} (u v : Vertex w r) : Prop :=
  ((u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val) ∧ u.2 = v.2) ∨
  (u.1 = v.1 ∧ (u.2.val + 1 = v.2.val ∨ v.2.val + 1 = u.2.val))

def Interior {w r : Nat} (v : Vertex w r) : Prop :=
  0 < v.1.val ∧ v.1.val ≤ w

def Arm {w r : Nat} (color : Vertex w r → Bool) (b : Bool)
    (a z : Vertex w r) : Prop :=
  Interior a ∧ color a = b ∧ Interior z ∧ color z = b ∧
    Path (restricted Adjacent (fun v => Interior v ∧ color v = b)) a z

private theorem reversePath {V : Type} {step : V → V → Prop}
    (symm : ∀ {x y}, step x y → step y x) {a b : V}
    (p : Path step a b) : Path step b a := by
  have prepend {a b c : V} (e : step a b) (p : Path step b c) : Path step a c := by
    induction p with
    | nil => exact .snoc .nil e
    | snoc _ e ih => exact .snoc ih e
  induction p with
  | nil => exact .nil
  | snoc _ edge ih => exact prepend (symm edge) ih

private theorem colorAlong {V : Type} {step : V → V → Prop} (color : V → Bool)
    {a z : V} (p : Path (fun u v => step u v ∧ color u = color v) a z) :
    color a = color z := by
  induction p with
  | nil => rfl
  | snoc _ edge ih => exact ih.trans edge.2

private theorem extractArm {w r : Nat} (color : Vertex w r → Bool) (b : Bool)
    (row : Vertex w r → Nat) (cut : Nat)
    (oneStep : ∀ {u v}, Adjacent u v → row v ≤ row u + 1)
    (inside : ∀ v, cut ≤ row v → color v = b → Interior v)
    {a z : Vertex w r} (ha : row a < cut) (hz : cut ≤ row z) (hc : color z = b)
    (path : Path (fun u v => Adjacent u v ∧ color u = color v) a z) :
    ∃ c, row c = cut ∧ Arm color b c z := by
  obtain ⟨u,c,hu,hc',edge,suffix⟩ := lastExit (fun v => row v < cut) ha (by omega) path
  have step := oneStep edge.1
  have rc : row c = cut := by omega
  have constColor : color c = b :=
    (colorAlong color (suffix.mono (fun _ _ e => e.1))).trans hc
  refine ⟨c,rc,inside c (by omega) constColor,constColor,inside z hz hc,hc,?_⟩
  have restrictColor {v : Vertex w r}
      (s : Path (restricted (fun u v => Adjacent u v ∧ color u = color v)
          (fun v => ¬ row v < cut)) c v) :
      Path (restricted Adjacent (fun v => Interior v ∧ color v = b)) c v := by
    induction s with
    | nil => exact .nil
    | @snoc x y initial edge ih =>
      have hx := (colorAlong color (initial.mono (fun _ _ e => e.1))).symm.trans constColor
      have hy := edge.1.2.symm.trans hx
      exact ih.snoc ⟨edge.1.1,⟨inside x (Nat.le_of_not_gt edge.2.1) hx,hx⟩,
        ⟨inside y (Nat.le_of_not_gt edge.2.2) hy,hy⟩⟩
  exact restrictColor suffix

/-- Any monochromatic bottom-to-top walk in a strip with fixed side columns
contains a half-strip arm entirely among random cells. Only the side columns
are constrained. In particular the result includes the radius-zero strip. -/
theorem arm_of_monochromatic_crossing {w r : Nat} (color : Vertex w r → Bool)
    (side : ∀ v, ¬ Interior v → color v = decide (v.2.val ≤ r))
    {a z : Vertex w r} (ha : a.2.val = 0) (hz : z.2.val = 2*r+1)
    (path : Path (fun u v => Adjacent u v ∧ color u = color v) a z) :
    (∃ c b, c.2.val = r+1 ∧ b.2.val = 2*r+1 ∧ Arm color true c b) ∨
    (∃ c b, c.2.val = r ∧ b.2.val = 0 ∧ Arm color false c b) := by
  have rowStep {u v : Vertex w r} (e : Adjacent u v) :
      v.2.val ≤ u.2.val + 1 ∧ u.2.val ≤ v.2.val + 1 := by
    rcases e with ⟨_, ey⟩ | ⟨_, ey | ey⟩
    · rw [ey]; omega
    · omega
    · omega
  cases hColor : color z with
  | true =>
      have inside (v : Vertex w r) (above : r+1 ≤ v.2.val) (isTrue : color v = true) :
          Interior v := by
        by_cases hin : Interior v
        · exact hin
        · have hc := side v hin
          have hn : ¬ v.2.val ≤ r := by omega
          simp [hn,isTrue] at hc
      obtain ⟨c,hc,harm⟩ := extractArm color true (fun v => v.2.val) (r+1)
        (fun e => (rowStep e).1) inside (a := a) (z := z)
        (by omega) (by omega) hColor path
      exact .inl ⟨c,z,hc,hz,harm⟩
  | false =>
      let down := fun v : Vertex w r => 2*r+1 - v.2.val
      have step {u v : Vertex w r} (e : Adjacent u v) : down v ≤ down u + 1 := by
        have h := (rowStep e).2
        dsimp [down]; omega
      have inside (v : Vertex w r) (above : r+1 ≤ down v) (isFalse : color v = false) :
          Interior v := by
        by_cases hin : Interior v
        · exact hin
        · have hc := side v hin
          have hy : v.2.val ≤ r := by dsimp [down] at above; omega
          simp [hy,isFalse] at hc
      have symm {u v : Vertex w r} (e : Adjacent u v ∧ color u = color v) :
          Adjacent v u ∧ color v = color u := by
        refine ⟨?_,e.2.symm⟩
        rcases e.1 with ⟨ex,ey⟩ | ⟨ex,ey⟩
        · exact .inl ⟨ex.symm,ey.symm⟩
        · exact .inr ⟨ex.symm,ey.symm⟩
      have startColor := (colorAlong color path).trans hColor
      obtain ⟨c,hc,harm⟩ := extractArm color false down (r+1) step inside
        (a := z) (z := a) (by dsimp [down]; omega) (by dsimp [down]; omega)
        startColor (reversePath symm path)
      dsimp [down] at hc
      exact .inr ⟨c,a,by omega,ha,harm⟩

#print axioms arm_of_monochromatic_crossing

end MO463658.StripArm
