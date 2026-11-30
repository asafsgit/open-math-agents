#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")/../../.oma/formal-conjectures"
lake env lean ../../research/mo-512339/DegreeOne.lean
