#!/usr/bin/env bash
# Prerequisite: the pinned Mathlib oleans are already installed.
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_NUM_THREADS=1
runner=(env LEAN_NUM_THREADS=1)
if diagnostic=$(nice -n 15 true 2>&1) && [[ -z "$diagnostic" ]]; then
  runner=(nice -n 15 env LEAN_NUM_THREADS=1)
fi
build() { "${runner[@]}" lake build "BCLean.$1"; }
chain() {
  local family=$1 source_file module
  for source_file in BCLean/"$family"/S[0-9]*.lean; do
    module=${source_file%.lean}
    module=${module#BCLean/}
    build "${module//\//.}"
  done
  build "$family.All"
}
build BLS
build Chain
chain B1
build Small
build B1.SmallData
build B1Finite
build RealBounds
build Theta
build B3.SmallData
build B3Finite
build Log
chain B2Ratio
chain B2Log
build B2Ratio.SmallData
build B2Log.SmallData
build B2Finite
build Distinct
build B3Distinct.SmallData
build Analytic
build Exceptions
build Conventions
"${runner[@]}" lake build
"${runner[@]}" lake env lean Axioms.lean > axioms.log 2>&1
