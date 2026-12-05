module
public import FrontierNineteenInputDataLLRLLLL
public import FrontierNineteenPartLLRLLLL
public import FrontierNineteenInputDataLLRLLLR
public import FrontierNineteenPartLLRLLLR
public import FrontierNineteenInputDataLLRLLRL
public import FrontierNineteenPartLLRLLRL
public import FrontierNineteenInputDataLLRLLRR
public import FrontierNineteenPartLLRLLRR
public import FrontierNineteenInputDataLLRLRLL
public import FrontierNineteenPartLLRLRLL
public import FrontierNineteenInputDataLLRLRLR
public import FrontierNineteenPartLLRLRLR
public import FrontierNineteenInputDataLLRLRRL
public import FrontierNineteenPartLLRLRRL
public import FrontierNineteenInputDataLLRLRRR
public import FrontierNineteenPartLLRLRRR
public import FrontierNineteenInputDataLLRRLLL
public import FrontierNineteenPartLLRRLLL
public import FrontierNineteenInputDataLLRRLLR
public import FrontierNineteenPartLLRRLLR
public import FrontierNineteenInputDataLLRRLRL
public import FrontierNineteenPartLLRRLRL
public import FrontierNineteenInputDataLLRRLRR
public import FrontierNineteenPartLLRRLRR
public import FrontierNineteenInputDataLLRRRLL
public import FrontierNineteenPartLLRRRLL
public import FrontierNineteenInputDataLLRRRLR
public import FrontierNineteenPartLLRRRLR
public import FrontierNineteenInputDataLLRRRRL
public import FrontierNineteenPartLLRRRRL
public import FrontierNineteenInputDataLLRRRRR
public import FrontierNineteenPartLLRRRRR

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 18000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter
open MO463658.FrontierCounterGeometry (certificateRectangle)

public theorem verified_sources_LLR :
    ((((InputData.targetLLRLLLL_inputs ++ InputData.targetLLRLLLR_inputs) ++ (InputData.targetLLRLLRL_inputs ++ InputData.targetLLRLLRR_inputs)) ++ ((InputData.targetLLRLRLL_inputs ++ InputData.targetLLRLRLR_inputs) ++ (InputData.targetLLRLRRL_inputs ++ InputData.targetLLRLRRR_inputs))) ++ (((InputData.targetLLRRLLL_inputs ++ InputData.targetLLRRLLR_inputs) ++ (InputData.targetLLRRLRL_inputs ++ InputData.targetLLRRLRR_inputs)) ++ ((InputData.targetLLRRRLL_inputs ++ InputData.targetLLRRRLR_inputs) ++ (InputData.targetLLRRRRL_inputs ++ InputData.targetLLRRRRR_inputs)))).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle false) 18)) =
      (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLRLLLL targetLLRLLLR) (DepositBatches.combine targetLLRLLRL targetLLRLLRR)) (DepositBatches.combine (DepositBatches.combine targetLLRLRLL targetLLRLRLR) (DepositBatches.combine targetLLRLRRL targetLLRLRRR))) (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLRRLLL targetLLRRLLR) (DepositBatches.combine targetLLRRLRL targetLLRRLRR)) (DepositBatches.combine (DepositBatches.combine targetLLRRRLL targetLLRRRLR) (DepositBatches.combine targetLLRRRRL targetLLRRRRR)))).deposits :=
  (DepositBatches.source_of_children (DepositBatches.source_of_children (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLRLLLL_source targetLLRLLLR_source) (DepositBatches.source_of_children targetLLRLLRL_source targetLLRLLRR_source)) (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLRLRLL_source targetLLRLRLR_source) (DepositBatches.source_of_children targetLLRLRRL_source targetLLRLRRR_source))) (DepositBatches.source_of_children (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLRRLLL_source targetLLRRLLR_source) (DepositBatches.source_of_children targetLLRRLRL_source targetLLRRLRR_source)) (DepositBatches.source_of_children (DepositBatches.source_of_children targetLLRRRLL_source targetLLRRRLR_source) (DepositBatches.source_of_children targetLLRRRRL_source targetLLRRRRR_source))))

#print axioms verified_sources_LLR

end MO463658.FrontierCounter.Nineteen
