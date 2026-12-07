import B5Lean.Search

namespace B5

/-- The abstract arithmetic obstruction: two singleton orbits and four orbits of length five. -/
theorem orbit_arithmetic22 (a b u v w z : ℤ)
    (ha : |a| ≤ 2) (hb : |b| ≤ 2) (hu : |u| ≤ 2) (hv : |v| ≤ 2)
    (hw : |w| ≤ 2) (hz : |z| ≤ 2)
    (he : a^2 + b^2 + 5*(u^2+v^2+w^2+z^2) = 81)
    (hs : |a+b+5*(u+v+w+z)| = 9) : False := by
  have small {x : ℤ} (h : |x| ≤ 2) : x^2 ≤ 4 := by
    obtain ⟨_, _⟩ := abs_le.mp h
    interval_cases x <;> decide
  have singles : a^2+b^2 = 1 ∧ (a+b = 1 ∨ a+b = -1) := by
    obtain ⟨_, _⟩ := abs_le.mp ha
    obtain ⟨_, _⟩ := abs_le.mp hb
    interval_cases a <;> interval_cases b <;> norm_num at he ⊢ <;> omega
  have mod4 {x : ℤ} (h : x^2 = 4) : x % 4 = 2 := by
    have h' : x = 2 ∨ x = -2 := by
      apply eq_or_eq_neg_of_sq_eq_sq x 2
      norm_num [h]
    omega
  have four : u^2 = 4 ∧ v^2 = 4 ∧ w^2 = 4 ∧ z^2 = 4 := by
    have := small hu
    have := small hv
    have := small hw
    have := small hz
    omega
  obtain ⟨h₁, h₂, h₃, h₄⟩ := four
  have := mod4 h₁
  have := mod4 h₂
  have := mod4 h₃
  have := mod4 h₄
  rw [abs_eq (by decide : (0:ℤ) ≤ 9)] at hs
  omega

open Search in
theorem no_X22_energy (A : Coeff 22) (hb : Bounded 2 A) (hf : Fixed 3 A)
    (he : energy A = 81) (ha : |aug A| = 9) : False := by
  let os : List (Orbit 22) := [(0,1),(11,1),(1,5),(2,5),(4,5),(7,5)]
  have hc : covered 3 os := by decide +kernel
  rw [energy, total hc hf (·^2)] at he
  change |∑ g, id (A g)| = 9 at ha
  rw [total hc hf id] at ha
  simp [moment, os] at he ha
  apply orbit_arithmetic22 _ _ _ _ _ _ (hb 0) (hb 11) (hb 1) (hb 2) (hb 4) (hb 7)
  · linarith only [he]
  · convert ha using 2; ring

theorem no_X22 (A : Coeff 22) (hb : Bounded 2 A) (hf : Fixed 3 A)
    (hn : HasNorm A 81) (ha : |aug A| = 9) : False :=
  no_X22_energy A hb hf hn.energy_eq ha

end B5
