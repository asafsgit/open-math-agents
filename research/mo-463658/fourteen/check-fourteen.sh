#!/usr/bin/env bash
# Rebuild the first transition of row two from the checked first-row build.
set -euo pipefail
: "${LEAN_PATH:?Provide the compiled thirteen-cell checkpoint and dependencies in LEAN_PATH}"
source_dir=$(cd -- "$(dirname -- "$0")/.." && pwd)
work=${1:?Provide an output directory for the generated Lean modules}
mkdir -p -- "$work/bands"
work=$(cd -- "$work" && pwd)
export LEAN_PATH="$work:$LEAN_PATH"
lean_bin=${LEAN_BIN:-lean}

"$lean_bin" --root="$source_dir" -o "$work/FrontierFourteenJoin.olean" "$source_dir/FrontierFourteenJoin.lean"
"$lean_bin" --root="$source_dir" -o "$work/BandedTallyMerge.olean" "$source_dir/BandedTallyMerge.lean"
MO_FRONTIER_OUTPUT="$work/FourteenData.txt" \
    "$lean_bin" --root="$source_dir" "$source_dir/fourteen/GenerateStagedTargetFourteen.lean"
python3 "$source_dir/fourteen/split_fourteen.py" "$work/FourteenData.txt" "$work"
for file in "$work"/FrontierFourteenPart???????.lean; do
    "$lean_bin" --root="$work" -j 1 -o "${file%.lean}.olean" "$file"
done
for pattern in '??????' '?????' '????' '???' '??'; do
    for file in "$work"/FrontierFourteenUpper$pattern.lean; do
        "$lean_bin" --root="$work" -j 1 -o "${file%.lean}.olean" "$file"
    done
done
for side in L R; do
    python3 "$source_dir/fourteen/band_root.py" "$work/FourteenData.txt" \
        "$work/FrontierFourteenUpper$side.lean" "$work/bands" 512 "$side"
done
python3 "$source_dir/fourteen/band_root.py" "$work/FourteenData.txt" \
    "$work/FrontierFourteenRoot.lean" "$work/bands" 512
for file in "$work"/bands/FrontierFourteenBand*.lean; do
    "$lean_bin" --root="$work/bands" -j 1 -o "$work/$(basename "$file" .lean).olean" "$file"
done
for side in L R; do
    "$lean_bin" --root="$work/bands" -j 1 -o "$work/FrontierFourteenUpper$side.olean" \
        "$work/bands/FrontierFourteenUpper$side.lean"
done
"$lean_bin" --root="$source_dir" "$source_dir/fourteen/FrontierFourteenDeposits.lean"
"$lean_bin" --root="$work/bands" -j 1 -o "$work/FrontierFourteenRoot.olean" \
    "$work/bands/FrontierFourteenRoot.lean"
