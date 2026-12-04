import FrontierNineteenRootLTallyLink
import FrontierNineteenRootRTallyLink
import FrontierNineteenInputLink
import FrontierNineteenBand00
import FrontierNineteenBand01
import FrontierNineteenBand02
import FrontierNineteenBand03
import FrontierNineteenBand04
import FrontierNineteenBand05
import FrontierNineteenBand06
import FrontierNineteenBand07
import FrontierNineteenBand08
import FrontierNineteenBand09
import FrontierNineteenBand10
import FrontierNineteenBand11
import FrontierNineteenBand12
import FrontierNineteenBand13
import FrontierNineteenBand14
import FrontierNineteenBand15
import FrontierNineteenBand16
import FrontierNineteenBand17
import FrontierNineteenBand18
import FrontierNineteenBand19
import FrontierNineteenBand20
import FrontierNineteenBand21
import FrontierNineteenBand22
import FrontierNineteenBand23
import FrontierNineteenBand24
import FrontierNineteenBand25
import FrontierNineteenBand26
import FrontierNineteenBand27
import FrontierNineteenBand28
import FrontierNineteenBand29
import FrontierNineteenBand30
import FrontierNineteenBand31
import FrontierNineteenBand32
import FrontierNineteenBand33
import FrontierNineteenBand34
import FrontierNineteenBand35
import FrontierNineteenBand36
import FrontierNineteenBand37
import FrontierNineteenBand38
import FrontierNineteenBand39
import FrontierNineteenBand40
import FrontierNineteenBand41
import FrontierNineteenBand42
import FrontierNineteenBand43
import FrontierNineteenBand44
import FrontierNineteenBand45
import FrontierNineteenBand46
import FrontierNineteenBand47
import FrontierNineteenBand48
import FrontierNineteenBand49
import FrontierNineteenBand50
import FrontierNineteenBand51
import FrontierNineteenBand52
import FrontierNineteenBand53
import FrontierNineteenBand54
import FrontierNineteenBand55
import FrontierNineteenBand56
import FrontierNineteenUpperL
import FrontierNineteenUpperR
import FrontierNineteenJoin
set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 12000000
namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter
attribute [local cbv_opaque] Nat.add
private def sparseTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩
private def mergeTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩
attribute [local cbv_opaque] sparseTally
private def rectangle (corner : Bool) : Rectangle := ⟨13, 37, 4, if corner then .corner else .side⟩
def target : DepositBatches := .combine targetL targetR

def target_inputs : List (Nat × Tally) := targetL_inputs ++ targetR_inputs
theorem target_source :
    target_inputs.flatMap (predecessorDeposits 13 (cellAt (rectangle false) 18))
      = target.deposits :=
  DepositBatches.source_of_children targetL_source targetR_source
def rootBands : BandedTallyMerge 0 2259522253226755 :=
  BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band0) (BandedTallyMerge.append (by decide) (by decide) (band1) (band2))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band3) (band4)) (BandedTallyMerge.append (by decide) (by decide) (band5) (band6)))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band7) (BandedTallyMerge.append (by decide) (by decide) (band8) (band9))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band10) (band11)) (BandedTallyMerge.append (by decide) (by decide) (band12) (band13))))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band14) (BandedTallyMerge.append (by decide) (by decide) (band15) (band16))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band17) (band18)) (BandedTallyMerge.append (by decide) (by decide) (band19) (band20)))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band21) (BandedTallyMerge.append (by decide) (by decide) (band22) (band23))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band24) (band25)) (BandedTallyMerge.append (by decide) (by decide) (band26) (band27)))))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band28) (BandedTallyMerge.append (by decide) (by decide) (band29) (band30))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band31) (band32)) (BandedTallyMerge.append (by decide) (by decide) (band33) (band34)))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band35) (BandedTallyMerge.append (by decide) (by decide) (band36) (band37))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band38) (band39)) (BandedTallyMerge.append (by decide) (by decide) (band40) (band41))))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band42) (BandedTallyMerge.append (by decide) (by decide) (band43) (band44))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band45) (band46)) (BandedTallyMerge.append (by decide) (by decide) (band47) (band48)))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band49) (band50)) (BandedTallyMerge.append (by decide) (by decide) (band51) (band52))) (BandedTallyMerge.append (by decide) (by decide) (BandedTallyMerge.append (by decide) (by decide) (band53) (band54)) (BandedTallyMerge.append (by decide) (by decide) (band55) (band56))))))

def target_value : BatchSummary := ⟨⟨0, 0⟩, rootBands.merged⟩

private theorem target_merge : combineSummaries targetL_value targetR_value = target_value :=
  let leftAligned : targetL_value.2 = rootBands.left := exact_left_tallies
  let rightAligned : targetR_value.2 = rootBands.right := exact_right_tallies
  Prod.ext rfl
    ((congrArg (fun left => mergeTallyGroups left targetR_value.2) leftAligned).trans
      ((congrArg (mergeTallyGroups rootBands.left) rightAligned).trans rootBands.verified))

theorem target_checked : target.summary = target_value :=
  DepositBatches.summary_of_children targetL_checked targetR_checked target_merge


#print axioms target_source
#print axioms target_checked

end MO463658.FrontierCounter.Nineteen
