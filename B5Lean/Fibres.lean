import B5Lean.Basic

namespace B5

private theorem fibre_gap {a b : ℤ} (ha : |a| ≤ 1) (hb : |b| ≤ 1) :
    b ^ 2 ≤ (a + 4*b)^2 - (a-b)^2 := by
  rw [abs_le] at ha hb
  obtain ⟨_, _⟩ := ha
  obtain ⟨_, _⟩ := hb
  interval_cases a <;> interval_cases b <;> decide

/-- Equality of the two energies forces the four repeated entries in each fibre to vanish. -/
theorem repeated_fibres_zero (a b : Coeff 31) (ha : Bounded 1 a) (hb : Bounded 1 b)
    (h : energy (a + 4*b) = energy (a-b)) : ∀ g, b g = 0 := by
  have hg := Finset.sum_le_sum (s := Finset.univ) (fun g _ => fibre_gap (ha g) (hb g))
  simp only [Finset.sum_sub_distrib] at hg
  change (∑ g, (a g + 4*b g)^2) = ∑ g, (a g - b g)^2 at h
  rw [h, sub_self] at hg
  intro g
  have hle := Finset.single_le_sum (s := Finset.univ) (f := fun i => b i ^ 2)
    (fun i _ => sq_nonneg (b i)) (Finset.mem_univ g)
  nlinarith

theorem no_fibres31 (a b : Coeff 31) (ha : Bounded 1 a) (hb : Bounded 1 b)
    (hB : energy (a + 4*b) = 100) (hX : energy (a-b) = 100) : False := by
  have hz := repeated_fibres_zero a b ha hb (hB.trans hX.symm)
  have hle := Finset.sum_le_sum (s := Finset.univ) (f := fun g => (a g - b g)^2)
    (g := fun _ => (1 : ℤ)) (fun g _ => by
      rw [hz, sub_zero]
      have hh := abs_le.mp (ha g)
      nlinarith [sq_abs (a g), abs_nonneg (a g), ha g,
        mul_nonneg (sub_nonneg.mpr (ha g)) (show 0 ≤ 1 + |a g| by positivity)])
  change (∑ g, (a g - b g)^2) = 100 at hX
  simp [hX, ZMod.card] at hle

end B5
