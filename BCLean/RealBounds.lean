module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Data.Nat.Log

@[expose] public section
namespace BC

theorem exp_bounds :
    Real.exp 780 < (2:ℝ)^1130 ∧ Real.exp 491 < (2:ℝ)^709 ∧
    Real.exp 457 < (2:ℝ)^660 ∧ Real.exp 455 < (2:ℝ)^657 := by
  have aux (l k : ℕ) (h : (l:ℝ) < k*0.6931471803) : Real.exp l < (2:ℝ)^k := by
    apply (Real.lt_log_iff_exp_lt (by positivity)).mp
    rw [Real.log_pow]
    exact h.trans_le (mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le (by positivity))
  exact ⟨aux 780 1130 (by norm_num), aux 491 709 (by norm_num),
    aux 457 660 (by norm_num), aux 455 657 (by norm_num)⟩

theorem tail_log {l k n : ℕ} (h : Real.exp l < (2:ℝ)^k) (hn : 2^k ≤ n) :
    (l:ℝ) ≤ Real.log n := by
  have hc : (2:ℝ)^k ≤ n := by exact_mod_cast hn
  exact (Real.le_log_iff_exp_le (by linarith [Real.exp_pos (l:ℝ)])).mpr (h.le.trans hc)

end BC
