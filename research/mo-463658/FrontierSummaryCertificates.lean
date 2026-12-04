import FrontierMergeGroups
import FrontierReplayBatches

set_option autoImplicit false

namespace MO463658.FrontierCounter

abbrev BatchSummary := Scores × List (Nat × Tally)

/-- List the source batches without evaluating their individual deposits. -/
def DepositBatches.leaves : DepositBatches → List (List Deposit)
  | .batch deposits => [deposits]
  | .combine left right => left.leaves ++ right.leaves

theorem DepositBatches.deposits_eq_flatten_leaves (batches : DepositBatches) :
    batches.deposits = batches.leaves.flatten := by
  induction batches with
  | batch deposits => simp [DepositBatches.deposits, DepositBatches.leaves]
  | combine left right ihLeft ihRight =>
    simp only [DepositBatches.deposits, DepositBatches.leaves, List.flatten_append, ihLeft, ihRight]

/-- A parent recombines only its two previously verified summaries. -/
def combineSummaries (left right : BatchSummary) : BatchSummary :=
  (left.1.add right.1, mergeTallyGroups left.2 right.2)

theorem DepositBatches.summary_of_children {left right : DepositBatches}
    {a b result : BatchSummary}
    (checkedLeft : left.summary = a) (checkedRight : right.summary = b)
    (checkedMerge : combineSummaries a b = result) :
    (.combine left right : DepositBatches).summary = result := by
  change combineSummaries left.summary right.summary = result
  rw [checkedLeft, checkedRight, checkedMerge]

/-- A proof of the final summary of the specified split gives the next
snapshot without a second evaluation of the tree. -/
theorem summaryAdvance_of_certificate {leafSize depth width : Nat} {cell : Cell}
    {s : ReplaySnapshot} {result : BatchSummary}
    (checked : (DepositBatches.split leafSize depth (snapshotDeposits width cell s)).summary =
      result) :
    summaryAdvance leafSize depth width cell s = ⟨result.2, s.finished.add result.1⟩ := by
  simp only [summaryAdvance, checked]

/-- Recover an exact original-counter step from a checked tree of
deposits and a separately checked final summary. -/
theorem summary_step_of_checked {width : Nat} {cell : Cell} {s : ReplaySnapshot}
    {batches : DepositBatches} {result : BatchSummary}
    (distinct : s.Distinct)
    (source : snapshotDeposits width cell s = batches.deposits)
    (checkedSummary : batches.summary = result) :
    ReplayStateEquiv (⟨result.2, s.finished.add result.1⟩ : ReplaySnapshot).restore
      (advanceCell width cell s.restore.1 s.restore.2) := by
  rw [← checkedSummary, DepositBatches.summary_eq]
  exact checkedPartition_successor_equiv width cell s distinct batches.partition source

/-- A generated summary can seed later steps without recomputing a
previous slice of the scan. -/
theorem append_replay_of_summary {width : Nat} {cell : Cell}
    {earlier : List Cell} {initial previous next : ReplaySnapshot}
    (checkedPrefix : ReplayStateEquiv previous.restore (replayCells width earlier initial.restore))
    (checkedStep : ReplayStateEquiv next.restore
      (advanceCell width cell previous.restore.1 previous.restore.2)) :
    ReplayStateEquiv next.restore (replayCells width (earlier ++ [cell]) initial.restore) := by
  unfold replayCells
  rw [List.foldl_append]
  exact replayStateEquiv_trans checkedStep (advanceCell_equiv width cell checkedPrefix)

#print axioms DepositBatches.summary_of_children
#print axioms DepositBatches.deposits_eq_flatten_leaves
#print axioms summaryAdvance_of_certificate
#print axioms summary_step_of_checked
#print axioms append_replay_of_summary

end MO463658.FrontierCounter
