import B4Lean.Replay

namespace B4

/-- One finite list of dyadic boxes and untrusted hints for their leaf tests. -/
abbrev Patches := List (Box × ℕ)

def patchesOK (a : Patches) := a.all (fun (b,c) => leafCheck b c)
def InPatches (o : Outer) (a : Patches) := ∃ x ∈ a, x.1.Mem o

/-- This implication also holds for overlapping boxes and for boundary points. -/
theorem patches_sound {a : Patches} (ok : patchesOK a = true) {o : Outer}
    (inside : InPatches o a) {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o := by
  obtain ⟨⟨b,c⟩,hm,hb⟩ := inside
  exact leafCheck_sound (List.all_eq_true.mp ok (b,c) hm) o hb t ht he

structure Block where
  data : Patches
  verified : patchesOK data = true

def InBlocks (o : Outer) (blocks : List Block) := ∃ b ∈ blocks, InPatches o b.data

theorem blocks_sound {blocks : List Block} {o : Outer} (inside : InBlocks o blocks)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o := by
  obtain ⟨b,_,h⟩ := inside
  exact patches_sound b.verified h ht he

/-- Literal scalar form of (7) in terms of the five cubic totals a,c,z,Σd²,Σx²d².
Multiplying the per-unit group expression by its mass gives the identical inequality. -/
theorem grouped_seven (o : Outer) (s : Higher) (t L α N : ℝ) {g : ℕ}
    (u : Fin g → Group) (w : Fin g → ℝ) :
    H o s t L α N + ∑ i, w i*contribution o t L α N (u i) =
    H o s t L α N + chi L α*(∑ i, w i*(u i).a) +
      2*linear o L α N*(∑ i, w i*(u i).c) - beta α*(∑ i, w i*(u i).z) +
      3*α*k*(∑ i, w i*(u i).D) - J t L*(∑ i, w i*((u i).X^2*(u i).D)) := by
  simp only [contribution,Finset.mul_sum,mul_add,mul_sub,sub_mul,mul_assoc,
    Finset.sum_add_distrib,Finset.sum_sub_distrib]
  ring_nf
  simp only [mul_comm,mul_left_comm,mul_assoc]

/-- PROOF_gap.md §§1–6. The differential-geometric reduction is NOT formalized.
For a complete minimal hypersurface with constant S, the Omori–Yau, Simons,
trace, PMD and group estimates must supply this witness if n < S ≤ 8n/5. -/
def AnalyticReduction (n : ℕ) (S : ℝ) : Prop :=
  (n:ℝ) < S → S ≤ 8*(n:ℝ)/5 →
    ∃ o : Outer, o.τ = 1/(n:ℝ) ∧ System7 ((S-(n:ℝ))/S) o

theorem pinching_parameter {n : ℕ} {S : ℝ} (hn : (n:ℝ) < S) (hu : S ≤ 8*(n:ℝ)/5) :
    0 < (S-(n:ℝ))/S ∧ (S-(n:ℝ))/S ≤ endpoint := by
  have hS := lt_of_le_of_lt (Nat.cast_nonneg n) hn
  exact ⟨div_pos (sub_pos.mpr hn) hS,(div_le_iff₀ hS).mpr (by unfold endpoint; linarith)⟩
end B4
