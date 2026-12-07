import B4Lean.SlabTools

namespace B4

/-- Check a concrete multiplier directly. The range check for L and α is part
of choice construction. This form lets the kernel reduce each numeric leaf
independently before its closed-box cover proof is assembled. -/
def directRow (b : Box) (l f e : ℤ) (depth : ℕ) : Pass (Excluded b) :=
  match choice? l f e with
  | some c => close b [c] depth
  | none => Pass.no

end B4
