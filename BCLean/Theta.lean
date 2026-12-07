import BCLean.Small
import BCLean.RealBounds

namespace BC

def ThetaInt (n p : ℕ) := p ≤ n ∧ (n-p)^100 < n^99
def ThetaWindow (n p : ℕ) := p ≤ n ∧ (n:ℝ) - (n:ℝ)^(99/100:ℝ) < p

/-- The exact integer test of B3, Appendix A, with natural subtraction guarded by p ≤ n. -/
theorem theta_iff {n p : ℕ} (h : p ≤ n) :
    (n-p)^100 < n^99 ↔ (n:ℝ) - (n:ℝ)^(99/100:ℝ) < p := by
  have he : ((n:ℝ)^(99/100:ℝ))^100 = (n:ℝ)^99 := by
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  have hp : (0:ℝ) ≤ ↑n - ↑p := by exact sub_nonneg.mpr (by exact_mod_cast h)
  calc
    (n-p)^100 < n^99 ↔ ((n:ℝ)-(p:ℝ))^100 < (n:ℝ)^99 := by
      rw [← Nat.cast_sub h]; exact_mod_cast Iff.rfl
    _ ↔ (n:ℝ)-(p:ℝ) < (n:ℝ)^(99/100:ℝ) := by
      rw [← he]; exact pow_lt_pow_iff_left₀ hp (by positivity) (by decide)
    _ ↔ _ := by constructor <;> intro hh <;> linarith

def thetaBlock (l u p : ℕ) : Bool :=
  decide (p ≤ l) && (List.range (u-l)).all (fun i => decide ((l+i-p)^100 < (l+i)^99))

theorem thetaBlock_sound {l u p n : ℕ} (h : thetaBlock l u p) (hl : l ≤ n) (hu : n < u) :
    ThetaInt n p := by
  simp only [thetaBlock, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range] at h
  have hh := h.2 (n-l) (by omega)
  rw [Nat.add_sub_of_le hl] at hh
  exact ⟨by omega,by simpa using hh⟩

end BC
