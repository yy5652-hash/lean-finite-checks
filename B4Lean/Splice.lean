import B4Lean.SlabTools

namespace B4

/-- Join two explicitly named child boxes after checking that they are the
two halves of the parent. -/
theorem join_excluded_of_split (b l r : Box) (cut : splitBox b = (l, r))
    (left : Excluded l) (right : Excluded r) : Excluded b := by
  apply join_excluded b
  · rw [cut]
    exact left
  · rw [cut]
    exact right

end B4
