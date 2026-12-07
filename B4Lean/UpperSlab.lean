import B4Lean.Slab.Assembly

namespace B4

theorem upper_slab_certificate : Excluded (slabBox 5) := Slab.assembled

theorem upper_slab_excluded {o : Outer} (hτ : 1/5 ≤ o.τ) {t : ℝ}
    (ht : 0 < t) (he : t ≤ endpoint) : ¬System7 t o := by
  intro sys
  have scalar := system7_scalar sys
  obtain ⟨s,sp,rest⟩ := scalar
  exact upper_slab_certificate o (slab_mem (by decide : 0 < 5) sp.domain hτ) t ht he
    ⟨s,sp,rest⟩
end B4
