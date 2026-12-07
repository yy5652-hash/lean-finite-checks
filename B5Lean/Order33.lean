import B5Lean.Mixed

namespace B5
namespace Order33

private def rep : Fin 9 → ZMod 33 := ![0,1,2,3,5,6,7,11,22]
private def idx (g : ZMod 33) : Fin 9 := (#[0,1,2,3,1,4,5,6,2,3,6,7,3,6,4,3,1,2,5,6,4,5,8,4,5,1,4,3,6,2,5,1,2] : Array (Fin 9))[g.val]!

private def parityCorr (v : Fin 9 → ZMod 2) (s : ZMod 33) : ZMod 2 :=
  ∑ g, v (idx g) * v (idx (g+s))

set_option maxHeartbeats 0 in
private theorem certificate : ∀ a b c d e f g h i : ZMod 2,
    let v : Fin 9 → ZMod 2 := ![a,b,c,d,e,f,g,h,i]
    (∀ s, parityCorr v s = 0) → ∀ r, v r = 0 := by decide +kernel

/-- In this fixed subspace the autocorrelation equations modulo two already
force every coefficient even. This verifies the required Turyn consequence directly. -/
theorem even_contraction (B : Coeff 33) (hf : Fixed 4 B) (hn : HasNorm B 100) :
    ∀ g, B g % 2 = 0 := by
  have reach : ∀ g : ZMod 33, ∃ i : Fin 5, 4^(i:ℕ)*rep (idx g) = g := by decide +kernel
  let v : Fin 9 → ZMod 2 := fun r => B (rep r)
  have val (g) : v (idx g) = (B g : ZMod 2) := by
    obtain ⟨i,hi⟩ := reach g
    exact congrArg (fun x : ℤ => (x : ZMod 2))
      ((Search.fixed_pow hf i (rep (idx g))).symm.trans (congrArg B hi))
  have hc (s) : parityCorr v s = 0 := by
    simp only [parityCorr, val, ← Int.cast_mul, ← Int.cast_sum]
    change ((corr B s : ℤ) : ZMod 2) = 0
    rw [hn]
    split <;> decide
  have hv : ![v 0,v 1,v 2,v 3,v 4,v 5,v 6,v 7,v 8] = v := by funext r; fin_cases r <;> rfl
  have hh := certificate (v 0) (v 1) (v 2) (v 3) (v 4) (v 5) (v 6) (v 7) (v 8)
  dsimp only at hh
  rw [hv] at hh
  intro g
  have eq := (val g).symm.trans (hh hc (idx g))
  exact (ZMod.intCast_eq_intCast_iff' (B g) 0 2).mp eq

/-- A conjugation eigenfibre with even sum either has symmetric pairs with
energy congruent to its augmentation modulo four, or (negative sign) sum zero. -/
private theorem fibre_parity (f : Coeff 5) (ε : ℤ) (hb : Bounded 1 f)
    (hs : ε = 1 ∨ ε = -1) (he : aug f % 2 = 0)
    (hc : ∀ i, fifth f (-i) = ε * fifth f i) :
    (ε = 1 → energy f ≡ aug f [ZMOD 4]) ∧ (ε = -1 → aug f = 0) := by
  have c₁ := hc 1
  have c₂ := hc 2
  change f 4 - f 0 = ε*(f 1-f 0) at c₁
  change f 3 - f 0 = ε*(f 2-f 0) at c₂
  have ha : aug f = f 0 + f 1 + f 2 + f 3 + f 4 := five_sum f
  have hw : energy f = f 0^2+f 1^2+f 2^2+f 3^2+f 4^2 := five_sum (fun i => f i^2)
  have h₀ := abs_le.mp (hb 0)
  have h₁ := abs_le.mp (hb 1)
  have h₂ := abs_le.mp (hb 2)
  rcases hs with rfl | rfl
  · simp only [one_mul] at c₁ c₂
    have h0 : f 0 = 0 := by omega
    have h3 : f 3 = f 2 := by omega
    have h4 : f 4 = f 1 := by omega
    simp only [hw, ha, h0, h3, h4]
    generalize f 1 = u at h₁ ⊢
    generalize f 2 = w at h₂ ⊢
    obtain ⟨_,_⟩ := h₁
    obtain ⟨_,_⟩ := h₂
    interval_cases u <;> interval_cases w <;> decide
  · simp only [neg_one_mul] at c₁ c₂
    have h : aug f = 5*f 0 := by omega
    simp only [h]
    omega

theorem no_real33 (f : ZMod 33 → Coeff 5) (ε : ℤ)
    (hb : ∀ g, Bounded 1 (f g)) (hs : ε = 1 ∨ ε = -1)
    (hc : ∀ g i, fifth (f g) (-i) = ε * fifth (f g) i)
    (hf : Fixed 4 (fun g => aug (f g))) (hn : HasNorm (fun g => aug (f g)) 100)
    (ha : aug (fun g => aug (f g)) = 10) (hw : (∑ g, energy (f g)) = 100) : False := by
  have even := even_contraction _ hf hn
  have fibres (g) := fibre_parity (f g) ε (hb g) hs (even g) (hc g)
  rcases hs with pos | neg
  · have h := Int.ModEq.sum (s := Finset.univ) (fun g _ => (fibres g).1 pos)
    change (∑ g, energy (f g)) % 4 = aug (fun g => aug (f g)) % 4 at h
    omega
  · have hz (g) := (fibres g).2 neg
    change (∑ g, aug (f g)) = 10 at ha
    simp [hz] at ha

end Order33

/-- Theorem 3. Tan/Lemma 1 supplies the conjugation eigenvalue and McFarland
a fixed contraction. Norm, augmentation and weight refer to the normalized fibres. -/
structure Descent165 : Prop where
  reduce : ∀ A : Coeff 165, IsCW 100 A → ∃ (f : ZMod 33 → Coeff 5) (ε : ℤ),
    (∀ g, Bounded 1 (f g)) ∧ (ε = 1 ∨ ε = -1) ∧
    (∀ g i, fifth (f g) (-i) = ε * fifth (f g) i) ∧
    Fixed 4 (fun g => aug (f g)) ∧ HasNorm (fun g => aug (f g)) 100 ∧
    aug (fun g => aug (f g)) = 10 ∧ (∑ g, energy (f g)) = 100

theorem no_CW_165_100 (d : Descent165) (A : Coeff 165) (hA : IsCW 100 A) : False := by
  obtain ⟨f,ε,hb,hs,hc,hf,hn,ha,hw⟩ := d.reduce A hA
  exact Order33.no_real33 f ε hb hs hc hf hn ha hw

end B5
