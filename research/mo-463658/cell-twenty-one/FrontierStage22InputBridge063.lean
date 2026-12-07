import FrontierStage21VerifiedThrough063
import FrontierStage22Band000
import FrontierStage22Band001
import FrontierStage22Band002
import FrontierStage22Band003
import FrontierStage22Band004
import FrontierStage22Band005
import FrontierStage22Band006
import FrontierStage22Band007
import FrontierStage22Band008
import FrontierStage22Band009
import FrontierStage22Band010
import FrontierStage22Band011
import FrontierStage22Band012
import FrontierStage22Band013
import FrontierStage22Band014
import FrontierStage22Band015
import FrontierStage22Band016
import FrontierStage22Band017
import FrontierStage22Band018
import FrontierStage22Band019
import FrontierStage22Band020
import FrontierStage22Band021
import FrontierStage22Band022
import FrontierStage22Band023
import FrontierStage22Band024
import FrontierStage22Band025
import FrontierStage22Band026
import FrontierStage22Band027
import FrontierStage22Band028
import FrontierStage22Band029
import FrontierStage22Band030
import FrontierStage22Band031
import FrontierStage22Band032
import FrontierStage22Band033
import FrontierStage22Band034
import FrontierStage22Band035
import FrontierStage22Band036
import FrontierStage22Band037
import FrontierStage22Band038
import FrontierStage22Band039
import FrontierStage22Band040
import FrontierStage22Band041
import FrontierStage22Band042
import FrontierStage22Band043
import FrontierStage22Band044
import FrontierStage22Band045
import FrontierStage22Band046
import FrontierStage22Band047
import FrontierStage22Band048
import FrontierStage22Band049
import FrontierStage22Band050
import FrontierStage22Band051
import FrontierStage22Band052
import FrontierStage22Band053
import FrontierStage22Band054
import FrontierStage22Band055
import FrontierStage22Band056
import FrontierStage22Band057
import FrontierStage22Band058
import FrontierStage22Band059
import FrontierStage22Band060
import FrontierStage22Band061
import FrontierStage22Band062
import FrontierStage22Band063

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 16000000

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage22DepositsThrough063 : List Deposit :=
  [stage22BandDeposits000, stage22BandDeposits001, stage22BandDeposits002, stage22BandDeposits003, stage22BandDeposits004, stage22BandDeposits005, stage22BandDeposits006, stage22BandDeposits007, stage22BandDeposits008, stage22BandDeposits009, stage22BandDeposits010, stage22BandDeposits011, stage22BandDeposits012, stage22BandDeposits013, stage22BandDeposits014, stage22BandDeposits015, stage22BandDeposits016, stage22BandDeposits017, stage22BandDeposits018, stage22BandDeposits019, stage22BandDeposits020, stage22BandDeposits021, stage22BandDeposits022, stage22BandDeposits023, stage22BandDeposits024, stage22BandDeposits025, stage22BandDeposits026, stage22BandDeposits027, stage22BandDeposits028, stage22BandDeposits029, stage22BandDeposits030, stage22BandDeposits031, stage22BandDeposits032, stage22BandDeposits033, stage22BandDeposits034, stage22BandDeposits035, stage22BandDeposits036, stage22BandDeposits037, stage22BandDeposits038, stage22BandDeposits039, stage22BandDeposits040, stage22BandDeposits041, stage22BandDeposits042, stage22BandDeposits043, stage22BandDeposits044, stage22BandDeposits045, stage22BandDeposits046, stage22BandDeposits047, stage22BandDeposits048, stage22BandDeposits049, stage22BandDeposits050, stage22BandDeposits051, stage22BandDeposits052, stage22BandDeposits053, stage22BandDeposits054, stage22BandDeposits055, stage22BandDeposits056, stage22BandDeposits057, stage22BandDeposits058, stage22BandDeposits059, stage22BandDeposits060, stage22BandDeposits061, stage22BandDeposits062, stage22BandDeposits063].flatten

theorem stage22DepositsThrough063_correct (corner : Bool) :
    stage21VerifiedThrough063.rows.flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 21)) =
    stage22DepositsThrough063 := by
  rw [stage22CellAgreement]
  change ([] ++ Stage21Output.rows000 ++ Stage21Output.rows001 ++ Stage21Output.rows002 ++ Stage21Output.rows003 ++ Stage21Output.rows004 ++ Stage21Output.rows005 ++ Stage21Output.rows006 ++ Stage21Output.rows007 ++ Stage21Output.rows008 ++ Stage21Output.rows009 ++ Stage21Output.rows010 ++ Stage21Output.rows011 ++ Stage21Output.rows012 ++ Stage21Output.rows013 ++ Stage21Output.rows014 ++ Stage21Output.rows015 ++ Stage21Output.rows016 ++ Stage21Output.rows017 ++ Stage21Output.rows018 ++ Stage21Output.rows019 ++ Stage21Output.rows020 ++ Stage21Output.rows021 ++ Stage21Output.rows022 ++ Stage21Output.rows023 ++ Stage21Output.rows024 ++ Stage21Output.rows025 ++ Stage21Output.rows026 ++ Stage21Output.rows027 ++ Stage21Output.rows028 ++ Stage21Output.rows029 ++ Stage21Output.rows030 ++ Stage21Output.rows031 ++ Stage21Output.rows032 ++ Stage21Output.rows033 ++ Stage21Output.rows034 ++ Stage21Output.rows035 ++ Stage21Output.rows036 ++ Stage21Output.rows037 ++ Stage21Output.rows038 ++ Stage21Output.rows039 ++ Stage21Output.rows040 ++ Stage21Output.rows041 ++ Stage21Output.rows042 ++ Stage21Output.rows043 ++ Stage21Output.rows044 ++ Stage21Output.rows045 ++ Stage21Output.rows046 ++ Stage21Output.rows047 ++ Stage21Output.rows048 ++ Stage21Output.rows049 ++ Stage21Output.rows050 ++ Stage21Output.rows051 ++ Stage21Output.rows052 ++ Stage21Output.rows053 ++ Stage21Output.rows054 ++ Stage21Output.rows055 ++ Stage21Output.rows056 ++ Stage21Output.rows057 ++ Stage21Output.rows058 ++ Stage21Output.rows059 ++ Stage21Output.rows060 ++ Stage21Output.rows061 ++ Stage21Output.rows062 ++ Stage21Output.rows063).flatMap (predecessorDeposits 13 stage22Cell) = _
  simp only [List.nil_append, List.flatMap_append, stage22Band000, stage22Band001, stage22Band002, stage22Band003, stage22Band004, stage22Band005, stage22Band006, stage22Band007, stage22Band008, stage22Band009, stage22Band010, stage22Band011, stage22Band012, stage22Band013, stage22Band014, stage22Band015, stage22Band016, stage22Band017, stage22Band018, stage22Band019, stage22Band020, stage22Band021, stage22Band022, stage22Band023, stage22Band024, stage22Band025, stage22Band026, stage22Band027, stage22Band028, stage22Band029, stage22Band030, stage22Band031, stage22Band032, stage22Band033, stage22Band034, stage22Band035, stage22Band036, stage22Band037, stage22Band038, stage22Band039, stage22Band040, stage22Band041, stage22Band042, stage22Band043, stage22Band044, stage22Band045, stage22Band046, stage22Band047, stage22Band048, stage22Band049, stage22Band050, stage22Band051, stage22Band052, stage22Band053, stage22Band054, stage22Band055, stage22Band056, stage22Band057, stage22Band058, stage22Band059, stage22Band060, stage22Band061, stage22Band062, stage22Band063,
    stage22DepositsThrough063, List.flatten_cons, List.flatten_nil, List.append_nil,
    List.append_assoc]

theorem stage22InputBridge063 (corner : Bool) :
    (∀ key, key < 52776560361504 →
      (key ∈ Stage21Table ↔ key ∈ stage21VerifiedThrough063.rows.map Prod.fst)) ∧
    ((stage21VerifiedThrough063.rows).map (fun row => (row.1, bucketAt Stage21Table row.1)) =
      stage21VerifiedThrough063.rows) ∧
    (stage21VerifiedThrough063.rows.flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 21)) =
        stage22DepositsThrough063) :=
  ⟨stage21VerifiedThrough063.support.2, stage21VerifiedThrough063.values, stage22DepositsThrough063_correct corner⟩

#print axioms stage22DepositsThrough063_correct
#print axioms stage22InputBridge063

end MO463658.FrontierCounter.Twenty
