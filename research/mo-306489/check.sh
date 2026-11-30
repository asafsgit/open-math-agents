#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd "$here/../../.oma/formal-conjectures"
lake build Mathlib.NumberTheory.NumberField.House Mathlib.NumberTheory.NumberField.Norm Mathlib.RingTheory.PowerSeries.Basic
lake env lean "$here/Clearing.lean"
lake env lean "$here/Separation.lean"
