import BCLean.Distinct

namespace BC

theorem chenPrime_iff (p : ℕ) : ChenPrime p ↔ Good .plus false p := by
  simp [ChenPrime, Good, Shift.other]

theorem rough_iff (p q : ℕ) : p < q^10 ↔ (p:ℝ)^(1/10:ℝ) < q := by
  have he : ((p:ℝ)^(1/10:ℝ))^10 = p := by
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  calc
    p < q^10 ↔ (p:ℝ) < (q:ℝ)^10 := by exact_mod_cast Iff.rfl
    _ ↔ _ := by
      simpa only [he] using (pow_lt_pow_iff_left₀ (Real.rpow_nonneg (Nat.cast_nonneg p) (1/10:ℝ))
        (Nat.cast_nonneg q) (by decide : (10:ℕ) ≠ 0))

theorem ratio_iff {d : ℕ} (hd : 0 < d) (n p : ℕ) :
    Ratio d n p ↔ n < p ∧ (p:ℝ) ≤ ((d:ℝ)+1)*n/d := by
  have hd' : (0:ℝ) < d := by exact_mod_cast hd
  rw [Ratio, le_div_iff₀ hd', Nat.mul_comm d p]
  exact_mod_cast Iff.rfl

theorem two_distinct_exception {p : ℕ} (hp : p.Prime) (hu : p ≤ 2) :
    ¬ DistinctP2 (p+2) := by
  have he := hp.two_le
  have : p = 2 := by omega
  subst p
  rintro (h | ⟨q,r,hq,hr,hne,hm⟩)
  · exact (by decide : ¬ Nat.Prime 4) h
  · have hq2 := hq.two_le
    have hr2 := hr.two_le
    have hqr := Nat.mul_le_mul_left q hr2
    have hrq := Nat.mul_le_mul_right r hq2
    omega

end BC
