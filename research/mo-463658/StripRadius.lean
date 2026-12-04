import StripArm
import RectangleExitGeometry

set_option autoImplicit false

namespace MO463658.StripArm

open FiniteExit
open RectangleExit (Site Direction move adjacent distance unit_step box_iff_distance)

def coordinate {w r : Nat} (v : Vertex w r) : Site :=
  (v.1.val, v.2.val)

private theorem coordinate_adjacent {w r : Nat} {u v : Vertex w r}
    (edge : Adjacent u v) : adjacent (coordinate u) (coordinate v) := by
  rcases edge with ⟨ex | ex, ey⟩ | ⟨ex, ey | ey⟩
  · exact ⟨.east, Prod.ext (by simp [coordinate,move]; omega) (by simp [coordinate,move,ey])⟩
  · exact ⟨.west, Prod.ext (by simp [coordinate,move]; omega) (by simp [coordinate,move,ey])⟩
  · exact ⟨.north, Prod.ext (by simp [coordinate,move,ex]) (by simp [coordinate,move]; omega)⟩
  · exact ⟨.south, Prod.ext (by simp [coordinate,move,ex]) (by simp [coordinate,move]; omega)⟩

private theorem mapPath {V W : Type} {step : V → V → Prop} {target : W → W → Prop}
    (map : V → W) (preserve : ∀ x y, step x y → target (map x) (map y))
    {a b : V} (p : Path step a b) : Path target (map a) (map b) := by
  induction p with
  | nil => exact .nil
  | snoc _ edge ih => exact ih.snoc (preserve _ _ edge)

/-- The extracted arm witnesses the same radius event used in the finite
percolation bound. Every extension agreeing on the random cells preserves
the witness, so introducing fresh bits outside the strip is harmless. -/
theorem arm_reaches_radius {w r : Nat} {color : Vertex w r → Bool}
    {b : Bool} {a z : Vertex w r} (arm : Arm color b a z)
    (far : r ≤ distance (coordinate a) (coordinate z))
    (extended : Site → Bool) (agree : ∀ v, Interior v → extended (coordinate v) = color v) :
    extended (coordinate a) = b ∧
      ∃ p : Site, distance (coordinate a) p = r ∧
        Path (restricted adjacent (fun v => inBox r (coordinate a) v ∧ extended v = b))
          (coordinate a) p := by
  rcases arm with ⟨ha,hca,_,_,arm⟩
  have hr := (agree a ha).trans hca
  have path : Path (restricted adjacent (fun v => extended v = b))
      (coordinate a) (coordinate z) :=
    mapPath coordinate (fun x y e => ⟨coordinate_adjacent e.1,
      (agree x e.2.1.1).trans e.2.1.2, (agree y e.2.2.1).trans e.2.2.2⟩) arm
  have startWithin : distance (coordinate a) (coordinate a) ≤ r := by simp [distance]
  obtain ⟨p,hp,initial⟩ := firstBoundary (distance (coordinate a)) r startWithin far
    (fun x y e => unit_step _ x y e.1) path
  exact ⟨hr,p,hp,initial.mono (fun x y e => ⟨e.1.1,
    ⟨(box_iff_distance r _ x).mpr e.2.1,e.1.2.1⟩,
    ⟨(box_iff_distance r _ y).mpr e.2.2,e.1.2.2⟩⟩)⟩

def RadiusWitness {w r : Nat} (color : Vertex w r → Bool) (b : Bool) (a : Vertex w r) : Prop :=
  ∀ extended : Site → Bool, (∀ v, Interior v → extended (coordinate v) = color v) →
    extended (coordinate a) = b ∧
    ∃ p : Site, distance (coordinate a) p = r ∧
      Path (restricted adjacent (fun v => inBox r (coordinate a) v ∧ extended v = b))
        (coordinate a) p

/-- A monochromatic walk across the full strip supplies a radius witness from
one of the two rows adjacent to the seam, with its root strictly inside. -/
theorem radius_witness_of_monochromatic_crossing {w r : Nat} (color : Vertex w r → Bool)
    (side : ∀ v, ¬ Interior v → color v = decide (v.2.val ≤ r))
    {a z : Vertex w r} (ha : a.2.val = 0) (hz : z.2.val = 2*r+1)
    (path : Path (fun u v => Adjacent u v ∧ color u = color v) a z) :
    (∃ root, Interior root ∧ root.2.val = r+1 ∧ RadiusWitness color true root) ∨
    (∃ root, Interior root ∧ root.2.val = r ∧ RadiusWitness color false root) := by
  rcases arm_of_monochromatic_crossing color side ha hz path with
    ⟨c,d,hc,hd,harm⟩ | ⟨c,d,hc,hd,harm⟩
  · have far : r ≤ distance (coordinate c) (coordinate d) := by
      unfold distance
      apply Nat.le_trans _ (Nat.le_max_right _ _)
      simp only [coordinate, hc, hd]
      omega
    exact .inl ⟨c,harm.1,hc,arm_reaches_radius harm far⟩
  · have far : r ≤ distance (coordinate c) (coordinate d) := by
      unfold distance
      apply Nat.le_trans _ (Nat.le_max_right _ _)
      simp only [coordinate, hc, hd]
      omega
    exact .inr ⟨c,harm.1,hc,arm_reaches_radius harm far⟩

#print axioms arm_reaches_radius
#print axioms radius_witness_of_monochromatic_crossing

end MO463658.StripArm
