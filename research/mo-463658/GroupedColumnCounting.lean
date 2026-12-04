import IndependentColumns

set_option autoImplicit false

namespace MO463658.IndependentColumns

open MO463658.FiniteExitCounting MO463658.FiniteFiberAssignments

def readGrouped {V : Type} (groups : List (List V)) (color : V → Bool) : List (List Bool) :=
  groups.map (fun sites => sites.map color)

theorem columnWords_lengths {h n : Nat} {ws : List (List Bool)}
    (mem : ws ∈ columnWords h n) : ws.map List.length = List.replicate n h := by
  induction n generalizing ws with
  | zero =>
    have empty : ws = [] := by simpa [columnWords] using mem
    subst ws
    rfl
  | succ n ih =>
    rw [columnWords] at mem
    obtain ⟨⟨w, rest⟩, hpair, rfl⟩ := List.mem_map.mp mem
    obtain ⟨a, ha, he⟩ := List.mem_flatMap.mp hpair
    obtain ⟨b, hb, eq⟩ := List.mem_map.mp he
    cases eq
    change w.length :: rest.map List.length = h :: List.replicate n h
    rw [(mem_bitWords_iff _ _).mp ha, ih hb]

/-- Painting the flattened words and reading the sites by columns recovers
the words exactly, provided that the columns are disjoint. -/
theorem readGrouped_paint {V : Type} [DecidableEq V]
    {groups : List (List V)} {words : List (List Bool)} (base : V → Bool)
    (lengths : groups.map List.length = words.map List.length)
    (nd : groups.flatten.Nodup) :
    readGrouped groups (paint groups.flatten words.flatten base) = words := by
  induction groups generalizing words with
  | nil =>
    cases words with
    | nil => rfl
    | cons w ws => simp at lengths
  | cons g gs ih =>
    cases words with
    | nil => simp at lengths
    | cons w ws =>
      have ⟨headLen, tailLen⟩ := List.cons.inj lengths
      have ⟨gNodup, gsNodup, disjoint⟩ := List.nodup_append.mp nd
      change g.map (paint (g ++ gs.flatten) (w ++ ws.flatten) base) ::
        readGrouped gs (paint (g ++ gs.flatten) (w ++ ws.flatten) base) = w :: ws
      rw [paint_append g gs.flatten w ws.flatten headLen]
      have head := read_paint gNodup headLen (paint gs.flatten ws.flatten base)
      have tail : readGrouped gs (paint g w (paint gs.flatten ws.flatten base)) =
          readGrouped gs (paint gs.flatten ws.flatten base) := by
        unfold readGrouped
        apply List.map_congr_left
        intro group inGroups
        apply List.map_congr_left
        intro x inGroup
        have hx : x ∈ gs.flatten :=
          List.mem_flatten.mpr ⟨group,inGroups,inGroup⟩
        apply paint_unused
        intro inHead
        exact disjoint x inHead x hx rfl
      rw [head, tail, ih tailLen gsNodup]

private theorem length_shape {V : Type} (groups : List (List V)) (h : Nat)
    (sizes : ∀ col ∈ groups, col.length = h) :
    groups.map List.length = List.replicate groups.length h ∧ groups.flatten.length = h * groups.length := by
  induction groups with
  | nil => simp
  | cons a tail ih =>
    have ha := sizes a (.head _)
    have ⟨shape, size⟩ := ih (fun x hx => sizes x (.tail _ hx))
    constructor
    · change a.length :: tail.map List.length = h :: List.replicate tail.length h
      rw [ha,shape]
    · change (a ++ tail.flatten).length = h * (tail.length+1)
      rw [List.length_append,ha,size,Nat.mul_succ,Nat.add_comm]

/-- For disjoint equal-size groups of fair sites, each group being mixed
has exactly the product count. The enumeration is the site's existing
painted-coloring enumeration. -/
theorem tally_grouped_mixed {V : Type} [DecidableEq V] (groups : List (List V))
    (h : Nat) (positive : 0 < h) (base : V → Bool)
    (sizes : ∀ col ∈ groups, col.length = h) (nd : groups.flatten.Nodup) :
    tally (colorings groups.flatten base) (fun world => (readGrouped groups world).all mixed)
      = (2^h-2)^groups.length := by
  obtain ⟨shape, size⟩ := length_shape groups h sizes
  unfold colorings
  rw [size, ← columnWords_flatten, List.map_map, tally_map]
  have eventEq (bits : List (List Bool)) (mem : bits ∈ columnWords h groups.length) :
      (readGrouped groups (paint groups.flatten bits.flatten base)).all mixed = bits.all mixed := by
    rw [readGrouped_paint base (shape.trans (columnWords_lengths mem).symm) nd]
  have tallyEq :
      tally (columnWords h groups.length)
        (fun bits => (readGrouped groups (paint groups.flatten bits.flatten base)).all mixed) =
      tally (columnWords h groups.length) (fun bits => bits.all mixed) :=
    Nat.le_antisymm
      (tally_mono _ (fun a ha yes => (eventEq a ha).symm ▸ yes))
      (tally_mono _ (fun a ha yes => (eventEq a ha) ▸ yes))
  change tally (columnWords h groups.length) (fun bits => (readGrouped groups (paint groups.flatten bits.flatten base)).all mixed) = _
  rw [tallyEq, tally_all_mixed h groups.length positive]

#print axioms readGrouped_paint
#print axioms tally_grouped_mixed

end MO463658.IndependentColumns
