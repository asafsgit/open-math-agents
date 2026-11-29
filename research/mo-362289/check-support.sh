#!/usr/bin/env bash
# Compile supporting research modules in the repository's pinned Lean environment.
# This is not the official submission checker: there is no complete disproof yet.
set -euo pipefail
research_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd -- "$research_dir/../.." && pwd)
build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT
cd "$repo_root/.oma/formal-conjectures"
lake env bash -c '
  set -euo pipefail
  export LEAN_PATH="$1:${LEAN_PATH:-}"
  for module in Kernel BetaSupport IntegralAnalysis Distribution RealDensity; do
    lean -R "$2" -o "$1/$module.olean" "$2/$module.lean"
  done
' _ "$build_dir" "$research_dir"
