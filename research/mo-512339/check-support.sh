#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")/../../.oma/formal-conjectures"
lake env lean -j1 -M6000 ../../research/mo-512339/DegreeOne.lean
lake env lean -j1 -M6000 ../../research/mo-512339/DegreeTwo.lean
lake env lean -j1 -M6000 ../../research/mo-512339/PrimeCyclic.lean
lake env lean -j1 -M6000 ../../research/mo-512339/TensorObstruction.lean
