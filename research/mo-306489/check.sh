#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
cd "$here/../../.oma/formal-conjectures"
lake build Mathlib.NumberTheory.NumberField.House Mathlib.NumberTheory.NumberField.Norm \
  Mathlib.RingTheory.PowerSeries.Inverse Mathlib.RingTheory.PowerSeries.WellKnown \
  Mathlib.Algebra.LinearRecurrence Mathlib.Algebra.Polynomial.Reverse Mathlib.RingTheory.PowerSeries.Trunc \
  Mathlib.Algebra.Polynomial.Taylor Mathlib.Algebra.Polynomial.PartialFractions \
  Mathlib.Algebra.Polynomial.RingDivision Mathlib.RingTheory.Polynomial.Pochhammer
lake env bash -eu -c '
  export LEAN_PATH="$1:${LEAN_PATH:-}"
  for mod in Clearing Separation LocalPole Certificate Isolation Assembly PoleBound InputSeries; do
    lean -j1 -R "$2" -o "$1/$mod.olean" "$2/$mod.lean"
  done
' _ "$temp" "$here"
