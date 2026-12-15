#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp branch.py compare.cpp replay.py capacity.py 4.json 8.json ilpoli.json "$tmp/"
cd "$tmp"
python3 branch.py
g++ -std=c++17 -O3 compare.cpp -o compare
for group in data mixed; do
  ./compare < "$group" > "$group.out"
  echo "$group total / baseline / plus 8.json / plus both"
  tail -1 "$group.out"
  if [ "$group" = data ]; then head -n -1 data.out | cut -d"|" -f1 | sort -u | wc -l; fi
done
grep '^19 0 40 25 30 14 26 19 ' data.out
test "$(tail -1 data.out)" = "850 632 632 91"
test "$(tail -1 mixed.out)" = "31 11 11 11"
