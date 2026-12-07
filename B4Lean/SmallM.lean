import B4Lean.SmallM.Assembly

namespace B4

/-- The four full tiles with m ≤ 1/2 span both signs of p and the whole τ range. -/
def smallMBox : Box := {rootBox with m := ⟨0, scale / 2⟩}

theorem small_m_certificate : Excluded smallMBox := SmallM.assembled

theorem small_m_mem {o : Outer} (dom : Domain o) (hm : o.m ≤ 1/2) : smallMBox.Mem o := by
  obtain ⟨h, hp, hh, hτ⟩ := domain_mem dom
  refine ⟨⟨h.1, ?_⟩, hp, hh, hτ⟩
  change o.m ≤ val (scale / 2)
  calc
    o.m ≤ 1/2 := hm
    _ = val (scale / 2) := by norm_num [scale, val]

end B4
