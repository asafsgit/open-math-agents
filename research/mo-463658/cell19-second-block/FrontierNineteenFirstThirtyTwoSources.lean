module
public import FrontierNineteenFirstSixteenSources
public import FrontierNineteenSecondSixteenSources

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 18000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter
open MO463658.FrontierCounterGeometry (certificateRectangle)

public theorem verified_sources_LL :
    (((((InputData.targetLLLLLLL_inputs ++ InputData.targetLLLLLLR_inputs) ++ (InputData.targetLLLLLRL_inputs ++ InputData.targetLLLLLRR_inputs)) ++ ((InputData.targetLLLLRLL_inputs ++ InputData.targetLLLLRLR_inputs) ++ (InputData.targetLLLLRRL_inputs ++ InputData.targetLLLLRRR_inputs))) ++ (((InputData.targetLLLRLLL_inputs ++ InputData.targetLLLRLLR_inputs) ++ (InputData.targetLLLRLRL_inputs ++ InputData.targetLLLRLRR_inputs)) ++ ((InputData.targetLLLRRLL_inputs ++ InputData.targetLLLRRLR_inputs) ++ (InputData.targetLLLRRRL_inputs ++ InputData.targetLLLRRRR_inputs)))) ++ ((((InputData.targetLLRLLLL_inputs ++ InputData.targetLLRLLLR_inputs) ++ (InputData.targetLLRLLRL_inputs ++ InputData.targetLLRLLRR_inputs)) ++ ((InputData.targetLLRLRLL_inputs ++ InputData.targetLLRLRLR_inputs) ++ (InputData.targetLLRLRRL_inputs ++ InputData.targetLLRLRRR_inputs))) ++ (((InputData.targetLLRRLLL_inputs ++ InputData.targetLLRRLLR_inputs) ++ (InputData.targetLLRRLRL_inputs ++ InputData.targetLLRRLRR_inputs)) ++ ((InputData.targetLLRRRLL_inputs ++ InputData.targetLLRRRLR_inputs) ++ (InputData.targetLLRRRRL_inputs ++ InputData.targetLLRRRRR_inputs))))).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle false) 18)) =
      (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLLLLLL targetLLLLLLR) (DepositBatches.combine targetLLLLLRL targetLLLLLRR)) (DepositBatches.combine (DepositBatches.combine targetLLLLRLL targetLLLLRLR) (DepositBatches.combine targetLLLLRRL targetLLLLRRR))) (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLLRLLL targetLLLRLLR) (DepositBatches.combine targetLLLRLRL targetLLLRLRR)) (DepositBatches.combine (DepositBatches.combine targetLLLRRLL targetLLLRRLR) (DepositBatches.combine targetLLLRRRL targetLLLRRRR)))) (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLRLLLL targetLLRLLLR) (DepositBatches.combine targetLLRLLRL targetLLRLLRR)) (DepositBatches.combine (DepositBatches.combine targetLLRLRLL targetLLRLRLR) (DepositBatches.combine targetLLRLRRL targetLLRLRRR))) (DepositBatches.combine (DepositBatches.combine (DepositBatches.combine targetLLRRLLL targetLLRRLLR) (DepositBatches.combine targetLLRRLRL targetLLRRLRR)) (DepositBatches.combine (DepositBatches.combine targetLLRRRLL targetLLRRRLR) (DepositBatches.combine targetLLRRRRL targetLLRRRRR))))).deposits :=
  DepositBatches.source_of_children verified_sources_LLL verified_sources_LLR

#print axioms verified_sources_LL

end MO463658.FrontierCounter.Nineteen
