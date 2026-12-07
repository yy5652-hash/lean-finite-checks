import BCLean.B1Finite
import BCLean.B2Finite
import BCLean.B3Distinct.SmallData

namespace BC

/-- Positive-count consequence of B1 Theorem 1 / Table 1 for ±2 at X=(1+1/d)n.
The GRH-dependent sieve and its quantitative lower bound are inputs. -/
def RatioAnalytic (d L : ℕ) : Prop :=
  ∀ (s : Shift) (n : ℕ), 4 ≤ n → (L:ℝ) ≤ Real.log (((d:ℝ)+1)*n/d) →
    ∃ p, Good s true p ∧ n < p ∧ (p:ℝ) < ((d:ℝ)+1)*n/d

/-- B2 Theorem 4, logarithmic row of B1 Table 1, specialized to X=n and shifts ±2. -/
def LogAnalytic : Prop :=
  ∀ (s : Shift) (n : ℕ), 4 ≤ n → 457 ≤ Real.log n →
    ∃ p, Good s true p ∧ (n:ℝ)-n/Real.log n < p ∧ p < n

/-- B3 Theorem 3 at X=n and shifts ±2. The GRH-dependent analytic proof is assumed. -/
def ThetaAnalytic : Prop :=
  ∀ (s : Shift) (n : ℕ), 4 ≤ n → 455 ≤ Real.log n →
    ∃ p, Good s true p ∧ DistinctP2 (s.other p) ∧ (n:ℝ)-(n:ℝ)^(99/100:ℝ) < p ∧ p < n

private theorem ratio_tail {d L n : ℕ} (analytic : RatioAnalytic d L) (s : Shift) (r : Bool)
    (hd : 0 < d) (hn : 4 ≤ n) (hl : (L:ℝ) ≤ Real.log n) : Found s r (Ratio d) n := by
  have hd' : (0:ℝ) < d := by exact_mod_cast hd
  have hx : (n:ℝ) ≤ ((d:ℝ)+1)*n/d := by
    apply (le_div_iff₀ hd').mpr
    nlinarith [show (0:ℝ) ≤ n by positivity]
  obtain ⟨p,hp,hnp,hup⟩ := analytic s n hn (hl.trans (Real.log_le_log (by exact_mod_cast (by omega : 0 < n)) hx))
  have hmul := (lt_div_iff₀ hd').mp hup
  have hh : p*d < (d+1)*n := by exact_mod_cast hmul
  exact ⟨p,⟨hp.1,hp.2.1,fun _ => hp.2.2 rfl⟩,hnp,by simpa [Nat.mul_comm p d] using hh.le⟩

private theorem numeric_tail {k n : ℕ} {L : ℝ} (hn : 2^k ≤ n)
    (hc : L ≤ (k:ℝ)*0.6931471803) : L ≤ Real.log n := by
  have hpow : (2:ℝ)^k ≤ n := by exact_mod_cast hn
  have hl := Real.log_le_log (by positivity : (0:ℝ) < 2^k) hpow
  rw [Real.log_pow] at hl
  exact hc.trans ((mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le (Nat.cast_nonneg k)).trans hl)

theorem b1_all (analytic : RatioAnalytic 100 388) (s : Shift) {n : ℕ} (hn : 5584 ≤ n) :
    Found s true (Ratio 100) n := by
  by_cases h : n < B1.last+s.offset
  · exact b1_finite s hn h
  · have hbits := B1.endpoint.trans (by omega : B1.last ≤ n)
    exact ratio_tail analytic s true (by decide) (by omega) (numeric_tail hbits (by norm_num))

theorem b2_ratio_all (analytic : RatioAnalytic 1000 491) (s : Shift) (r : Bool) {n : ℕ}
    (hn : ratioStart s r ≤ n) : Found s r (Ratio 1000) n := by
  by_cases h : n < B2Ratio.last+s.offset
  · exact b2_ratio_finite s r hn h
  · have hbits := B2Ratio.endpoint.trans (by omega : B2Ratio.last ≤ n)
    exact ratio_tail analytic s r (by decide) (by omega) (numeric_tail hbits (by norm_num))

theorem b2_log_all (analytic : LogAnalytic) (s : Shift) {n : ℕ} (hn : backStart s ≤ n) :
    Found s true LogWindow n := by
  by_cases h : n < B2Log.last+s.offset
  · exact b2_log_finite s hn h
  · have hbits := B2Log.endpoint.trans (by omega : B2Log.last ≤ n)
    obtain ⟨p,hp,hl,hu⟩ := analytic s n (by omega) (numeric_tail hbits (by norm_num))
    exact ⟨p,hp,hu.le,hl⟩

private theorem theta_bits {n : ℕ} (hl : Real.log n < 455) : n < 2^657 := by
  by_contra! h
  exact hl.not_ge (numeric_tail h (by norm_num))

private theorem theta_from_ratio {n p : ℕ} (hbits : n < 2^657) (hr : Ratio 100 (100*n/101) p) :
    ThetaWindow n p := by
  obtain ⟨hlo,hhi⟩ := hr
  have hle : p ≤ n := by omega
  have hgap : (n-p)*101 < n := by omega
  have hpow := Nat.pow_lt_pow_left hgap (n := 100) (by decide)
  rw [Nat.mul_pow] at hpow
  have hlim : n ≤ 101^100 := hbits.le.trans (by decide +kernel)
  have hupper : n^100 ≤ n^99*101^100 := by
    rw [show n^100 = n^99*n from pow_succ n 99]
    exact Nat.mul_le_mul_left _ hlim
  have hint : (n-p)^100 < n^99 := Nat.lt_of_mul_lt_mul_right (hpow.trans_le hupper)
  exact ⟨hle,(theta_iff hle).mp hint⟩

/-- B3, proof of Theorem 2, Case B, using the finite B1 chain and small range. -/
theorem b3_bridge (s : Shift) {n : ℕ} (hn : 1000000 < n) (hl : Real.log n < 455) :
    Found s true ThetaWindow n := by
  have hbits := theta_bits hl
  have hend := B1.endpoint
  have hm : 100*n/101 < B1.last+s.offset := by omega
  obtain ⟨p,hp,hr⟩ := b1_finite s (n := 100*n/101) (by omega) hm
  exact ⟨p,hp,theta_from_ratio hbits hr⟩

theorem b3_all (analytic : ThetaAnalytic) (s : Shift) {n : ℕ} (hn : backStart s ≤ n) :
    Found s true ThetaWindow n := by
  by_cases hs : n ≤ 1000000
  · exact b3_finite s hn hs
  · by_cases hl : Real.log n < 455
    · exact b3_bridge s (by omega) hl
    · obtain ⟨p,hp,_,hlo,hhi⟩ := analytic s n (by omega) (le_of_not_gt hl)
      exact ⟨p,hp,hhi.le,hlo⟩

def distinctStart : Shift → ℕ | .plus => 3 | .minus => 5

theorem b3_distinct_finite (s : Shift) {n : ℕ} (hn : distinctStart s ≤ n) (hu : n ≤ 1100000) :
    ∃ p, Good s true p ∧ (s.other p).Prime ∧ ThetaWindow n p := by
  have hf : Found s true (TwinTheta s) n := by
    cases s with
    | plus => exact B3Distinct.plusRoughSmall n hn (by omega)
    | minus => exact B3Distinct.minusRoughSmall n hn (by omega)
  obtain ⟨p,hp,⟨hle,hpow⟩,ht⟩ := hf
  exact ⟨p,hp,ht,hle,(theta_iff hle).mp hpow⟩

theorem b3_distinct_all (analytic : ThetaAnalytic) (s : Shift) {n : ℕ} (hn : distinctStart s ≤ n) :
    ∃ p, Good s true p ∧ DistinctP2 (s.other p) ∧ ThetaWindow n p := by
  by_cases hs : n ≤ 1100000
  · obtain ⟨p,hp,ht,hw⟩ := b3_distinct_finite s hn hs
    exact ⟨p,hp,Or.inl ht,hw⟩
  by_cases hl : Real.log n < 455
  · let m := 100*n/101
    have hbits := theta_bits hl
    have hend := B1.endpoint
    have hs' : s.offset ≤ 2 := by cases s <;> decide
    obtain ⟨a,b,ha,hb,_,ht,hg⟩ := B1.covered (m-s.offset)
      (by dsimp [m]; omega) (by dsimp [m]; omega)
    have hgap : 100*b ≤ 101*a := of_decide_eq_true hg
    have hm : s.offset ≤ m := by dsimp [m]; omega
    have hr : Ratio 100 m (b+s.offset) := ⟨by omega,by omega⟩
    exact ⟨_,ht.good s true,Or.inl (ht.companion_prime s),theta_from_ratio hbits hr⟩
  · obtain ⟨p,hp,hd,hlo,hhi⟩ := analytic s n (by omega) (le_of_not_gt hl)
    exact ⟨p,hp,hd,hhi.le,hlo⟩

end BC
