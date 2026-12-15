#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp branch.py replay.py capacity.py 4.json 8.json ilpoli.json survivors.txt mixed.py mixed.cpp sixth.hpp deeper.py audit.py deep-results.txt "$tmp/"
cd "$tmp"
python3 deeper.py
g++ -O3 -std=c++17 mixed.cpp -o solver
./solver < inputs > initial
./solver 400000000 depth < depth > rerun
cmp rerun deep-results.txt
python3 audit.py
