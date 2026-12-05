module
public import FrontierNineteenInputDataLLLLLLL
public import FrontierNineteenPartLLLLLLL
public import FrontierNineteenInputDataLLLLLLR
public import FrontierNineteenPartLLLLLLR
public import FrontierNineteenInputDataLLLLLRL
public import FrontierNineteenPartLLLLLRL
public import FrontierNineteenInputDataLLLLLRR
public import FrontierNineteenPartLLLLLRR
public import FrontierNineteenInputDataLLLLRLL
public import FrontierNineteenPartLLLLRLL
public import FrontierNineteenInputDataLLLLRLR
public import FrontierNineteenPartLLLLRLR
public import FrontierNineteenInputDataLLLLRRL
public import FrontierNineteenPartLLLLRRL
public import FrontierNineteenInputDataLLLLRRR
public import FrontierNineteenPartLLLLRRR
public import FrontierNineteenInputDataLLLRLLL
public import FrontierNineteenPartLLLRLLL
public import FrontierNineteenInputDataLLLRLLR
public import FrontierNineteenPartLLLRLLR
public import FrontierNineteenInputDataLLLRLRL
public import FrontierNineteenPartLLLRLRL
public import FrontierNineteenInputDataLLLRLRR
public import FrontierNineteenPartLLLRLRR
public import FrontierNineteenInputDataLLLRRLL
public import FrontierNineteenPartLLLRRLL
public import FrontierNineteenInputDataLLLRRLR
public import FrontierNineteenPartLLLRRLR
public import FrontierNineteenInputDataLLLRRRL
public import FrontierNineteenPartLLLRRRL
public import FrontierNineteenInputDataLLLRRRR
public import FrontierNineteenPartLLLRRRR

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 18000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter
open MO463658.FrontierCounterGeometry (certificateRectangle)

public theorem verified_sources_LLL :
    ((((InputData.targetLLLLLLL_inputs ++ InputData.targetLLLLLLR_inputs) ++ (InputData.targetLLLLLRL_inputs ++ InputData.targetLLLLLRR_inputs)) ++ ((InputData.targetLLLLRLL_inputs ++ InputData.targetLLLLRLR_inputs) ++ (InputData.targetLLLLRRL_inputs ++ InputData.targetLLLLRRR_inputs))) ++ (((InputData.targetLLLRLLL_inputs ++ InputData.targetLLLRLLR_inputs) ++ (InputData.targetLLLRLRL_inputs ++ InputData.targetLLLRLRR_inputs)) ++ ((InputData.targetLLLRRLL_inputs ++ InputData.targetLLLRRLR_inputs) ++ (InputData.targetLLLRRRL_inputs ++ InputData.targetLLLRRRR_inputs)))).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle false) 18)) =
      (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLLLLLL targetLLLLLLR) (DepositBatches.combine targetLLLLLRL targetLLLLLRR)) (DepositBatches.combine (DepositBatches.combine targetLLLLRLL targetLLLLRLR) (DepositBatches.combine targetLLLLRRL targetLLLLRRR))) (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLLRLLL targetLLLRLLR) (DepositBatches.combine targetLLLRLRL targetLLLRLRR)) (DepositBatches.combine (DepositBatches.combine targetLLLRRLL targetLLLRRLR) (DepositBatches.combine targetLLLRRRL targetLLLRRRR)))).deposits :=
  (DepositBatches.source_of_children (DepositBatches.source_of_children (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLLLLLL_source targetLLLLLLR_source) (DepositBatches.source_of_children targetLLLLLRL_source targetLLLLLRR_source)) (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLLLRLL_source targetLLLLRLR_source) (DepositBatches.source_of_children targetLLLLRRL_source targetLLLLRRR_source))) (DepositBatches.source_of_children (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLLRLLL_source targetLLLRLLR_source) (DepositBatches.source_of_children targetLLLRLRL_source targetLLLRLRR_source)) (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLLRRLL_source targetLLLRRLR_source) (DepositBatches.source_of_children targetLLLRRRL_source targetLLLRRRR_source))))

#print axioms verified_sources_LLL

end MO463658.FrontierCounter.Nineteen
