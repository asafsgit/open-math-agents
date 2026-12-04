import StripRadius
import FiberExitBound

set_option autoImplicit false

namespace MO463658.StripArm

open MO463658.FiberExitBound (ChildRadius)

/-- An upper or lower arm gives the existing open-site event. Flipping every
bit turns a false arm into an open arm without changing the geometry. -/
theorem witness_child_radius {w r : Nat} {color : Vertex w r → Bool}
    {b : Bool} {root : Vertex w r} (h : RadiusWitness color b root)
    {extended : RectangleExit.Site → Bool}
    (agree : ∀ v, Interior v → extended (coordinate v) = color v) :
    ChildRadius r (coordinate root) (fun p => if b then extended p else !extended p) := by
  obtain ⟨isColor,point,atRadius,path⟩ := h extended agree
  cases b
  · refine ⟨by simp [isColor],point,atRadius,path.mono ?_⟩
    rintro x y ⟨edge,⟨hx,hxc⟩,⟨hy,hyc⟩⟩
    exact ⟨edge,⟨hx,by simp [hxc]⟩,⟨hy,by simp [hyc]⟩⟩
  · exact ⟨isColor,point,atRadius,path⟩

open FiniteExit (Path)

/-- For a fixed coloring, a monochromatic vertical crossing contributes to
one of the two one-arm events per random column. The fair sampling argument
can therefore count those events with a union bound over their roots. -/
theorem child_radius_of_monochromatic_crossing {w r : Nat} (color : Vertex w r → Bool)
    (side : ∀ v, ¬ Interior v → color v = decide (v.2.val ≤ r))
    {a z : Vertex w r} (ha : a.2.val = 0) (hz : z.2.val = 2*r+1)
    (path : Path (fun u v => Adjacent u v ∧ color u = color v) a z)
    (extended : RectangleExit.Site → Bool)
    (agree : ∀ v, Interior v → extended (coordinate v) = color v) :
    (∃ root : Vertex w r, Interior root ∧ root.2.val = r+1 ∧
      ChildRadius r (coordinate root) extended) ∨
    (∃ root : Vertex w r, Interior root ∧ root.2.val = r ∧
      ChildRadius r (coordinate root) (fun p => !extended p)) := by
  rcases radius_witness_of_monochromatic_crossing color side ha hz path with
    ⟨root,hin,hrow,hw⟩ | ⟨root,hin,hrow,hw⟩
  · exact .inl ⟨root,hin,hrow,witness_child_radius hw agree⟩
  · exact .inr ⟨root,hin,hrow,witness_child_radius hw agree⟩

#print axioms witness_child_radius
#print axioms child_radius_of_monochromatic_crossing

end MO463658.StripArm
