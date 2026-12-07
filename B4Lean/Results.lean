import B4Lean.Coverage
import B4Lean.UpperSlab
import B4Lean.SmallM

namespace B4

/-- Within the outer domain the certificate covers the upper τ-slab, the whole
m ≤ 1/2 half and the explicitly listed closed patches. -/
def VerifiedRegion (o : Outer) : Prop :=
  Domain o ∧ ((slabBox 5).Mem o ∨ o.m ≤ 1/2 ∨ CertifiedRegion o)

/-- Exact real-coordinate description, including the outward-rounded lower τ face. -/
theorem verifiedRegion_iff (o : Outer) : VerifiedRegion o ↔
    Domain o ∧ (209715/1048576 ≤ o.τ ∨ o.m ≤ 1/2 ∨ CertifiedRegion o) := by
  unfold VerifiedRegion
  apply and_congr_right
  intro dom
  apply or_congr _ Iff.rfl
  have lower : val (slabBox 5).τ.lo = (209715/1048576 : ℝ) := by
    norm_num [slabBox, I.rat, val, scale]
  rw [← lower]
  constructor
  · intro h
    exact h.2.2.2.1
  · intro ht
    obtain ⟨hm,hp,hh,hτ⟩ := domain_mem dom
    exact ⟨hm,hp,hh,ht,hτ.2⟩

theorem no_scalar_system7 {o : Outer} (inside : VerifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o := by
  obtain ⟨dom, h | h | h⟩ := inside
  · exact upper_slab_certificate o h t ht he
  · exact small_m_certificate o (small_m_mem dom h) t ht he
  · exact finite_certificate h ht he

theorem no_system7 {o : Outer} (inside : VerifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬System7 t o :=
  fun h => no_scalar_system7 inside ht he (system7_scalar h)

theorem no_system7_endpoint {o : Outer} (inside : VerifiedRegion o) : ¬System7 (3/8) o :=
  no_system7 inside (by norm_num) le_rfl

/-- Outstanding finite obligation for the general dimension-free conclusion:
exclude the uncovered spectral points for this n and S. -/
def ResidualCertificate (n : ℕ) (S : ℝ) : Prop :=
  (n:ℝ) < S → S ≤ 8*(n:ℝ)/5 →
    ∀ o : Outer, Domain o → o.τ = 1/(n:ℝ) → ¬VerifiedRegion o →
      ¬System7 ((S-(n:ℝ))/S) o

end B4

open B4

/-- The differential-geometric reduction is NOT formalized. For a smooth complete
minimal hypersurface without boundary in the unit sphere, with constant S,
PROOF_gap.md §§1–6 must supply AnalyticReduction. In general dimension this partial finite certificate
also requires the separately stated exclusion of the uncovered points. -/
theorem gap_8n5_conditional {n : ℕ} {S : ℝ} (hSn : (n:ℝ) < S)
    (reduce : AnalyticReduction n S) (remaining : ResidualCertificate n S) :
    8*(n:ℝ)/5 < S := by
  by_contra! hu
  obtain ⟨o,hn,hs⟩ := reduce hSn hu
  obtain ⟨ht,he⟩ := pinching_parameter hSn hu
  by_cases h : VerifiedRegion o
  · exact no_system7 h ht he hs
  · have dom : Domain o := by
      obtain ⟨_, sp, _⟩ := system7_scalar hs
      exact sp.domain
    exact remaining hSn hu o dom hn h hs

/-- In dimensions 3, 4 and 5 the entire spectral slice is covered. The
differential-geometric reduction is NOT formalized and is the sole paper input. -/
theorem gap_8n5_three_to_five {n : ℕ} {S : ℝ} (h3 : 3 ≤ n) (h5 : n ≤ 5)
    (hSn : (n:ℝ) < S) (reduce : AnalyticReduction n S) : 8*(n:ℝ)/5 < S := by
  apply gap_8n5_conditional hSn reduce
  intro _ _ o dom hn outside
  have hpos : 0 < (n:ℝ) := by exact_mod_cast (show 0 < n by omega)
  have hu : (n:ℝ) ≤ 5 := by exact_mod_cast h5
  have hτ : 1/5 ≤ o.τ := by
    rw [hn]
    exact one_div_le_one_div_of_le hpos hu
  exact (outside ⟨dom, Or.inl (slab_mem (by decide : 0 < 5) dom hτ)⟩).elim
