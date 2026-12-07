import FrontierStage21RouteAssembly68
import FrontierStage20FullSnapshotChecked

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 30000000

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

private theorem prefixStep00 : wideExtendedRows19 <+: wideExtendedRows20 :=
  List.prefix_append wideExtendedRows19 wideBand20Rows
private theorem prefixStep01 : wideExtendedRows20 <+: wideExtendedRows21 :=
  List.prefix_append wideExtendedRows20 wideBand21Rows
private theorem prefixStep02 : wideExtendedRows21 <+: wideExtendedRows22 :=
  List.prefix_append wideExtendedRows21 wideBand22Rows
private theorem prefixStep03 : wideExtendedRows22 <+: wideExtendedRows23 :=
  List.prefix_append wideExtendedRows22 wideBand23Rows
private theorem prefixStep04 : wideExtendedRows23 <+: wideExtendedRows24 :=
  List.prefix_append wideExtendedRows23 wideBand24Rows
private theorem prefixStep05 : wideExtendedRows24 <+: wideExtendedRows25 :=
  List.prefix_append wideExtendedRows24 wideBand25Rows
private theorem prefixStep06 : wideExtendedRows25 <+: wideExtendedRows26 :=
  List.prefix_append wideExtendedRows25 wideBand26Rows
private theorem prefixStep07 : wideExtendedRows26 <+: wideExtendedRows27 :=
  List.prefix_append wideExtendedRows26 wideBand27Rows
private theorem prefixStep08 : wideExtendedRows27 <+: wideExtendedRows28 :=
  List.prefix_append wideExtendedRows27 wideBand28Rows
private theorem prefixStep09 : wideExtendedRows28 <+: wideExtendedRows29 :=
  List.prefix_append wideExtendedRows28 wideBand29Rows
private theorem prefixStep10 : wideExtendedRows29 <+: wideExtendedRows30 :=
  List.prefix_append wideExtendedRows29 wideBand30Rows
private theorem prefixStep11 : wideExtendedRows30 <+: wideExtendedRows31 :=
  List.prefix_append wideExtendedRows30 wideBand31Rows
private theorem prefixStep12 : wideExtendedRows31 <+: finalExtendedRows00 :=
  List.prefix_append wideExtendedRows31 finalBand00Rows
private theorem prefixStep13 : finalExtendedRows00 <+: finalExtendedRows01 :=
  List.prefix_append finalExtendedRows00 finalBand01Rows
private theorem prefixStep14 : finalExtendedRows01 <+: finalExtendedRows02 :=
  List.prefix_append finalExtendedRows01 finalBand02Rows
private theorem prefixStep15 : finalExtendedRows02 <+: finalExtendedRows03 :=
  List.prefix_append finalExtendedRows02 finalBand03Rows
private theorem prefixStep16 : finalExtendedRows03 <+: finalExtendedRows04 :=
  List.prefix_append finalExtendedRows03 finalBand04Rows
private theorem prefixStep17 : finalExtendedRows04 <+: finalExtendedRows05 :=
  List.prefix_append finalExtendedRows04 finalBand05Rows
private theorem prefixStep18 : finalExtendedRows05 <+: finalExtendedRows06 :=
  List.prefix_append finalExtendedRows05 finalBand06Rows
private theorem prefixStep19 : finalExtendedRows06 <+: finalExtendedRows07 :=
  List.prefix_append finalExtendedRows06 finalBand07Rows
private theorem prefixStep20 : finalExtendedRows07 <+: finalExtendedRows08 :=
  List.prefix_append finalExtendedRows07 finalBand08Rows
private theorem prefixStep21 : finalExtendedRows08 <+: finalExtendedRows09 :=
  List.prefix_append finalExtendedRows08 finalBand09Rows
private theorem prefixStep22 : finalExtendedRows09 <+: finalExtendedRows10 :=
  List.prefix_append finalExtendedRows09 finalBand10Rows
private theorem prefixStep23 : finalExtendedRows10 <+: finalExtendedRows11 :=
  List.prefix_append finalExtendedRows10 finalBand11Rows
private theorem prefixStep24 : finalExtendedRows11 <+: finalExtendedRows12 :=
  List.prefix_append finalExtendedRows11 finalBand12Rows
private theorem prefixStep25 : finalExtendedRows12 <+: finalExtendedRows13 :=
  List.prefix_append finalExtendedRows12 finalBand13Rows
private theorem prefixStep26 : finalExtendedRows13 <+: finalExtendedRows14 :=
  List.prefix_append finalExtendedRows13 finalBand14Rows
private theorem prefixStep27 : finalExtendedRows14 <+: finalExtendedRows15 :=
  List.prefix_append finalExtendedRows14 finalBand15Rows
private theorem prefixStep28 : finalExtendedRows15 <+: finalExtendedRows16 :=
  List.prefix_append finalExtendedRows15 finalBand16Rows
private theorem prefixStep29 : finalExtendedRows16 <+: finalExtendedRows17 :=
  List.prefix_append finalExtendedRows16 finalBand17Rows
private theorem prefixStep30 : finalExtendedRows17 <+: finalExtendedRows18 :=
  List.prefix_append finalExtendedRows17 finalBand18Rows
private theorem prefixStep31 : finalExtendedRows18 <+: finalExtendedRows19 :=
  List.prefix_append finalExtendedRows18 finalBand19Rows
private theorem prefixStep32 : finalExtendedRows19 <+: finalExtendedRows20 :=
  List.prefix_append finalExtendedRows19 finalBand20Rows
private theorem prefixStep33 : finalExtendedRows20 <+: finalExtendedRows21 :=
  List.prefix_append finalExtendedRows20 finalBand21Rows
private theorem prefixStep34 : finalExtendedRows21 <+: finalExtendedRows22 :=
  List.prefix_append finalExtendedRows21 finalBand22Rows
private theorem prefixStep35 : finalExtendedRows22 <+: finalExtendedRows23 :=
  List.prefix_append finalExtendedRows22 finalBand23Rows
private theorem prefixStep36 : finalExtendedRows23 <+: finalExtendedRows24 :=
  List.prefix_append finalExtendedRows23 finalBand24Rows
private theorem prefixStep37 : finalExtendedRows24 <+: finalExtendedRows25 :=
  List.prefix_append finalExtendedRows24 finalBand25Rows
private theorem prefixStep38 : finalExtendedRows25 <+: finalExtendedRows26 :=
  List.prefix_append finalExtendedRows25 finalBand26Rows
private theorem prefixStep39 : finalExtendedRows26 <+: finalExtendedRows27 :=
  List.prefix_append finalExtendedRows26 finalBand27Rows
private theorem prefixStep40 : finalExtendedRows27 <+: finalExtendedRows28 :=
  List.prefix_append finalExtendedRows27 finalBand28Rows
private theorem prefixStep41 : finalExtendedRows28 <+: finalExtendedRows29 :=
  List.prefix_append finalExtendedRows28 finalBand29Rows
private theorem prefixStep42 : finalExtendedRows29 <+: finalExtendedRows30 :=
  List.prefix_append finalExtendedRows29 finalBand30Rows
private theorem prefixStep43 : finalExtendedRows30 <+: finalExtendedRows31 :=
  List.prefix_append finalExtendedRows30 finalBand31Rows

theorem stage21Routes68_prefix : wideExtendedRows19 <+: stageRows20.entries :=
  (((((((((((((((((((((((((((((((((((((((((((prefixStep00).trans prefixStep01).trans prefixStep02).trans prefixStep03).trans prefixStep04).trans prefixStep05).trans prefixStep06).trans prefixStep07).trans prefixStep08).trans prefixStep09).trans prefixStep10).trans prefixStep11).trans prefixStep12).trans prefixStep13).trans prefixStep14).trans prefixStep15).trans prefixStep16).trans prefixStep17).trans prefixStep18).trans prefixStep19).trans prefixStep20).trans prefixStep21).trans prefixStep22).trans prefixStep23).trans prefixStep24).trans prefixStep25).trans prefixStep26).trans prefixStep27).trans prefixStep28).trans prefixStep29).trans prefixStep30).trans prefixStep31).trans prefixStep32).trans prefixStep33).trans prefixStep34).trans prefixStep35).trans prefixStep36).trans prefixStep37).trans prefixStep38).trans prefixStep39).trans prefixStep40).trans prefixStep41).trans prefixStep42).trans prefixStep43

theorem stage21Routes68_from_snapshot (corner : Bool) :
    (stageRows20.entries.take wideExtendedRows19.length).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 20)) =
    stage21Routes68.flatMap RoutedDepositPacket.source := by
  obtain ⟨rest, same⟩ := stage21Routes68_prefix
  rw [← same, List.take_append_of_le_length (Nat.le_refl _), List.take_length, stage21CellAgreement]
  exact stage21Routes68_local

#print axioms stage21Routes68_from_snapshot

end MO463658.FrontierCounter.Twenty
