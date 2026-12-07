import BCLean.Small
import BCLean.RealBounds

namespace BC

def LogWindow (n p : ℕ) := p ≤ n ∧ (n:ℝ) - n/Real.log n < p

/-- An upper bound for log n with the same rational and bit length as the public checker. -/
theorem log_bits {n t : ℕ} (hn : 0 < n) (ht : n ≤ t) :
    Real.log n < 6932/10000*((t.log2+1 : ℕ):ℝ) := by
  have hpow : t < 2^(t.log2+1) := by
    rw [Nat.log2_eq_log_two]
    exact Nat.lt_pow_succ_log_self (by decide) t
  have hh : (n:ℝ) < (2:ℝ)^(t.log2+1) := by exact_mod_cast ht.trans_lt hpow
  have hlog := Real.log_lt_log (by exact_mod_cast hn) hh
  rw [Real.log_pow] at hlog
  have h2 : Real.log 2 < 6932/10000 := lt_trans Real.log_two_lt_d9 (by norm_num)
  exact hlog.trans (by rw [mul_comm]; exact mul_lt_mul_of_pos_right h2 (by positivity))

private theorem log_from_gap {n p bound gap base : ℕ}
    (hn : 2 ≤ n) (hp : p ≤ n) (hb : n ≤ bound) (hg : n-p ≤ gap) (hbase : base ≤ n)
    (hc : gap*6932*(bound.log2+1) ≤ 10000*base) : LogWindow n p := by
  have hlog := log_bits (by omega : 0 < n) hb
  have hpos : 0 < Real.log n := Real.log_pos (by exact_mod_cast (by omega : 1 < n))
  refine ⟨hp,?_⟩
  have hc' : (gap:ℝ)*6932*(↑(bound.log2+1 : ℕ):ℝ) ≤ 10000*(n:ℝ) := by
    exact_mod_cast hc.trans (Nat.mul_le_mul_left _ hbase)
  have hg' : (n:ℝ)-(p:ℝ) ≤ gap := by
    rw [← Nat.cast_sub hp]; exact_mod_cast hg
  have hmul : ((n:ℝ)-p)*Real.log n < n := by
    by_cases hz : gap = 0
    · subst gap
      have hh : n = p := by omega
      subst p
      simp; positivity
    · have hgap : (0:ℝ) < gap := by exact_mod_cast (Nat.pos_of_ne_zero hz)
      have hlt := mul_lt_mul_of_pos_left hlog hgap
      have hle := mul_le_mul_of_nonneg_right hg' hpos.le
      linarith
  have := (lt_div_iff₀ hpos).mpr hmul
  linarith

def logBlock (l u p : ℕ) := decide (2 ≤ l ∧ p ≤ l ∧
  (u-1-p)*6932*((u-1).log2+1) ≤ 10000*l)

theorem logBlock_sound {l u p n : ℕ} (h : logBlock l u p) (hl : l ≤ n) (hu : n < u) :
    LogWindow n p := by
  obtain ⟨h₂,hp,hc⟩ := of_decide_eq_true h
  exact log_from_gap (by omega) (by omega) (by omega : n ≤ u-1)
    (by omega : n-p ≤ u-1-p) hl hc

theorem log_of_chain {lo hi n : ℕ} (c : Covered logGap lo hi) (s : Shift)
    (hl : lo+s.offset ≤ n) (hu : n < hi+s.offset) (hn : 2 ≤ n) : Found s true LogWindow n := by
  obtain ⟨a,b,ha,hb,ht,_,hg⟩ := c (n-s.offset) (by omega) (by omega)
  have hs : s.offset ≤ 2 := by cases s <;> decide
  have hp : a+s.offset ≤ n := by omega
  exact ⟨_,ht.good s true, log_from_gap hn hp (by omega : n ≤ b+2)
    (by omega : n-(a+s.offset) ≤ b-a) (by omega : a ≤ n) (of_decide_eq_true hg)⟩

end BC
