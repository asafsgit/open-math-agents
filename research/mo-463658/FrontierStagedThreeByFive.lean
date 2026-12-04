import FrontierSummaryCertificates
set_option autoImplicit false
set_option maxRecDepth 16384
set_option maxHeartbeats 3000000
namespace MO463658.FrontierCounter
attribute [local cbv_opaque] Nat.add
private def sparseTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩
private def pilot : Rectangle := ⟨3, 5, 1, .side⟩
private def s0 : ReplaySnapshot := initialSnapshot
private def batch0 : DepositBatches := .batch [.live 0 562949953421312 ⟨0, 0⟩ [],
  .live 2 562949953421312 ⟨0, 0⟩ [(2, ⟨0, 1125899906842624⟩)]]
private def batch0_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 562949953421312 }),
  (2, sparseTally 562949953421312 [(2, ⟨0, 1125899906842624⟩)])]⟩
private theorem batch0_checked : batch0.summary = batch0_value := by cbv <;> rfl
private def ds0 : List Deposit := [.live 0 562949953421312 ⟨0, 0⟩ [],
  .live 2 562949953421312 ⟨0, 0⟩ [(2, ⟨0, 1125899906842624⟩)]]
private theorem deposits0 : snapshotDeposits 3 (cellAt pilot 0) s0 = ds0 := by cbv
private theorem split0 : DepositBatches.split 3 6 ds0 = batch0 := by rfl
private def s1 : ReplaySnapshot := ⟨batch0_value.2, ⟨0, 0⟩⟩
private theorem step0 : summaryAdvance 3 6 3 (cellAt pilot 0) s0 = s1 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 0) s0)).summary = batch0_value := by
    rw [deposits0, split0, batch0_checked]
  exact summaryAdvance_of_certificate h
private def batch1L : DepositBatches := .batch [.live 0 281474976710656 ⟨0, 0⟩ [],
  .live 32 281474976710656 ⟨0, 0⟩ [(2, ⟨281474976710656, 0⟩)]]
private def batch1L_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨281474976710656, 0⟩)])]⟩
private theorem batch1L_checked : batch1L.summary = batch1L_value := by cbv <;> rfl
private def batch1R : DepositBatches := .batch [.live 2 281474976710656 ⟨0, 0⟩ [(2, ⟨0, 562949953421312⟩)],
  .live 34 281474976710656 ⟨0, 0⟩ [(2, ⟨281474976710656, 562949953421312⟩)]]
private def batch1R_value : BatchSummary := ⟨⟨0, 0⟩, [(2, sparseTally 281474976710656 [(2, ⟨0, 562949953421312⟩)]),
  (34, sparseTally 281474976710656 [(2, ⟨281474976710656, 562949953421312⟩)])]⟩
private theorem batch1R_checked : batch1R.summary = batch1R_value := by cbv <;> rfl
private def batch1 : DepositBatches := .combine batch1L batch1R
private def batch1_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (2, sparseTally 281474976710656 [(2, ⟨0, 562949953421312⟩)]),
  (32, sparseTally 281474976710656 [(2, ⟨281474976710656, 0⟩)]),
  (34, sparseTally 281474976710656 [(2, ⟨281474976710656, 562949953421312⟩)])]⟩
private theorem batch1_merge : combineSummaries batch1L_value batch1R_value = batch1_value := by cbv <;> rfl
private theorem batch1_checked : batch1.summary = batch1_value :=
  DepositBatches.summary_of_children batch1L_checked batch1R_checked batch1_merge
private def ds1 : List Deposit := [.live 0 281474976710656 ⟨0, 0⟩ [],
  .live 32 281474976710656 ⟨0, 0⟩ [(2, ⟨281474976710656, 0⟩)],
  .live 2 281474976710656 ⟨0, 0⟩ [(2, ⟨0, 562949953421312⟩)],
  .live 34 281474976710656 ⟨0, 0⟩ [(2, ⟨281474976710656, 562949953421312⟩)]]
private theorem deposits1 : snapshotDeposits 3 (cellAt pilot 1) s1 = ds1 := by cbv
private theorem split1 : DepositBatches.split 3 6 ds1 = batch1 := by rfl
private def s2 : ReplaySnapshot := ⟨batch1_value.2, ⟨0, 0⟩⟩
private theorem step1 : summaryAdvance 3 6 3 (cellAt pilot 1) s1 = s2 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 1) s1)).summary = batch1_value := by
    rw [deposits1, split1, batch1_checked]
  exact summaryAdvance_of_certificate h
private def batch2LL : DepositBatches := .batch [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)]]
private def batch2LL_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (512, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)])]⟩
private theorem batch2LL_checked : batch2LL.summary = batch2LL_value := by cbv <;> rfl
private def batch2LR : DepositBatches := .batch [.live 2 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 770 140737488355328 ⟨0, 0⟩ [(3, ⟨0, 281474976710656⟩), (2, ⟨0, 281474976710656⟩)]]
private def batch2LR_value : BatchSummary := ⟨⟨0, 0⟩, [(2, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (770, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩), (3, ⟨0, 281474976710656⟩)])]⟩
private theorem batch2LR_checked : batch2LR.summary = batch2LR_value := by cbv <;> rfl
private def batch2L : DepositBatches := .combine batch2LL batch2LR
private def batch2L_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (2, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (512, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (770, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩), (3, ⟨0, 281474976710656⟩)])]⟩
private theorem batch2L_merge : combineSummaries batch2LL_value batch2LR_value = batch2L_value := by cbv <;> rfl
private theorem batch2L_checked : batch2L.summary = batch2L_value :=
  DepositBatches.summary_of_children batch2LL_checked batch2LR_checked batch2L_merge
private def batch2RL : DepositBatches := .batch [.live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 0⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)]]
private def batch2RL_value : BatchSummary := ⟨⟨0, 0⟩, [(32, sparseTally 140737488355328 [(2, ⟨140737488355328, 0⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)])]⟩
private theorem batch2RL_checked : batch2RL.summary = batch2RL_value := by cbv <;> rfl
private def batch2RR : DepositBatches := .batch [.live 34 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)],
  .live 546 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 562949953421312⟩)]]
private def batch2RR_value : BatchSummary := ⟨⟨0, 0⟩, [(34, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (546, sparseTally 140737488355328 [(2, ⟨140737488355328, 562949953421312⟩)])]⟩
private theorem batch2RR_checked : batch2RR.summary = batch2RR_value := by cbv <;> rfl
private def batch2R : DepositBatches := .combine batch2RL batch2RR
private def batch2R_value : BatchSummary := ⟨⟨0, 0⟩, [(32, sparseTally 140737488355328 [(2, ⟨140737488355328, 0⟩)]),
  (34, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (546, sparseTally 140737488355328 [(2, ⟨140737488355328, 562949953421312⟩)])]⟩
private theorem batch2R_merge : combineSummaries batch2RL_value batch2RR_value = batch2R_value := by cbv <;> rfl
private theorem batch2R_checked : batch2R.summary = batch2R_value :=
  DepositBatches.summary_of_children batch2RL_checked batch2RR_checked batch2R_merge
private def batch2 : DepositBatches := .combine batch2L batch2R
private def batch2_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (2, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (32, sparseTally 140737488355328 [(2, ⟨140737488355328, 0⟩)]),
  (34, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (512, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (546, sparseTally 140737488355328 [(2, ⟨140737488355328, 562949953421312⟩)]),
  (770, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩), (3, ⟨0, 281474976710656⟩)])]⟩
private theorem batch2_merge : combineSummaries batch2L_value batch2R_value = batch2_value := by cbv <;> rfl
private theorem batch2_checked : batch2.summary = batch2_value :=
  DepositBatches.summary_of_children batch2L_checked batch2R_checked batch2_merge
private def ds2 : List Deposit := [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 2 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 770 140737488355328 ⟨0, 0⟩ [(3, ⟨0, 281474976710656⟩), (2, ⟨0, 281474976710656⟩)],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 0⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)],
  .live 34 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)],
  .live 546 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 562949953421312⟩)]]
private theorem deposits2 : snapshotDeposits 3 (cellAt pilot 2) s2 = ds2 := by cbv
private theorem split2 : DepositBatches.split 3 6 ds2 = batch2 := by rfl
private def s3 : ReplaySnapshot := ⟨batch2_value.2, ⟨0, 0⟩⟩
private theorem step2 : summaryAdvance 3 6 3 (cellAt pilot 2) s2 = s3 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 2) s2)).summary = batch2_value := by
    rw [deposits2, split2, batch2_checked]
  exact summaryAdvance_of_certificate h
private def batch3LL : DepositBatches := .batch [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 0 140737488355328 ⟨0, 0⟩ []]
private def batch3LL_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 })]⟩
private theorem batch3LL_checked : batch3LL.summary = batch3LL_value := by cbv <;> rfl
private def batch3LR : DepositBatches := .batch [.live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 0⟩)],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)]]
private def batch3LR_value : BatchSummary := ⟨⟨0, 0⟩, [(32, sparseTally 281474976710656 [(2, ⟨281474976710656, 281474976710656⟩)])]⟩
private theorem batch3LR_checked : batch3LR.summary = batch3LR_value := by cbv <;> rfl
private def batch3L : DepositBatches := .combine batch3LL batch3LR
private def batch3L_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨281474976710656, 281474976710656⟩)])]⟩
private theorem batch3L_merge : combineSummaries batch3LL_value batch3LR_value = batch3L_value := by cbv <;> rfl
private theorem batch3L_checked : batch3L.summary = batch3L_value :=
  DepositBatches.summary_of_children batch3LL_checked batch3LR_checked batch3L_merge
private def batch3RL : DepositBatches := .batch [.live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)]]
private def batch3RL_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 281474976710656⟩)])]⟩
private theorem batch3RL_checked : batch3RL.summary = batch3RL_value := by cbv <;> rfl
private def batch3RR : DepositBatches := .batch [.live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 562949953421312⟩)],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)]]
private def batch3RR_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 562949953421312⟩)])]⟩
private theorem batch3RR_checked : batch3RR.summary = batch3RR_value := by cbv <;> rfl
private def batch3R : DepositBatches := .combine batch3RL batch3RR
private def batch3R_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 281474976710656 [(2, ⟨0, 562949953421312⟩)]),
  (544, sparseTally 281474976710656 [(2, ⟨281474976710656, 844424930131968⟩)])]⟩
private theorem batch3R_merge : combineSummaries batch3RL_value batch3RR_value = batch3R_value := by cbv <;> rfl
private theorem batch3R_checked : batch3R.summary = batch3R_value :=
  DepositBatches.summary_of_children batch3RL_checked batch3RR_checked batch3R_merge
private def batch3 : DepositBatches := .combine batch3L batch3R
private def batch3_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨281474976710656, 281474976710656⟩)]),
  (512, sparseTally 281474976710656 [(2, ⟨0, 562949953421312⟩)]),
  (544, sparseTally 281474976710656 [(2, ⟨281474976710656, 844424930131968⟩)])]⟩
private theorem batch3_merge : combineSummaries batch3L_value batch3R_value = batch3_value := by cbv <;> rfl
private theorem batch3_checked : batch3.summary = batch3_value :=
  DepositBatches.summary_of_children batch3L_checked batch3R_checked batch3_merge
private def ds3 : List Deposit := [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 0 140737488355328 ⟨0, 0⟩ [],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 0⟩)],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 562949953421312⟩)],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)]]
private theorem deposits3 : snapshotDeposits 3 (cellAt pilot 3) s3 = ds3 := by cbv
private theorem split3 : DepositBatches.split 3 6 ds3 = batch3 := by rfl
private def s4 : ReplaySnapshot := ⟨batch3_value.2, ⟨0, 0⟩⟩
private theorem step3 : summaryAdvance 3 6 3 (cellAt pilot 3) s3 = s4 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 3) s3)).summary = batch3_value := by
    rw [deposits3, split3, batch3_checked]
  exact summaryAdvance_of_certificate h
private def batch4LL : DepositBatches := .batch [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 0⟩)]]
private def batch4LL_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (32, { ways := 140737488355328 })]⟩
private theorem batch4LL_checked : batch4LL.summary = batch4LL_value := by cbv <;> rfl
private def batch4LR : DepositBatches := .batch [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 140737488355328⟩)]]
private def batch4LR_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (32, sparseTally 140737488355328 [(2, ⟨140737488355328, 140737488355328⟩)])]⟩
private theorem batch4LR_checked : batch4LR.summary = batch4LR_value := by cbv <;> rfl
private def batch4L : DepositBatches := .combine batch4LL batch4LR
private def batch4L_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨140737488355328, 140737488355328⟩)])]⟩
private theorem batch4L_merge : combineSummaries batch4LL_value batch4LR_value = batch4L_value := by cbv <;> rfl
private theorem batch4L_checked : batch4L.summary = batch4L_value :=
  DepositBatches.summary_of_children batch4LL_checked batch4LR_checked batch4L_merge
private def batch4RL : DepositBatches := .batch [.live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 800 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 0⟩), (3, ⟨0, 281474976710656⟩)]]
private def batch4RL_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 140737488355328 [(2, ⟨0, 281474976710656⟩)]),
  (800, sparseTally 140737488355328 [(3, ⟨0, 281474976710656⟩)])]⟩
private theorem batch4RL_checked : batch4RL.summary = batch4RL_value := by cbv <;> rfl
private def batch4RR : DepositBatches := .batch [.live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 422212465065984⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 422212465065984⟩)]]
private def batch4RR_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 140737488355328 [(2, ⟨140737488355328, 422212465065984⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 422212465065984⟩)])]⟩
private theorem batch4RR_checked : batch4RR.summary = batch4RR_value := by cbv <;> rfl
private def batch4R : DepositBatches := .combine batch4RL batch4RR
private def batch4R_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 281474976710656 [(2, ⟨140737488355328, 703687441776640⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 422212465065984⟩)]),
  (800, sparseTally 140737488355328 [(3, ⟨0, 281474976710656⟩)])]⟩
private theorem batch4R_merge : combineSummaries batch4RL_value batch4RR_value = batch4R_value := by cbv <;> rfl
private theorem batch4R_checked : batch4R.summary = batch4R_value :=
  DepositBatches.summary_of_children batch4RL_checked batch4RR_checked batch4R_merge
private def batch4 : DepositBatches := .combine batch4L batch4R
private def batch4_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨140737488355328, 140737488355328⟩)]),
  (512, sparseTally 281474976710656 [(2, ⟨140737488355328, 703687441776640⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨140737488355328, 422212465065984⟩)]),
  (800, sparseTally 140737488355328 [(3, ⟨0, 281474976710656⟩)])]⟩
private theorem batch4_merge : combineSummaries batch4L_value batch4R_value = batch4_value := by cbv <;> rfl
private theorem batch4_checked : batch4.summary = batch4_value :=
  DepositBatches.summary_of_children batch4L_checked batch4R_checked batch4_merge
private def ds4 : List Deposit := [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 0⟩)],
  .live 0 140737488355328 ⟨0, 0⟩ [],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 140737488355328⟩)],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 800 140737488355328 ⟨0, 0⟩ [(2, ⟨0, 0⟩), (3, ⟨0, 281474976710656⟩)],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 422212465065984⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 422212465065984⟩)]]
private theorem deposits4 : snapshotDeposits 3 (cellAt pilot 4) s4 = ds4 := by cbv
private theorem split4 : DepositBatches.split 3 6 ds4 = batch4 := by rfl
private def s5 : ReplaySnapshot := ⟨batch4_value.2, ⟨0, 0⟩⟩
private theorem step4 : summaryAdvance 3 6 3 (cellAt pilot 4) s4 = s5 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 4) s4)).summary = batch4_value := by
    rw [deposits4, split4, batch4_checked]
  exact summaryAdvance_of_certificate h
private def batch5LL : DepositBatches := .batch [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 0⟩)]]
private def batch5LL_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (512, sparseTally 140737488355328 [(2, ⟨140737488355328, 0⟩)])]⟩
private theorem batch5LL_checked : batch5LL.summary = batch5LL_value := by cbv <;> rfl
private def batch5LR : DepositBatches := .batch [.live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨70368744177664, 70368744177664⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨211106232532992, 70368744177664⟩)],
  .live 0 140737488355328 ⟨0, 0⟩ []]
private def batch5LR_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 140737488355328 }),
  (32, sparseTally 140737488355328 [(2, ⟨70368744177664, 70368744177664⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨211106232532992, 70368744177664⟩)])]⟩
private theorem batch5LR_checked : batch5LR.summary = batch5LR_value := by cbv <;> rfl
private def batch5L : DepositBatches := .combine batch5LL batch5LR
private def batch5L_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 140737488355328 [(2, ⟨70368744177664, 70368744177664⟩)]),
  (512, sparseTally 140737488355328 [(2, ⟨140737488355328, 0⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨211106232532992, 70368744177664⟩)])]⟩
private theorem batch5L_merge : combineSummaries batch5LL_value batch5LR_value = batch5L_value := by cbv <;> rfl
private theorem batch5L_checked : batch5L.summary = batch5L_value :=
  DepositBatches.summary_of_children batch5LL_checked batch5LR_checked batch5L_merge
private def batch5RL : DepositBatches := .batch [.live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨211106232532992, 351843720888320⟩)],
  .live 32 70368744177664 ⟨0, 0⟩ [(2, ⟨70368744177664, 211106232532992⟩)]]
private def batch5RL_value : BatchSummary := ⟨⟨0, 0⟩, [(32, sparseTally 70368744177664 [(2, ⟨70368744177664, 211106232532992⟩)]),
  (512, sparseTally 140737488355328 [(2, ⟨211106232532992, 351843720888320⟩)])]⟩
private theorem batch5RL_checked : batch5RL.summary = batch5RL_value := by cbv <;> rfl
private def batch5RR : DepositBatches := .batch [.live 544 70368744177664 ⟨0, 0⟩ [(2, ⟨140737488355328, 211106232532992⟩)],
  .live 32 70368744177664 ⟨0, 0⟩ [(2, ⟨0, 0⟩)],
  .live 544 70368744177664 ⟨0, 0⟩ [(2, ⟨70368744177664, 140737488355328⟩)]]
private def batch5RR_value : BatchSummary := ⟨⟨0, 0⟩, [(32, { ways := 70368744177664 }),
  (544, sparseTally 140737488355328 [(2, ⟨211106232532992, 351843720888320⟩)])]⟩
private theorem batch5RR_checked : batch5RR.summary = batch5RR_value := by cbv <;> rfl
private def batch5R : DepositBatches := .combine batch5RL batch5RR
private def batch5R_value : BatchSummary := ⟨⟨0, 0⟩, [(32, sparseTally 140737488355328 [(2, ⟨70368744177664, 211106232532992⟩)]),
  (512, sparseTally 140737488355328 [(2, ⟨211106232532992, 351843720888320⟩)]),
  (544, sparseTally 140737488355328 [(2, ⟨211106232532992, 351843720888320⟩)])]⟩
private theorem batch5R_merge : combineSummaries batch5RL_value batch5RR_value = batch5R_value := by cbv <;> rfl
private theorem batch5R_checked : batch5R.summary = batch5R_value :=
  DepositBatches.summary_of_children batch5RL_checked batch5RR_checked batch5R_merge
private def batch5 : DepositBatches := .combine batch5L batch5R
private def batch5_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (512, sparseTally 281474976710656 [(2, ⟨351843720888320, 351843720888320⟩)]),
  (544, sparseTally 281474976710656 [(2, ⟨422212465065984, 422212465065984⟩)])]⟩
private theorem batch5_merge : combineSummaries batch5L_value batch5R_value = batch5_value := by cbv <;> rfl
private theorem batch5_checked : batch5.summary = batch5_value :=
  DepositBatches.summary_of_children batch5L_checked batch5R_checked batch5_merge
private def ds5 : List Deposit := [.live 0 140737488355328 ⟨0, 0⟩ [],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨140737488355328, 0⟩)],
  .live 32 140737488355328 ⟨0, 0⟩ [(2, ⟨70368744177664, 70368744177664⟩)],
  .live 544 140737488355328 ⟨0, 0⟩ [(2, ⟨211106232532992, 70368744177664⟩)],
  .live 0 140737488355328 ⟨0, 0⟩ [],
  .live 512 140737488355328 ⟨0, 0⟩ [(2, ⟨211106232532992, 351843720888320⟩)],
  .live 32 70368744177664 ⟨0, 0⟩ [(2, ⟨70368744177664, 211106232532992⟩)],
  .live 544 70368744177664 ⟨0, 0⟩ [(2, ⟨140737488355328, 211106232532992⟩)],
  .live 32 70368744177664 ⟨0, 0⟩ [(2, ⟨0, 0⟩)],
  .live 544 70368744177664 ⟨0, 0⟩ [(2, ⟨70368744177664, 140737488355328⟩)]]
private theorem deposits5 : snapshotDeposits 3 (cellAt pilot 5) s5 = ds5 := by cbv
private theorem split5 : DepositBatches.split 3 6 ds5 = batch5 := by rfl
private def s6 : ReplaySnapshot := ⟨batch5_value.2, ⟨0, 0⟩⟩
private theorem step5 : summaryAdvance 3 6 3 (cellAt pilot 5) s5 = s6 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 5) s5)).summary = batch5_value := by
    rw [deposits5, split5, batch5_checked]
  exact summaryAdvance_of_certificate h
private def batch6L : DepositBatches := .batch [.live 0 281474976710656 ⟨0, 0⟩ [],
  .live 32 281474976710656 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)]]
private def batch6L_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨140737488355328, 281474976710656⟩)])]⟩
private theorem batch6L_checked : batch6L.summary = batch6L_value := by cbv <;> rfl
private def batch6R : DepositBatches := .batch [.live 512 281474976710656 ⟨0, 0⟩ [(2, ⟨351843720888320, 351843720888320⟩)],
  .live 544 281474976710656 ⟨0, 0⟩ [(2, ⟨422212465065984, 422212465065984⟩)]]
private def batch6R_value : BatchSummary := ⟨⟨0, 0⟩, [(512, sparseTally 281474976710656 [(2, ⟨351843720888320, 351843720888320⟩)]),
  (544, sparseTally 281474976710656 [(2, ⟨422212465065984, 422212465065984⟩)])]⟩
private theorem batch6R_checked : batch6R.summary = batch6R_value := by cbv <;> rfl
private def batch6 : DepositBatches := .combine batch6L batch6R
private def batch6_value : BatchSummary := ⟨⟨0, 0⟩, [(0, { ways := 281474976710656 }),
  (32, sparseTally 281474976710656 [(2, ⟨140737488355328, 281474976710656⟩)]),
  (512, sparseTally 281474976710656 [(2, ⟨351843720888320, 351843720888320⟩)]),
  (544, sparseTally 281474976710656 [(2, ⟨422212465065984, 422212465065984⟩)])]⟩
private theorem batch6_merge : combineSummaries batch6L_value batch6R_value = batch6_value := by cbv <;> rfl
private theorem batch6_checked : batch6.summary = batch6_value :=
  DepositBatches.summary_of_children batch6L_checked batch6R_checked batch6_merge
private def ds6 : List Deposit := [.live 0 281474976710656 ⟨0, 0⟩ [],
  .live 32 281474976710656 ⟨0, 0⟩ [(2, ⟨140737488355328, 281474976710656⟩)],
  .live 512 281474976710656 ⟨0, 0⟩ [(2, ⟨351843720888320, 351843720888320⟩)],
  .live 544 281474976710656 ⟨0, 0⟩ [(2, ⟨422212465065984, 422212465065984⟩)]]
private theorem deposits6 : snapshotDeposits 3 (cellAt pilot 6) s6 = ds6 := by cbv
private theorem split6 : DepositBatches.split 3 6 ds6 = batch6 := by rfl
private def s7 : ReplaySnapshot := ⟨batch6_value.2, ⟨0, 0⟩⟩
private theorem step6 : summaryAdvance 3 6 3 (cellAt pilot 6) s6 = s7 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 6) s6)).summary = batch6_value := by
    rw [deposits6, split6, batch6_checked]
  exact summaryAdvance_of_certificate h
private def batch7L : DepositBatches := .batch [.live 16 281474976710656 ⟨0, 0⟩ [],
  .live 16 281474976710656 ⟨140737488355328, 281474976710656⟩ []]
private def batch7L_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 562949953421312 [(1, ⟨140737488355328, 281474976710656⟩)])]⟩
private theorem batch7L_checked : batch7L.summary = batch7L_value := by cbv <;> rfl
private def batch7R : DepositBatches := .batch [.live 528 281474976710656 ⟨0, 0⟩ [(2, ⟨351843720888320, 351843720888320⟩)],
  .live 272 281474976710656 ⟨422212465065984, 422212465065984⟩ []]
private def batch7R_value : BatchSummary := ⟨⟨0, 0⟩, [(272, sparseTally 281474976710656 [(1, ⟨422212465065984, 422212465065984⟩)]),
  (528, sparseTally 281474976710656 [(2, ⟨351843720888320, 351843720888320⟩)])]⟩
private theorem batch7R_checked : batch7R.summary = batch7R_value := by cbv <;> rfl
private def batch7 : DepositBatches := .combine batch7L batch7R
private def batch7_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 562949953421312 [(1, ⟨140737488355328, 281474976710656⟩)]),
  (272, sparseTally 281474976710656 [(1, ⟨422212465065984, 422212465065984⟩)]),
  (528, sparseTally 281474976710656 [(2, ⟨351843720888320, 351843720888320⟩)])]⟩
private theorem batch7_merge : combineSummaries batch7L_value batch7R_value = batch7_value := by cbv <;> rfl
private theorem batch7_checked : batch7.summary = batch7_value :=
  DepositBatches.summary_of_children batch7L_checked batch7R_checked batch7_merge
private def ds7 : List Deposit := [.live 16 281474976710656 ⟨0, 0⟩ [],
  .live 16 281474976710656 ⟨140737488355328, 281474976710656⟩ [],
  .live 528 281474976710656 ⟨0, 0⟩ [(2, ⟨351843720888320, 351843720888320⟩)],
  .live 272 281474976710656 ⟨422212465065984, 422212465065984⟩ []]
private theorem deposits7 : snapshotDeposits 3 (cellAt pilot 7) s7 = ds7 := by cbv
private theorem split7 : DepositBatches.split 3 6 ds7 = batch7 := by rfl
private def s8 : ReplaySnapshot := ⟨batch7_value.2, ⟨0, 0⟩⟩
private theorem step7 : summaryAdvance 3 6 3 (cellAt pilot 7) s7 = s8 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 7) s7)).summary = batch7_value := by
    rw [deposits7, split7, batch7_checked]
  exact summaryAdvance_of_certificate h
private def batch8L : DepositBatches := .batch [.live 16 281474976710656 ⟨70368744177664, 140737488355328⟩ [],
  .live 272 281474976710656 ⟨351843720888320, 140737488355328⟩ [],
  .live 16 140737488355328 ⟨211106232532992, 211106232532992⟩ []]
private def batch8L_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 422212465065984 [(1, ⟨281474976710656, 351843720888320⟩)]),
  (272, sparseTally 281474976710656 [(1, ⟨351843720888320, 140737488355328⟩)])]⟩
private theorem batch8L_checked : batch8L.summary = batch8L_value := by cbv <;> rfl
private def batch8R : DepositBatches := .batch [.live 272 140737488355328 ⟨351843720888320, 211106232532992⟩ [],
  .live 16 140737488355328 ⟨0, 0⟩ [],
  .live 272 140737488355328 ⟨316659348799488, 175921860444160⟩ []]
private def batch8R_value : BatchSummary := ⟨⟨0, 0⟩, [(16, { ways := 140737488355328 }),
  (272, sparseTally 281474976710656 [(1, ⟨668503069687808, 387028092977152⟩)])]⟩
private theorem batch8R_checked : batch8R.summary = batch8R_value := by cbv <;> rfl
private def batch8 : DepositBatches := .combine batch8L batch8R
private def batch8_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 562949953421312 [(1, ⟨281474976710656, 351843720888320⟩)]),
  (272, sparseTally 562949953421312 [(1, ⟨1020346790576128, 527765581332480⟩)])]⟩
private theorem batch8_merge : combineSummaries batch8L_value batch8R_value = batch8_value := by cbv <;> rfl
private theorem batch8_checked : batch8.summary = batch8_value :=
  DepositBatches.summary_of_children batch8L_checked batch8R_checked batch8_merge
private def ds8 : List Deposit := [.live 16 281474976710656 ⟨70368744177664, 140737488355328⟩ [],
  .live 272 281474976710656 ⟨351843720888320, 140737488355328⟩ [],
  .live 16 140737488355328 ⟨211106232532992, 211106232532992⟩ [],
  .live 272 140737488355328 ⟨351843720888320, 211106232532992⟩ [],
  .live 16 140737488355328 ⟨0, 0⟩ [],
  .live 272 140737488355328 ⟨316659348799488, 175921860444160⟩ []]
private theorem deposits8 : snapshotDeposits 3 (cellAt pilot 8) s8 = ds8 := by cbv
private theorem split8 : DepositBatches.split 3 6 ds8 = batch8 := by rfl
private def s9 : ReplaySnapshot := ⟨batch8_value.2, ⟨0, 0⟩⟩
private theorem step8 : summaryAdvance 3 6 3 (cellAt pilot 8) s8 = s9 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 8) s8)).summary = batch8_value := by
    rw [deposits8, split8, batch8_checked]
  exact summaryAdvance_of_certificate h
private def batch9 : DepositBatches := .batch [.live 16 562949953421312 ⟨281474976710656, 351843720888320⟩ [],
  .live 272 562949953421312 ⟨1020346790576128, 527765581332480⟩ []]
private def batch9_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 562949953421312 [(1, ⟨281474976710656, 351843720888320⟩)]),
  (272, sparseTally 562949953421312 [(1, ⟨1020346790576128, 527765581332480⟩)])]⟩
private theorem batch9_checked : batch9.summary = batch9_value := by cbv <;> rfl
private def ds9 : List Deposit := [.live 16 562949953421312 ⟨281474976710656, 351843720888320⟩ [],
  .live 272 562949953421312 ⟨1020346790576128, 527765581332480⟩ []]
private theorem deposits9 : snapshotDeposits 3 (cellAt pilot 9) s9 = ds9 := by cbv
private theorem split9 : DepositBatches.split 3 6 ds9 = batch9 := by rfl
private def s10 : ReplaySnapshot := ⟨batch9_value.2, ⟨0, 0⟩⟩
private theorem step9 : summaryAdvance 3 6 3 (cellAt pilot 9) s9 = s10 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 9) s9)).summary = batch9_value := by
    rw [deposits9, split9, batch9_checked]
  exact summaryAdvance_of_certificate h
private def batch10L : DepositBatches := .batch [.finished ⟨140737488355328, 175921860444160⟩,
  .live 16 281474976710656 ⟨140737488355328, 175921860444160⟩ []]
private def batch10L_value : BatchSummary := ⟨⟨140737488355328, 175921860444160⟩, [(16, sparseTally 281474976710656 [(1, ⟨140737488355328, 175921860444160⟩)])]⟩
private theorem batch10L_checked : batch10L.summary = batch10L_value := by cbv <;> rfl
private def batch10R : DepositBatches := .batch [.live 256 281474976710656 ⟨510173395288064, 263882790666240⟩ [],
  .live 272 281474976710656 ⟨510173395288064, 263882790666240⟩ []]
private def batch10R_value : BatchSummary := ⟨⟨0, 0⟩, [(256, sparseTally 281474976710656 [(1, ⟨510173395288064, 263882790666240⟩)]),
  (272, sparseTally 281474976710656 [(1, ⟨510173395288064, 263882790666240⟩)])]⟩
private theorem batch10R_checked : batch10R.summary = batch10R_value := by cbv <;> rfl
private def batch10 : DepositBatches := .combine batch10L batch10R
private def batch10_value : BatchSummary := ⟨⟨140737488355328, 175921860444160⟩, [(16, sparseTally 281474976710656 [(1, ⟨140737488355328, 175921860444160⟩)]),
  (256, sparseTally 281474976710656 [(1, ⟨510173395288064, 263882790666240⟩)]),
  (272, sparseTally 281474976710656 [(1, ⟨510173395288064, 263882790666240⟩)])]⟩
private theorem batch10_merge : combineSummaries batch10L_value batch10R_value = batch10_value := by cbv <;> rfl
private theorem batch10_checked : batch10.summary = batch10_value :=
  DepositBatches.summary_of_children batch10L_checked batch10R_checked batch10_merge
private def ds10 : List Deposit := [.finished ⟨140737488355328, 175921860444160⟩,
  .live 16 281474976710656 ⟨140737488355328, 175921860444160⟩ [],
  .live 256 281474976710656 ⟨510173395288064, 263882790666240⟩ [],
  .live 272 281474976710656 ⟨510173395288064, 263882790666240⟩ []]
private theorem deposits10 : snapshotDeposits 3 (cellAt pilot 10) s10 = ds10 := by cbv
private theorem split10 : DepositBatches.split 3 6 ds10 = batch10 := by rfl
private def s11 : ReplaySnapshot := ⟨batch10_value.2, ⟨140737488355328, 175921860444160⟩⟩
private theorem step10 : summaryAdvance 3 6 3 (cellAt pilot 10) s10 = s11 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 10) s10)).summary = batch10_value := by
    rw [deposits10, split10, batch10_checked]
  exact summaryAdvance_of_certificate h
private def batch11L : DepositBatches := .batch [.live 16 140737488355328 ⟨70368744177664, 87960930222080⟩ [],
  .live 272 140737488355328 ⟨211106232532992, 87960930222080⟩ [],
  .finished ⟨255086697644032, 131941395333120⟩]
private def batch11L_value : BatchSummary := ⟨⟨255086697644032, 131941395333120⟩, [(16, sparseTally 140737488355328 [(1, ⟨70368744177664, 87960930222080⟩)]),
  (272, sparseTally 140737488355328 [(1, ⟨211106232532992, 87960930222080⟩)])]⟩
private theorem batch11L_checked : batch11L.summary = batch11L_value := by cbv <;> rfl
private def batch11R : DepositBatches := .batch [.live 256 140737488355328 ⟨395824185999360, 131941395333120⟩ [],
  .live 16 140737488355328 ⟨255086697644032, 131941395333120⟩ [],
  .live 272 140737488355328 ⟨395824185999360, 131941395333120⟩ []]
private def batch11R_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 140737488355328 [(1, ⟨255086697644032, 131941395333120⟩)]),
  (256, sparseTally 140737488355328 [(1, ⟨395824185999360, 131941395333120⟩)]),
  (272, sparseTally 140737488355328 [(1, ⟨395824185999360, 131941395333120⟩)])]⟩
private theorem batch11R_checked : batch11R.summary = batch11R_value := by cbv <;> rfl
private def batch11 : DepositBatches := .combine batch11L batch11R
private def batch11_value : BatchSummary := ⟨⟨255086697644032, 131941395333120⟩, [(16, sparseTally 281474976710656 [(1, ⟨325455441821696, 219902325555200⟩)]),
  (256, sparseTally 140737488355328 [(1, ⟨395824185999360, 131941395333120⟩)]),
  (272, sparseTally 281474976710656 [(1, ⟨606930418532352, 219902325555200⟩)])]⟩
private theorem batch11_merge : combineSummaries batch11L_value batch11R_value = batch11_value := by cbv <;> rfl
private theorem batch11_checked : batch11.summary = batch11_value :=
  DepositBatches.summary_of_children batch11L_checked batch11R_checked batch11_merge
private def ds11 : List Deposit := [.live 16 140737488355328 ⟨70368744177664, 87960930222080⟩ [],
  .live 272 140737488355328 ⟨211106232532992, 87960930222080⟩ [],
  .finished ⟨255086697644032, 131941395333120⟩,
  .live 256 140737488355328 ⟨395824185999360, 131941395333120⟩ [],
  .live 16 140737488355328 ⟨255086697644032, 131941395333120⟩ [],
  .live 272 140737488355328 ⟨395824185999360, 131941395333120⟩ []]
private theorem deposits11 : snapshotDeposits 3 (cellAt pilot 11) s11 = ds11 := by cbv
private theorem split11 : DepositBatches.split 3 6 ds11 = batch11 := by rfl
private def s12 : ReplaySnapshot := ⟨batch11_value.2, ⟨395824185999360, 307863255777280⟩⟩
private theorem step11 : summaryAdvance 3 6 3 (cellAt pilot 11) s11 = s12 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 11) s11)).summary = batch11_value := by
    rw [deposits11, split11, batch11_checked]
  exact summaryAdvance_of_certificate h
private def batch12L : DepositBatches := .batch [.live 16 140737488355328 ⟨162727720910848, 109951162777600⟩ [],
  .live 18 140737488355328 ⟨162727720910848, 109951162777600⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 256 70368744177664 ⟨197912092999680, 65970697666560⟩ []]
private def batch12L_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 140737488355328 [(1, ⟨162727720910848, 109951162777600⟩)]),
  (18, sparseTally 140737488355328 [(1, ⟨162727720910848, 109951162777600⟩), (2, ⟨0, 281474976710656⟩)]),
  (256, sparseTally 70368744177664 [(1, ⟨197912092999680, 65970697666560⟩)])]⟩
private theorem batch12L_checked : batch12L.summary = batch12L_value := by cbv <;> rfl
private def batch12R : DepositBatches := .batch [.live 258 70368744177664 ⟨197912092999680, 65970697666560⟩ [(2, ⟨0, 140737488355328⟩)],
  .live 272 140737488355328 ⟨303465209266176, 109951162777600⟩ [],
  .live 274 140737488355328 ⟨303465209266176, 109951162777600⟩ [(2, ⟨0, 281474976710656⟩)]]
private def batch12R_value : BatchSummary := ⟨⟨0, 0⟩, [(258, sparseTally 70368744177664 [(1, ⟨197912092999680, 65970697666560⟩), (2, ⟨0, 140737488355328⟩)]),
  (272, sparseTally 140737488355328 [(1, ⟨303465209266176, 109951162777600⟩)]),
  (274, sparseTally 140737488355328 [(1, ⟨303465209266176, 109951162777600⟩), (2, ⟨0, 281474976710656⟩)])]⟩
private theorem batch12R_checked : batch12R.summary = batch12R_value := by cbv <;> rfl
private def batch12 : DepositBatches := .combine batch12L batch12R
private def batch12_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 140737488355328 [(1, ⟨162727720910848, 109951162777600⟩)]),
  (18, sparseTally 140737488355328 [(1, ⟨162727720910848, 109951162777600⟩), (2, ⟨0, 281474976710656⟩)]),
  (256, sparseTally 70368744177664 [(1, ⟨197912092999680, 65970697666560⟩)]),
  (258, sparseTally 70368744177664 [(1, ⟨197912092999680, 65970697666560⟩), (2, ⟨0, 140737488355328⟩)]),
  (272, sparseTally 140737488355328 [(1, ⟨303465209266176, 109951162777600⟩)]),
  (274, sparseTally 140737488355328 [(1, ⟨303465209266176, 109951162777600⟩), (2, ⟨0, 281474976710656⟩)])]⟩
private theorem batch12_merge : combineSummaries batch12L_value batch12R_value = batch12_value := by cbv <;> rfl
private theorem batch12_checked : batch12.summary = batch12_value :=
  DepositBatches.summary_of_children batch12L_checked batch12R_checked batch12_merge
private def ds12 : List Deposit := [.live 16 140737488355328 ⟨162727720910848, 109951162777600⟩ [],
  .live 18 140737488355328 ⟨162727720910848, 109951162777600⟩ [(2, ⟨0, 281474976710656⟩)],
  .live 256 70368744177664 ⟨197912092999680, 65970697666560⟩ [],
  .live 258 70368744177664 ⟨197912092999680, 65970697666560⟩ [(2, ⟨0, 140737488355328⟩)],
  .live 272 140737488355328 ⟨303465209266176, 109951162777600⟩ [],
  .live 274 140737488355328 ⟨303465209266176, 109951162777600⟩ [(2, ⟨0, 281474976710656⟩)]]
private theorem deposits12 : snapshotDeposits 3 (cellAt pilot 12) s12 = ds12 := by cbv
private theorem split12 : DepositBatches.split 3 6 ds12 = batch12 := by rfl
private def s13 : ReplaySnapshot := ⟨batch12_value.2, ⟨395824185999360, 307863255777280⟩⟩
private theorem step12 : summaryAdvance 3 6 3 (cellAt pilot 12) s12 = s13 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 12) s12)).summary = batch12_value := by
    rw [deposits12, split12, batch12_checked]
  exact summaryAdvance_of_certificate h
private def batch13LL : DepositBatches := .batch [.finished ⟨81363860455424, 54975581388800⟩,
  .live 16 70368744177664 ⟨151732604633088, 54975581388800⟩ [],
  .finished ⟨81363860455424, 54975581388800⟩]
private def batch13LL_value : BatchSummary := ⟨⟨162727720910848, 109951162777600⟩, [(16, sparseTally 70368744177664 [(1, ⟨151732604633088, 54975581388800⟩)])]⟩
private theorem batch13LL_checked : batch13LL.summary = batch13LL_value := by cbv <;> rfl
private def batch13LR : DepositBatches := .batch [.live 17 70368744177664 ⟨151732604633088, 195713069744128⟩ [],
  .live 256 35184372088832 ⟨98956046499840, 32985348833280⟩ [],
  .live 288 35184372088832 ⟨98956046499840, 32985348833280⟩ [(2, ⟨35184372088832, 0⟩)]]
private def batch13LR_value : BatchSummary := ⟨⟨0, 0⟩, [(17, sparseTally 70368744177664 [(1, ⟨151732604633088, 195713069744128⟩)]),
  (256, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩)]),
  (288, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨35184372088832, 0⟩)])]⟩
private theorem batch13LR_checked : batch13LR.summary = batch13LR_value := by cbv <;> rfl
private def batch13L : DepositBatches := .combine batch13LL batch13LR
private def batch13L_value : BatchSummary := ⟨⟨162727720910848, 109951162777600⟩, [(16, sparseTally 70368744177664 [(1, ⟨151732604633088, 54975581388800⟩)]),
  (17, sparseTally 70368744177664 [(1, ⟨151732604633088, 195713069744128⟩)]),
  (256, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩)]),
  (288, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨35184372088832, 0⟩)])]⟩
private theorem batch13L_merge : combineSummaries batch13LL_value batch13LR_value = batch13L_value := by cbv <;> rfl
private theorem batch13L_checked : batch13L.summary = batch13L_value :=
  DepositBatches.summary_of_children batch13LL_checked batch13LR_checked batch13L_merge
private def batch13RL : DepositBatches := .batch [.live 258 35184372088832 ⟨98956046499840, 32985348833280⟩ [(2, ⟨0, 70368744177664⟩)],
  .live 290 35184372088832 ⟨98956046499840, 32985348833280⟩ [(2, ⟨35184372088832, 70368744177664⟩)],
  .live 256 70368744177664 ⟨151732604633088, 54975581388800⟩ []]
private def batch13RL_value : BatchSummary := ⟨⟨0, 0⟩, [(256, sparseTally 70368744177664 [(1, ⟨151732604633088, 54975581388800⟩)]),
  (258, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨0, 70368744177664⟩)]),
  (290, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨35184372088832, 70368744177664⟩)])]⟩
private theorem batch13RL_checked : batch13RL.summary = batch13RL_value := by cbv <;> rfl
private def batch13RR : DepositBatches := .batch [.live 272 70368744177664 ⟨222101348810752, 54975581388800⟩ [],
  .live 258 70368744177664 ⟨151732604633088, 54975581388800⟩ [(2, ⟨0, 140737488355328⟩)],
  .live 273 70368744177664 ⟨222101348810752, 195713069744128⟩ []]
private def batch13RR_value : BatchSummary := ⟨⟨0, 0⟩, [(258, sparseTally 70368744177664 [(1, ⟨151732604633088, 54975581388800⟩), (2, ⟨0, 140737488355328⟩)]),
  (272, sparseTally 70368744177664 [(1, ⟨222101348810752, 54975581388800⟩)]),
  (273, sparseTally 70368744177664 [(1, ⟨222101348810752, 195713069744128⟩)])]⟩
private theorem batch13RR_checked : batch13RR.summary = batch13RR_value := by cbv <;> rfl
private def batch13R : DepositBatches := .combine batch13RL batch13RR
private def batch13R_value : BatchSummary := ⟨⟨0, 0⟩, [(256, sparseTally 70368744177664 [(1, ⟨151732604633088, 54975581388800⟩)]),
  (258, sparseTally 105553116266496 [(1, ⟨250688651132928, 87960930222080⟩), (2, ⟨0, 211106232532992⟩)]),
  (272, sparseTally 70368744177664 [(1, ⟨222101348810752, 54975581388800⟩)]),
  (273, sparseTally 70368744177664 [(1, ⟨222101348810752, 195713069744128⟩)]),
  (290, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨35184372088832, 70368744177664⟩)])]⟩
private theorem batch13R_merge : combineSummaries batch13RL_value batch13RR_value = batch13R_value := by cbv <;> rfl
private theorem batch13R_checked : batch13R.summary = batch13R_value :=
  DepositBatches.summary_of_children batch13RL_checked batch13RR_checked batch13R_merge
private def batch13 : DepositBatches := .combine batch13L batch13R
private def batch13_value : BatchSummary := ⟨⟨162727720910848, 109951162777600⟩, [(16, sparseTally 70368744177664 [(1, ⟨151732604633088, 54975581388800⟩)]),
  (17, sparseTally 70368744177664 [(1, ⟨151732604633088, 195713069744128⟩)]),
  (256, sparseTally 105553116266496 [(1, ⟨250688651132928, 87960930222080⟩)]),
  (258, sparseTally 105553116266496 [(1, ⟨250688651132928, 87960930222080⟩), (2, ⟨0, 211106232532992⟩)]),
  (272, sparseTally 70368744177664 [(1, ⟨222101348810752, 54975581388800⟩)]),
  (273, sparseTally 70368744177664 [(1, ⟨222101348810752, 195713069744128⟩)]),
  (288, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨35184372088832, 0⟩)]),
  (290, sparseTally 35184372088832 [(1, ⟨98956046499840, 32985348833280⟩), (2, ⟨35184372088832, 70368744177664⟩)])]⟩
private theorem batch13_merge : combineSummaries batch13L_value batch13R_value = batch13_value := by cbv <;> rfl
private theorem batch13_checked : batch13.summary = batch13_value :=
  DepositBatches.summary_of_children batch13L_checked batch13R_checked batch13_merge
private def ds13 : List Deposit := [.finished ⟨81363860455424, 54975581388800⟩,
  .live 16 70368744177664 ⟨151732604633088, 54975581388800⟩ [],
  .finished ⟨81363860455424, 54975581388800⟩,
  .live 17 70368744177664 ⟨151732604633088, 195713069744128⟩ [],
  .live 256 35184372088832 ⟨98956046499840, 32985348833280⟩ [],
  .live 288 35184372088832 ⟨98956046499840, 32985348833280⟩ [(2, ⟨35184372088832, 0⟩)],
  .live 258 35184372088832 ⟨98956046499840, 32985348833280⟩ [(2, ⟨0, 70368744177664⟩)],
  .live 290 35184372088832 ⟨98956046499840, 32985348833280⟩ [(2, ⟨35184372088832, 70368744177664⟩)],
  .live 256 70368744177664 ⟨151732604633088, 54975581388800⟩ [],
  .live 272 70368744177664 ⟨222101348810752, 54975581388800⟩ [],
  .live 258 70368744177664 ⟨151732604633088, 54975581388800⟩ [(2, ⟨0, 140737488355328⟩)],
  .live 273 70368744177664 ⟨222101348810752, 195713069744128⟩ []]
private theorem deposits13 : snapshotDeposits 3 (cellAt pilot 13) s13 = ds13 := by cbv
private theorem split13 : DepositBatches.split 3 6 ds13 = batch13 := by rfl
private def s14 : ReplaySnapshot := ⟨batch13_value.2, ⟨558551906910208, 417814418554880⟩⟩
private theorem step13 : summaryAdvance 3 6 3 (cellAt pilot 13) s13 = s14 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 13) s13)).summary = batch13_value := by
    rw [deposits13, split13, batch13_checked]
  exact summaryAdvance_of_certificate h
private def batch14LLL : DepositBatches := .batch [.live 16 35184372088832 ⟨75866302316544, 27487790694400⟩ [],
  .live 272 35184372088832 ⟨75866302316544, 97856534872064⟩ []]
private def batch14LLL_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 35184372088832 [(1, ⟨75866302316544, 27487790694400⟩)]),
  (272, sparseTally 35184372088832 [(1, ⟨75866302316544, 97856534872064⟩)])]⟩
private theorem batch14LLL_checked : batch14LLL.summary = batch14LLL_value := by cbv <;> rfl
private def batch14LLR : DepositBatches := .batch [.live 17 35184372088832 ⟨75866302316544, 97856534872064⟩ [],
  .live 273 35184372088832 ⟨75866302316544, 168225279049728⟩ []]
private def batch14LLR_value : BatchSummary := ⟨⟨0, 0⟩, [(17, sparseTally 35184372088832 [(1, ⟨75866302316544, 97856534872064⟩)]),
  (273, sparseTally 35184372088832 [(1, ⟨75866302316544, 168225279049728⟩)])]⟩
private theorem batch14LLR_checked : batch14LLR.summary = batch14LLR_value := by cbv <;> rfl
private def batch14LL : DepositBatches := .combine batch14LLL batch14LLR
private def batch14LL_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 35184372088832 [(1, ⟨75866302316544, 27487790694400⟩)]),
  (17, sparseTally 35184372088832 [(1, ⟨75866302316544, 97856534872064⟩)]),
  (272, sparseTally 35184372088832 [(1, ⟨75866302316544, 97856534872064⟩)]),
  (273, sparseTally 35184372088832 [(1, ⟨75866302316544, 168225279049728⟩)])]⟩
private theorem batch14LL_merge : combineSummaries batch14LLL_value batch14LLR_value = batch14LL_value := by cbv <;> rfl
private theorem batch14LL_checked : batch14LL.summary = batch14LL_value :=
  DepositBatches.summary_of_children batch14LLL_checked batch14LLR_checked batch14LL_merge
private def batch14LRL : DepositBatches := .batch [.finished ⟨125344325566464, 43980465111040⟩,
  .live 256 52776558133248 ⟨125344325566464, 149533581377536⟩ []]
private def batch14LRL_value : BatchSummary := ⟨⟨125344325566464, 43980465111040⟩, [(256, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩)])]⟩
private theorem batch14LRL_checked : batch14LRL.summary = batch14LRL_value := by cbv <;> rfl
private def batch14LRR : DepositBatches := .batch [.finished ⟨125344325566464, 43980465111040⟩,
  .live 258 52776558133248 ⟨125344325566464, 149533581377536⟩ [(2, ⟨0, 105553116266496⟩)]]
private def batch14LRR_value : BatchSummary := ⟨⟨125344325566464, 43980465111040⟩, [(258, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩), (2, ⟨0, 105553116266496⟩)])]⟩
private theorem batch14LRR_checked : batch14LRR.summary = batch14LRR_value := by cbv <;> rfl
private def batch14LR : DepositBatches := .combine batch14LRL batch14LRR
private def batch14LR_value : BatchSummary := ⟨⟨250688651132928, 87960930222080⟩, [(256, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩)]),
  (258, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩), (2, ⟨0, 105553116266496⟩)])]⟩
private theorem batch14LR_merge : combineSummaries batch14LRL_value batch14LRR_value = batch14LR_value := by cbv <;> rfl
private theorem batch14LR_checked : batch14LR.summary = batch14LR_value :=
  DepositBatches.summary_of_children batch14LRL_checked batch14LRR_checked batch14LR_merge
private def batch14L : DepositBatches := .combine batch14LL batch14LR
private def batch14L_value : BatchSummary := ⟨⟨250688651132928, 87960930222080⟩, [(16, sparseTally 35184372088832 [(1, ⟨75866302316544, 27487790694400⟩)]),
  (17, sparseTally 35184372088832 [(1, ⟨75866302316544, 97856534872064⟩)]),
  (256, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩)]),
  (258, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩), (2, ⟨0, 105553116266496⟩)]),
  (272, sparseTally 35184372088832 [(1, ⟨75866302316544, 97856534872064⟩)]),
  (273, sparseTally 35184372088832 [(1, ⟨75866302316544, 168225279049728⟩)])]⟩
private theorem batch14L_merge : combineSummaries batch14LL_value batch14LR_value = batch14L_value := by cbv <;> rfl
private theorem batch14L_checked : batch14L.summary = batch14L_value :=
  DepositBatches.summary_of_children batch14LL_checked batch14LR_checked batch14L_merge
private def batch14RLL : DepositBatches := .batch [.live 16 35184372088832 ⟨111050674405376, 27487790694400⟩ [],
  .live 272 35184372088832 ⟨111050674405376, 97856534872064⟩ []]
private def batch14RLL_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 35184372088832 [(1, ⟨111050674405376, 27487790694400⟩)]),
  (272, sparseTally 35184372088832 [(1, ⟨111050674405376, 97856534872064⟩)])]⟩
private theorem batch14RLL_checked : batch14RLL.summary = batch14RLL_value := by cbv <;> rfl
private def batch14RLR : DepositBatches := .batch [.live 17 35184372088832 ⟨111050674405376, 97856534872064⟩ [],
  .live 273 35184372088832 ⟨111050674405376, 168225279049728⟩ []]
private def batch14RLR_value : BatchSummary := ⟨⟨0, 0⟩, [(17, sparseTally 35184372088832 [(1, ⟨111050674405376, 97856534872064⟩)]),
  (273, sparseTally 35184372088832 [(1, ⟨111050674405376, 168225279049728⟩)])]⟩
private theorem batch14RLR_checked : batch14RLR.summary = batch14RLR_value := by cbv <;> rfl
private def batch14RL : DepositBatches := .combine batch14RLL batch14RLR
private def batch14RL_value : BatchSummary := ⟨⟨0, 0⟩, [(16, sparseTally 35184372088832 [(1, ⟨111050674405376, 27487790694400⟩)]),
  (17, sparseTally 35184372088832 [(1, ⟨111050674405376, 97856534872064⟩)]),
  (272, sparseTally 35184372088832 [(1, ⟨111050674405376, 97856534872064⟩)]),
  (273, sparseTally 35184372088832 [(1, ⟨111050674405376, 168225279049728⟩)])]⟩
private theorem batch14RL_merge : combineSummaries batch14RLL_value batch14RLR_value = batch14RL_value := by cbv <;> rfl
private theorem batch14RL_checked : batch14RL.summary = batch14RL_value :=
  DepositBatches.summary_of_children batch14RLL_checked batch14RLR_checked batch14RL_merge
private def batch14RRL : DepositBatches := .batch [.finished ⟨49478023249920, 16492674416640⟩,
  .live 272 17592186044416 ⟨67070209294336, 51677046505472⟩ []]
private def batch14RRL_value : BatchSummary := ⟨⟨49478023249920, 16492674416640⟩, [(272, sparseTally 17592186044416 [(1, ⟨67070209294336, 51677046505472⟩)])]⟩
private theorem batch14RRL_checked : batch14RRL.summary = batch14RRL_value := by cbv <;> rfl
private def batch14RRR : DepositBatches := .batch [.finished ⟨49478023249920, 16492674416640⟩,
  .live 273 17592186044416 ⟨67070209294336, 86861418594304⟩ []]
private def batch14RRR_value : BatchSummary := ⟨⟨49478023249920, 16492674416640⟩, [(273, sparseTally 17592186044416 [(1, ⟨67070209294336, 86861418594304⟩)])]⟩
private theorem batch14RRR_checked : batch14RRR.summary = batch14RRR_value := by cbv <;> rfl
private def batch14RR : DepositBatches := .combine batch14RRL batch14RRR
private def batch14RR_value : BatchSummary := ⟨⟨98956046499840, 32985348833280⟩, [(272, sparseTally 17592186044416 [(1, ⟨67070209294336, 51677046505472⟩)]),
  (273, sparseTally 17592186044416 [(1, ⟨67070209294336, 86861418594304⟩)])]⟩
private theorem batch14RR_merge : combineSummaries batch14RRL_value batch14RRR_value = batch14RR_value := by cbv <;> rfl
private theorem batch14RR_checked : batch14RR.summary = batch14RR_value :=
  DepositBatches.summary_of_children batch14RRL_checked batch14RRR_checked batch14RR_merge
private def batch14R : DepositBatches := .combine batch14RL batch14RR
private def batch14R_value : BatchSummary := ⟨⟨98956046499840, 32985348833280⟩, [(16, sparseTally 35184372088832 [(1, ⟨111050674405376, 27487790694400⟩)]),
  (17, sparseTally 35184372088832 [(1, ⟨111050674405376, 97856534872064⟩)]),
  (272, sparseTally 52776558133248 [(1, ⟨178120883699712, 149533581377536⟩)]),
  (273, sparseTally 52776558133248 [(1, ⟨178120883699712, 255086697644032⟩)])]⟩
private theorem batch14R_merge : combineSummaries batch14RL_value batch14RR_value = batch14R_value := by cbv <;> rfl
private theorem batch14R_checked : batch14R.summary = batch14R_value :=
  DepositBatches.summary_of_children batch14RL_checked batch14RR_checked batch14R_merge
private def batch14 : DepositBatches := .combine batch14L batch14R
private def batch14_value : BatchSummary := ⟨⟨349644697632768, 120946279055360⟩, [(16, sparseTally 70368744177664 [(1, ⟨186916976721920, 54975581388800⟩)]),
  (17, sparseTally 70368744177664 [(1, ⟨186916976721920, 195713069744128⟩)]),
  (256, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩)]),
  (258, sparseTally 52776558133248 [(1, ⟨125344325566464, 149533581377536⟩), (2, ⟨0, 105553116266496⟩)]),
  (272, sparseTally 87960930222080 [(1, ⟨253987186016256, 247390116249600⟩)]),
  (273, sparseTally 87960930222080 [(1, ⟨253987186016256, 423311976693760⟩)])]⟩
private theorem batch14_merge : combineSummaries batch14L_value batch14R_value = batch14_value := by cbv <;> rfl
private theorem batch14_checked : batch14.summary = batch14_value :=
  DepositBatches.summary_of_children batch14L_checked batch14R_checked batch14_merge
private def ds14 : List Deposit := [.live 16 35184372088832 ⟨75866302316544, 27487790694400⟩ [],
  .live 272 35184372088832 ⟨75866302316544, 97856534872064⟩ [],
  .live 17 35184372088832 ⟨75866302316544, 97856534872064⟩ [],
  .live 273 35184372088832 ⟨75866302316544, 168225279049728⟩ [],
  .finished ⟨125344325566464, 43980465111040⟩,
  .live 256 52776558133248 ⟨125344325566464, 149533581377536⟩ [],
  .finished ⟨125344325566464, 43980465111040⟩,
  .live 258 52776558133248 ⟨125344325566464, 149533581377536⟩ [(2, ⟨0, 105553116266496⟩)],
  .live 16 35184372088832 ⟨111050674405376, 27487790694400⟩ [],
  .live 272 35184372088832 ⟨111050674405376, 97856534872064⟩ [],
  .live 17 35184372088832 ⟨111050674405376, 97856534872064⟩ [],
  .live 273 35184372088832 ⟨111050674405376, 168225279049728⟩ [],
  .finished ⟨49478023249920, 16492674416640⟩,
  .live 272 17592186044416 ⟨67070209294336, 51677046505472⟩ [],
  .finished ⟨49478023249920, 16492674416640⟩,
  .live 273 17592186044416 ⟨67070209294336, 86861418594304⟩ []]
private theorem deposits14 : snapshotDeposits 3 (cellAt pilot 14) s14 = ds14 := by cbv
private theorem split14 : DepositBatches.split 3 6 ds14 = batch14 := by rfl
private def s15 : ReplaySnapshot := ⟨batch14_value.2, ⟨908196604542976, 538760697610240⟩⟩
private theorem step14 : summaryAdvance 3 6 3 (cellAt pilot 14) s14 = s15 := by
  have h : (DepositBatches.split 3 6 (snapshotDeposits 3 (cellAt pilot 14) s14)).summary = batch14_value := by
    rw [deposits14, split14, batch14_checked]
  exact summaryAdvance_of_certificate h
private theorem final_snapshot :
    replaySummaries 3 6 pilot.width (rectangleCells pilot) initialSnapshot = s15 := by
  change replaySummaries 3 6 3 [cellAt pilot 0, cellAt pilot 1, cellAt pilot 2, cellAt pilot 3, cellAt pilot 4, cellAt pilot 5, cellAt pilot 6, cellAt pilot 7, cellAt pilot 8, cellAt pilot 9, cellAt pilot 10, cellAt pilot 11, cellAt pilot 12, cellAt pilot 13, cellAt pilot 14] s0 = s15
  simp only [replaySummaries, List.foldl_cons, List.foldl_nil, step0, step1, step2, step3, step4, step5, step6, step7, step8, step9, step10, step11, step12, step13, step14]
theorem certifiedStagedThreeByFive (corner : Bool) : coordinate corner (counterPure pilot) =
    if corner then 1759218604441600 else 2040693581152256 := by
  rw [← summaryCounter_eq 3 6 pilot corner, final_snapshot]
  cases corner <;> cbv <;> rfl
#print axioms certifiedStagedThreeByFive
end MO463658.FrontierCounter
