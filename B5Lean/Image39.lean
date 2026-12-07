import B5Lean.Search

namespace B5

def fibreSum3 {n : ℕ} [NeZero n] (B : Coeff n) (j : ZMod 3) : ℤ :=
  ∑ g ∈ Finset.univ.filter (fun g : ZMod n => g.val % 3 = j.val), B g

def Spike3 {n : ℕ} [NeZero n] (B : Coeff n) (s : ℤ) : Prop :=
  ∃ p : ZMod 3, ∀ j, fibreSum3 B j = if j = p then s else 0

namespace Image39
open Search

private def O₀ : List (Orbit 39) := [(0,1),(3,4),(6,4),(12,4)]
private def O₁ : List (Orbit 39) := [(13,1),(1,2),(4,2),(7,2),(10,2),(28,2),(31,2)]
private def O₂ : List (Orbit 39) := O₁.map fun o => (5*o.1,o.2)

private theorem of_partition {B : Coeff 39} {t : ZMod 39} (h : Fixed t B)
    (o : List (Orbit 39)) (j : ZMod 3) (hn : (support t o).Nodup)
    (hc : (support t o).toFinset = Finset.univ.filter (fun g : ZMod 39 => g.val % 3 = j.val)) :
    fibreSum3 B j = moment B id o := by
  unfold fibreSum3
  rw [← hc]
  exact sum_eq_moment h id o hn

theorem rowData {B : Coeff 39} (hf : Fixed 5 B) (hsp : Spike3 B 10) :
    B 0 + 4*(B 3+B 6+B 12) = 10 ∧ B 13 % 2 = 0 ∧ B 26 = B 13 := by
  have hf' : Fixed 25 B := fixed_pow hf 2
  have h₀ := of_partition hf O₀ 0 (by decide +kernel) (by decide +kernel)
  have h₁ := of_partition hf' O₁ 1 (by decide +kernel) (by decide +kernel)
  have h₂ := of_partition hf' O₂ 2 (by decide +kernel) (by decide +kernel)
  have he : moment B id O₂ = moment B id O₁ := by
    have hh (g) := hf g
    simp [O₂, moment, List.map_map, Function.comp_def, hh]
  have hh : fibreSum3 B 1 = fibreSum3 B 2 := h₁.trans (he.symm.trans h₂.symm)
  obtain ⟨p,hp⟩ := hsp
  have hp₀ : p = 0 := by
    rw [hp, hp] at hh
    exact (by decide : ∀ a : ZMod 3, (if 1 = a then (10:ℤ) else 0) =
      (if 2 = a then 10 else 0) → a = 0) p hh
  subst p
  have h0 := hp 0
  have h1 := hp 1
  rw [h₀] at h0
  rw [h₁] at h1
  simp [moment, O₀, O₁] at h0 h1
  exact ⟨by linarith only [h0], by omega, hf 13⟩

end Image39
end B5
