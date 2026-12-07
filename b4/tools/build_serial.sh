#!/bin/sh
# Rebuild locally in dependency order on a shared machine with cached Mathlib.
set -eu
cd "$(dirname "$0")/.."
if [ -z "$(nice -n 15 true 2>&1)" ]; then
  lower_priority=true
else
  lower_priority=false
fi
build() {
  if "$lower_priority"; then
    nice -n 15 env LEAN_NUM_THREADS=1 lake build "$@"
  else
    env LEAN_NUM_THREADS=1 lake build "$@"
  fi
}
build B4Numeric
for name in Interval Bounds System Estimates Spectrum Rows Multiplier Fast Checker Replay Certificate SlabTools Direct; do
  build "B4Lean.$name"
done
for dir in Certificates Slab; do
  for file in B4Lean/"$dir"/Part*.lean; do
    name=$(basename "$file" .lean)
    build "B4Lean.$dir.$name"
  done
done
build B4Lean.Coverage
build B4Lean.PatchLookup
build B4Lean.Splice
for file in B4Lean/SmallM/Part*.lean; do
  name=$(basename "$file" .lean)
  build "B4Lean.SmallM.$name"
done
for dir in Slab SmallM; do
  for file in B4Lean/"$dir"/Join*.lean; do
    name=$(basename "$file" .lean)
    build "B4Lean.$dir.$name"
  done
  build "B4Lean.$dir.Assembly"
done
build B4Lean.UpperSlab
build B4Lean.SmallM
build B4Lean.Results
build
