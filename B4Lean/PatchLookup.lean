import B4Lean.Certificate

namespace B4

/-- Look up the geometry of one previously checked patch. -/
def patchBox? (blocks : List Block) (i j : ℕ) : Option Box := do
  let block ← blocks[i]?
  let (b, _) ← block.data[j]?
  return b

theorem patchBox_excluded (blocks : List Block) (i j : ℕ) {b : Box}
    (h : patchBox? blocks i j = some b) : Excluded b := by
  cases hb : blocks[i]? with
  | none => simp [patchBox?, hb] at h
  | some block =>
    cases hp : block.data[j]? with
    | none => simp [patchBox?, hb, hp] at h
    | some pair =>
      obtain ⟨p, c⟩ := pair
      have heq : p = b := by simpa [patchBox?, hb, hp] using h
      subst b
      exact leafCheck_sound (List.all_eq_true.mp block.verified (p, c) (List.mem_of_getElem? hp))

end B4
