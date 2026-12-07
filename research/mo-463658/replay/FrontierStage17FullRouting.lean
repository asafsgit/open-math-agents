import FrontierStage17SourcePartition
import FrontierStage17RouteGroup00
import FrontierStage17RouteGroup05
import FrontierStage17RouteGroup10
import FrontierStage17RouteGroup15
import FrontierStage17RouteGroup20
import FrontierStage17RouteGroup25
import FrontierStage17RouteGroup30
import FrontierStage17RouteGroup35
import FrontierStage17RouteGroup40
import FrontierStage17RouteGroup45
import FrontierStage17RouteGroup50
import FrontierStage17RouteGroup55
import FrontierStage17RouteGroup60
import FrontierStage17RouteGroup65
import FrontierStage17RouteGroup70
import FrontierStage17RouteGroup75
import FrontierStage17RouteGroup80
import FrontierStage17RouteGroup85
import FrontierStage17RouteGroup90
import FrontierStage17RouteGroup95

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage17FullRoutes : List (RoutedDepositPacket stage17Cuts) :=
  stage17Routes00 ++ stage17Routes05 ++ stage17Routes10 ++ stage17Routes15 ++ stage17Routes20 ++ stage17Routes25 ++ stage17Routes30 ++ stage17Routes35 ++ stage17Routes40 ++ stage17Routes45 ++ stage17Routes50 ++ stage17Routes55 ++ stage17Routes60 ++ stage17Routes65 ++ stage17Routes70 ++ stage17Routes75 ++ stage17Routes80 ++ stage17Routes85 ++ stage17Routes90 ++ stage17Routes95

theorem stage17FullRoutes_source :
    snapshotDeposits 13 stage17Cell stageRows16 =
      stage17FullRoutes.flatMap RoutedDepositPacket.source := by
  change stageRows16.entries.flatMap (predecessorDeposits 13 stage17Cell) = _
  simp only [stage17FullRoutes, stage17SourceRows_eq, List.flatMap_append,
    stage17RouteSource00, stage17RouteSource05, stage17RouteSource10, stage17RouteSource15, stage17RouteSource20, stage17RouteSource25, stage17RouteSource30, stage17RouteSource35, stage17RouteSource40, stage17RouteSource45, stage17RouteSource50, stage17RouteSource55, stage17RouteSource60, stage17RouteSource65, stage17RouteSource70, stage17RouteSource75, stage17RouteSource80, stage17RouteSource85, stage17RouteSource90, stage17RouteSource95]

#print axioms stage17FullRoutes_source


end MO463658.FrontierCounter.Twenty
