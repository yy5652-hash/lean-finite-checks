import B4Lean.Replay

/- Offline hint preparation. This file is outside the proof library. The kernel
separately checks every leaf retained by the exported certificate. Set B4_HINT_INPUT
and B4_HINT_OUTPUT to two directories for the eight tile files. B4_TAU_LO and
B4_TAU_HI are reciprocal endpoints (defaults 0 and 3, with 0 denoting zero).
B4_REPAIR_DEPTH bounds extra outer splits (default 2). B4_TILES optionally
selects a comma-separated subset of tile indices, e.g. 0,1,4,5. -/
open B4

private def hexDigit (n : Nat) := Char.ofNat (if n < 10 then 48+n else 87+n)
private def hexCode (n : Nat) : String := String.ofList
  [hexDigit (n/4096%16), hexDigit (n/256%16), hexDigit (n/16%16), hexDigit (n%16)]

private def encode : PlanTree → String
  | .hole => "0002"
  | .cell c => hexCode c
  | .branch l r => "0000" ++ encode l ++ encode r

private def findLeaf (b : Box) (idx : Nat) : Option Nat := Id.run do
  let some c := choices[idx]? | return none
  let depth := autoBins b
  for d in ([0,2,4,depth,depth+1].eraseDups) do
    if (close b [c] d).ok then return some (3+idx+256*(d+1))
  return none

private def repair (b : Box) (idx : Nat) (budget : Nat) : PlanTree := Id.run do
  if (close b [] 0).ok then return .cell 1
  if let some c := findLeaf b idx then return .cell c
  for i in [0,1,2,3,4,5,6,7] do
    if i != idx then
      if let some c := findLeaf b i then return .cell c
  match budget with
  | 0 => return .hole
  | d+1 =>
    let halves := splitBox b
    return .branch (repair halves.1 idx d) (repair halves.2 idx d)

private def certifyPlan (budget : Nat) (b : Box) : PlanTree → PlanTree
  | .hole => .hole
  | .cell code => repair b (code-3) budget
  | .branch l r => .branch (certifyPlan budget (splitBox b).1 l) (certifyPlan budget (splitBox b).2 r)

private def runner : IO Unit := do
  let some input ← IO.getEnv "B4_HINT_INPUT" | return
  let some output ← IO.getEnv "B4_HINT_OUTPUT" | throw (IO.userError "set B4_HINT_OUTPUT")
  let lower := ((← IO.getEnv "B4_TAU_LO").bind String.toNat?).getD 0
  let upper := ((← IO.getEnv "B4_TAU_HI").bind String.toNat?).getD 3
  let budget := ((← IO.getEnv "B4_REPAIR_DEPTH").bind String.toNat?).getD 2
  let interval : I := ⟨if lower=0 then 0 else (I.rat 1 lower).lo,
    if upper=0 then 0 else (I.rat 1 upper).hi⟩
  let base := {rootBox with τ := interval}
  IO.FS.createDirAll output
  let tiles ← match ← IO.getEnv "B4_TILES" with
    | none => pure (List.range 8)
    | some raw => match (raw.splitOn ",").mapM String.toNat? with
      | some ids => pure ids
      | none => throw (IO.userError "invalid B4_TILES")
  for i in tiles do
    if i ≥ 8 then throw (IO.userError "tile index out of range")
    let some raw := decode (← IO.FS.readFile s!"{input}/tile{i}.hex") | throw (IO.userError "invalid hint tree")
    let mut b := base
    for bit in [2,1,0] do
      let split := splitBox b
      b := if i.testBit bit then split.2 else split.1
    let s := encode (certifyPlan budget b raw)
    IO.FS.writeFile s!"{output}/tile{i}.hex" s
    IO.println s!"tile {i}, {s.length/4} tokens"
#eval runner
