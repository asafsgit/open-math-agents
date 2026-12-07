import FrontierStage21VerifiedThrough135
import FrontierStage21Destination136
import FrontierStage21Destination137
import FrontierStage21Destination138
import FrontierStage21Destination139
import FrontierStage21Destination140
import FrontierStage21Destination141
import FrontierStage21Destination142
import FrontierStage21Destination143

set_option autoImplicit false
set_option maxRecDepth 90000
set_option maxHeartbeats 35000000

namespace MO463658.FrontierCounter.Twenty


def stage21Extend136 (prior : StagePrefix Stage21Table 897210113851426) :
    StagePrefix Stage21Table 897210650722338 :=
  extendStage21Band prior (by decide) Stage21Output.deposits136 Stage21Output.rows136
    stage21Destination136 Stage21Output.range136 Stage21Output.values136
    Stage21Output.support136 Stage21Output.keys136

def stage21Extend137 (prior : StagePrefix Stage21Table 897210650722338) :
    StagePrefix Stage21Table 897347552804896 :=
  extendStage21Band prior (by decide) Stage21Output.deposits137 Stage21Output.rows137
    stage21Destination137 Stage21Output.range137 Stage21Output.values137
    Stage21Output.support137 Stage21Output.keys137

def stage21Extend138 (prior : StagePrefix Stage21Table 897347552804896) :
    StagePrefix Stage21Table 897348089675808 :=
  extendStage21Band prior (by decide) Stage21Output.deposits138 Stage21Output.rows138
    stage21Destination138 Stage21Output.range138 Stage21Output.values138
    Stage21Output.support138 Stage21Output.keys138

def stage21Extend139 (prior : StagePrefix Stage21Table 897348089675808) :
    StagePrefix Stage21Table 900500058800162 :=
  extendStage21Band prior (by decide) Stage21Output.deposits139 Stage21Output.rows139
    stage21Destination139 Stage21Output.range139 Stage21Output.values139
    Stage21Output.support139 Stage21Output.keys139

def stage21Extend140 (prior : StagePrefix Stage21Table 900500058800162) :
    StagePrefix Stage21Table 900500595671074 :=
  extendStage21Band prior (by decide) Stage21Output.deposits140 Stage21Output.rows140
    stage21Destination140 Stage21Output.range140 Stage21Output.values140
    Stage21Output.support140 Stage21Output.keys140

def stage21Extend141 (prior : StagePrefix Stage21Table 900500595671074) :
    StagePrefix Stage21Table 900508648734754 :=
  extendStage21Band prior (by decide) Stage21Output.deposits141 Stage21Output.rows141
    stage21Destination141 Stage21Output.range141 Stage21Output.values141
    Stage21Output.support141 Stage21Output.keys141

def stage21Extend142 (prior : StagePrefix Stage21Table 900508648734754) :
    StagePrefix Stage21Table 900509185605666 :=
  extendStage21Band prior (by decide) Stage21Output.deposits142 Stage21Output.rows142
    stage21Destination142 Stage21Output.range142 Stage21Output.values142
    Stage21Output.support142 Stage21Output.keys142

def stage21Extend143 (prior : StagePrefix Stage21Table 900509185605666) :
    StagePrefix Stage21Table 900706217230848 :=
  extendStage21Band prior (by decide) Stage21Output.deposits143 Stage21Output.rows143
    stage21Destination143 Stage21Output.range143 Stage21Output.values143
    Stage21Output.support143 Stage21Output.keys143

def stage21VerifiedThrough143 : StagePrefix Stage21Table 900706217230848 := stage21VerifiedThrough135
  |> stage21Extend136
  |> stage21Extend137
  |> stage21Extend138
  |> stage21Extend139
  |> stage21Extend140
  |> stage21Extend141
  |> stage21Extend142
  |> stage21Extend143

#print axioms stage21VerifiedThrough143

end MO463658.FrontierCounter.Twenty
