import B4Lean.Replay

namespace B4

def fullCheck (b : Box) (s : String) :=
  (decode s).any fun tree => isFull tree && replay b tree

theorem fullCheck_sound {b : Box} {s : String} (ok : fullCheck b s = true) : Excluded b := by
  unfold fullCheck at ok
  cases h : decode s with
  | none => simp [h] at ok
  | some tree =>
    have pair : isFull tree = true ∧ replay b tree = true := by simpa [h] using ok
    exact fun _ hm _ ht he => replay_sound pair.2 (full_region pair.1 hm) ht he

theorem join_excluded (b : Box) (left : Excluded (splitBox b).1)
    (right : Excluded (splitBox b).2) : Excluded b := fun o hm => by
  rcases halves_cover (splitAxis b) hm with h|h
  · exact left o h
  · exact right o h

def slabBox (den : ℕ) : Box :=
  {rootBox with τ := ⟨(I.rat 1 den).lo,(I.rat 1 3).hi⟩}

theorem slab_mem {den : ℕ} (hd : 0 < den) {o : Outer} (dom : Domain o)
    (h : 1/(den:ℝ) ≤ o.τ) : (slabBox den).Mem o := by
  obtain ⟨hm,hp,hh,hτ⟩ := domain_mem dom
  exact ⟨hm,hp,hh,((I.rat_mem 1 (show 0 < (den:ℤ) by exact_mod_cast hd)).1).trans
    (by simpa using h),hτ.2⟩

end B4
