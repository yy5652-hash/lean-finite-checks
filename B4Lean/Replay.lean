import B4Lean.Checker
namespace B4

/-- Untrusted preorder annotations. A hole explicitly removes its box from the claim. -/
inductive PlanTree where
  | hole
  | cell (code : ℕ)
  | branch (left right : PlanTree)
  deriving Inhabited

private def nibble (v : UInt8) : Option Nat :=
  let n := v.toNat
  if 48 ≤ n && n < 58 then some (n-48) else if 97 ≤ n && n < 103 then some (n-87) else none

private def readCode (a : ByteArray) (i : ℕ) : Option ℕ := do
  if i+4 > a.size then none else
    let v ← nibble a[i]!
    let w ← nibble a[i+1]!
    let x ← nibble a[i+2]!
    let y ← nibble a[i+3]!
    return ((v*16+w)*16+x)*16+y

private def parseAt (a : ByteArray) (i : ℕ) : ℕ → Option (PlanTree × ℕ)
  | 0 => none
  | fuel+1 => do
    let code ← readCode a i
    match code with
    | 0 =>
      let (left,j) ← parseAt a (i+4) fuel
      let (right,k) ← parseAt a j fuel
      return (.branch left right,k)
    | 2 => return (.hole,i+4)
    | c => return (.cell c,i+4)

def decode (s : String) : Option PlanTree := do
  let a := s.toUTF8
  let (tree,i) ← parseAt a 0 80
  if i = a.size then return tree else none

def splitBox (b : Box) := halves (splitAxis b) b

def leafCheck (b : Box) (code : ℕ) : Bool :=
  if code = 1 then (close b [] 0).ok else
  match choices[(code-3)%256]? with
  | none => false
  | some c =>
    let mode := (code-3)/256
    (close b [c] (if mode=0 then autoBins b else mode-1)).ok

theorem leafCheck_sound {b : Box} {code : ℕ} (h : leafCheck b code = true) : Excluded b := by
  unfold leafCheck at h
  split at h
  · exact (close b [] 0).proof h
  · split at h
    · contradiction
    · exact (close b _ _).proof h

def replay (b : Box) : PlanTree → Bool
  | .hole => true
  | .cell code => leafCheck b code
  | .branch l r => replay (splitBox b).1 l && replay (splitBox b).2 r

/-- Union of the closed boxes explicitly tagged with a multiplier or an emptiness test. -/
def CheckedRegion (o : Outer) (b : Box) : PlanTree → Prop
  | .hole => False
  | .cell _ => b.Mem o
  | .branch l r => CheckedRegion o (splitBox b).1 l ∨ CheckedRegion o (splitBox b).2 r

theorem replay_sound {b : Box} {tree : PlanTree} (h : replay b tree = true)
    {o : Outer} (ho : CheckedRegion o b tree) {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) :
    ¬ScalarSystem7 t o := by
  induction tree generalizing b with
  | hole => exact ho.elim
  | cell c => exact leafCheck_sound h o ho t ht he
  | branch l r il ir =>
    obtain ⟨hl,hr⟩ := Bool.and_eq_true_iff.mp h
    exact ho.elim (il hl) (ir hr)

def isFull : PlanTree → Bool
  | .hole => false
  | .cell _ => true
  | .branch a b => isFull a && isFull b

theorem full_region {tree : PlanTree} (h : isFull tree = true) {o : Outer} {b : Box}
    (hm : b.Mem o) : CheckedRegion o b tree := by
  induction tree generalizing b with
  | hole => contradiction
  | cell => exact hm
  | branch l r il ir =>
    obtain ⟨hl,hr⟩ := Bool.and_eq_true_iff.mp h
    exact (halves_cover (splitAxis b) hm).imp (il hl) (ir hr)

/-- Decode exactly one complete tree, then replay its marked leaves. -/
def checkText (b : Box) (text : String) := (decode text).any (replay b)
def textRegion (o : Outer) (b : Box) (text : String) : Prop :=
  ∃ tree, decode text = some tree ∧ CheckedRegion o b tree

theorem checkText_sound {b : Box} {s : String} (ok : checkText b s = true) {o : Outer}
    (hm : textRegion o b s) {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o := by
  obtain ⟨tree,h,hr⟩ := hm
  exact replay_sound (by simpa [checkText,h] using ok) hr ht he

def tileBox (tile : ℕ) := Id.run do
  let mut b := rootBox
  for bit in [2,1,0] do
    let halves := splitBox b
    b := if tile.testBit bit then halves.2 else halves.1
  return b

end B4
