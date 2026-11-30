#!/usr/bin/env bash
set -euo pipefail
repo_dir=$(cd "$(dirname "$0")/../.." && pwd)
cd "$repo_dir/.oma/formal-conjectures"
lake env lean "$repo_dir/research/mo-257538/GaussianCore.lean"
