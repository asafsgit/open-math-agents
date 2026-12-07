import FrontierStage17Packet00
import FrontierStage17Packet01
import FrontierStage17Packet02
import FrontierStage17Packet03
import FrontierStage17Packet04
import FrontierStage17Packet05
import FrontierStage17Packet06
import FrontierStage17Packet07
import FrontierStage17Packet08
import FrontierStage17Packet09
import FrontierStage17Packet10
import FrontierStage17Packet11
import FrontierStage17Packet12
import FrontierStage17Packet13
import FrontierStage17Packet14
import FrontierStage17Packet15
import FrontierStage17Packet16
import FrontierStage17Packet17
import FrontierStage17Packet18
import FrontierStage17Packet19
import FrontierStage17Packet20
import FrontierStage17Packet21
import FrontierStage17Packet22
import FrontierStage17Packet23
import FrontierStage17Packet24
import FrontierStage17Packet25
import FrontierStage17Packet26
import FrontierStage17Packet27
import FrontierStage17Packet28
import FrontierStage17Packet29
import FrontierStage17Packet30
import FrontierStage17Packet31
import FrontierStage17Packet32
import FrontierStage17Packet33
import FrontierStage17Packet34
import FrontierStage17Packet35
import FrontierStage17Packet36
import FrontierStage17Packet37
import FrontierStage17Packet38
import FrontierStage17Packet39
import FrontierStage17Packet40
import FrontierStage17Packet41
import FrontierStage17Packet42
import FrontierStage17Packet43
import FrontierStage17Packet44
import FrontierStage17Packet45
import FrontierStage17Packet46
import FrontierStage17Packet47
import FrontierStage17Packet48
import FrontierStage17Packet49
set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage17LinkedPrefixPackets : List (StageDepositPacket 13 stage17Cell) :=
  [stage17Packet00, stage17Packet01, stage17Packet02, stage17Packet03, stage17Packet04, stage17Packet05, stage17Packet06, stage17Packet07, stage17Packet08, stage17Packet09, stage17Packet10, stage17Packet11, stage17Packet12, stage17Packet13, stage17Packet14, stage17Packet15, stage17Packet16, stage17Packet17, stage17Packet18, stage17Packet19, stage17Packet20, stage17Packet21, stage17Packet22, stage17Packet23, stage17Packet24, stage17Packet25, stage17Packet26, stage17Packet27, stage17Packet28, stage17Packet29, stage17Packet30, stage17Packet31, stage17Packet32, stage17Packet33, stage17Packet34, stage17Packet35, stage17Packet36, stage17Packet37, stage17Packet38, stage17Packet39, stage17Packet40, stage17Packet41, stage17Packet42, stage17Packet43, stage17Packet44, stage17Packet45, stage17Packet46, stage17Packet47, stage17Packet48, stage17Packet49]

def stage17LinkedPrefixRoutes : List (RoutedDepositPacket stage17Cuts) :=
  [stage17Routed00, stage17Routed01, stage17Routed02, stage17Routed03, stage17Routed04, stage17Routed05, stage17Routed06, stage17Routed07, stage17Routed08, stage17Routed09, stage17Routed10, stage17Routed11, stage17Routed12, stage17Routed13, stage17Routed14, stage17Routed15, stage17Routed16, stage17Routed17, stage17Routed18, stage17Routed19, stage17Routed20, stage17Routed21, stage17Routed22, stage17Routed23, stage17Routed24, stage17Routed25, stage17Routed26, stage17Routed27, stage17Routed28, stage17Routed29, stage17Routed30, stage17Routed31, stage17Routed32, stage17Routed33, stage17Routed34, stage17Routed35, stage17Routed36, stage17Routed37, stage17Routed38, stage17Routed39, stage17Routed40, stage17Routed41, stage17Routed42, stage17Routed43, stage17Routed44, stage17Routed45, stage17Routed46, stage17Routed47, stage17Routed48, stage17Routed49]

theorem stage17LinkedPrefixInputs :
    stagePacketInputs stage17LinkedPrefixPackets = stageRows16.entries.take 6400 := rfl

theorem stage17LinkedPrefixChronological (corner : Bool) :
    (stageRows16.entries.take 6400).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 16)) =
      stage17LinkedPrefixRoutes.flatMap RoutedDepositPacket.source := by
  rw [stage17CellAgreement corner, ← stage17LinkedPrefixInputs, stagePacket_compose]
  rfl

#print axioms stage17LinkedPrefixChronological
end MO463658.FrontierCounter.Twenty
