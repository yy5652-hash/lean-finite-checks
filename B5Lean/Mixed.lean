import B5Lean.Image39

namespace B5

/-- Coefficients modulo 1+ζ+ζ²+ζ³+ζ⁴, normalized by subtracting the constant
entry. The four nonconstant coordinates form an integral basis. -/
def fifth (f : Coeff 5) (i : ZMod 5) : ℤ := f i - f 0

def mixedStep (f : ZMod 39 → Coeff 5) (ε : ℤ) (h : ZMod 39) : Prop :=
  ∀ g i, fifth (f (8*g-h)) i = ε * fifth (f g) (2*i)

theorem five_sum (F : Coeff 5) : aug F = F 0 + F 1 + F 2 + F 3 + F 4 := by
  let l : List (ZMod 5) := [0,1,2,3,4]
  unfold aug
  rw [← show l.toFinset = Finset.univ by decide, List.sum_toFinset _ (by decide : l.Nodup)]
  simp [l, add_assoc]

/-- The mixed multiplier forces equality of the fibre sums modulo 5, up to sign. -/
private theorem mixed_congr {f : ZMod 39 → Coeff 5} {ε : ℤ} {h : ZMod 39}
    (hm : mixedStep f ε h) (g : ZMod 39) :
    aug (f (8*g-h)) % 5 = (ε * aug (f g)) % 5 := by
  have h₁ := hm g 1
  have h₂ := hm g 2
  have h₃ := hm g 3
  have h₄ := hm g 4
  change f _ 1 - f _ 0 = ε*(f g 2 - f g 0) at h₁
  change f _ 2 - f _ 0 = ε*(f g 4 - f g 0) at h₂
  change f _ 3 - f _ 0 = ε*(f g 1 - f g 0) at h₃
  change f _ 4 - f _ 0 = ε*(f g 3 - f g 0) at h₄
  have he : aug (f (8*g-h)) - ε*aug (f g) = 5*(f (8*g-h) 0 - ε*f g 0) := by
    simp only [five_sum]
    linear_combination h₁+h₂+h₃+h₄
  omega

theorem no_mixed39 (f : ZMod 39 → Coeff 5) (ε : ℤ) (h : ZMod 39)
    (hb : ∀ g, Bounded 1 (f g)) (hs : ε = 1 ∨ ε = -1)
    (hf : Fixed 5 (fun g => aug (f g))) (hp : Spike3 (fun g => aug (f g)) 10)
    (hm : mixedStep f ε h) : False := by
  let B : Coeff 39 := fun g => aug (f g)
  let R := fun g => B g % 5
  have row := Image39.rowData hf hp
  change B 0 + 4*(B 3+B 6+B 12) = 10 ∧ B 13 % 2 = 0 ∧ B 26 = B 13 at row
  have bound (g) : -5 ≤ B g ∧ B g ≤ 5 := by
    change -5 ≤ aug (f g) ∧ aug (f g) ≤ 5
    rw [five_sum]
    have := abs_le.mp (hb g 0)
    have := abs_le.mp (hb g 1)
    have := abs_le.mp (hb g 2)
    have := abs_le.mp (hb g 3)
    have := abs_le.mp (hb g 4)
    omega
  have ha : B 0 = 2 ∨ B 0 = -2 := by have := bound 0; omega
  have ht (g) : R (g-h) = (ε*B g)%5 := by
    have k := mixed_congr hm (5*g)
    change B (8*(5*g)-h)%5 = (ε*B (5*g))%5 at k
    change ∀ g, B (5*g) = B g at hf
    rwa [← mul_assoc, show (8:ZMod 39)*5 = 1 by decide, one_mul, hf] at k
  have per : Function.Periodic R (2*h) := by
    intro x
    have m := ht (x+2*h)
    have n := ht (x+h)
    rw [show x+2*h-h = x+h by ring] at m
    rw [add_sub_cancel_right] at n
    dsimp [R] at *
    rcases hs with rfl | rfl <;> simp only [one_mul, neg_one_mul] at * <;> omega
  have perh : R h = R 0 := by
    have hh := per.nat_mul_eq 20
    simpa only [← mul_assoc, show ((20:ℕ) : ZMod 39)*2 = 1 by decide, one_mul] using hh
  have split : ∀ h : ZMod 39, (∃ d : Fin 39, (d.val : ZMod 39)*(2*h) = 3) ∨
      h = 0 ∨ h = 13 ∨ h = 26 := by decide +kernel
  rcases split h with ⟨d,hd⟩ | special
  · have p3 := per.nat_mul d.val
    rw [hd] at p3
    have p := p3.nat_mul_eq 1
    have q := p3.nat_mul_eq 2
    have r := p3.nat_mul_eq 4
    change B 3 % 5 = B 0 % 5 at p
    change B 6 % 5 = B 0 % 5 at q
    change B 12 % 5 = B 0 % 5 at r
    omega
  · have same : B h = B 0 := by
      change B h % 5 = B 0 % 5 at perh
      have := bound h
      rcases special with rfl | rfl | rfl <;> omega
    have fix : 8*h-h = h := by rcases special with rfl | rfl | rfl <;> decide
    have hsign := mixed_congr hm h
    rw [fix] at hsign
    change B h % 5 = (ε*B h)%5 at hsign
    have pos : ε = 1 := by
      rcases hs with hε | rfl
      · exact hε
      · simp only [neg_one_mul] at hsign
        omega
    have atFix (i) := hm h i
    simp only [fix, pos, one_mul, fifth] at atFix
    have e₁ : f h 1 = f h 2 := by have := atFix 1; change f h 1 - _ = f h 2 - _ at this; omega
    have e₂ : f h 2 = f h 4 := by have := atFix 2; change f h 2 - _ = f h 4 - _ at this; omega
    have e₃ : f h 3 = f h 1 := by have := atFix 3; change f h 3 - _ = f h 1 - _ at this; omega
    have zero := abs_le.mp (hb h 0)
    have sum : B h = _ := five_sum (f h)
    omega

/-- Theorem 7. The normalized mixed multiplier (Tan/Lemma 1), McFarland and
the Turyn C3 image are assumed for fibres of a putative matrix. -/
structure Descent195_100 : Prop where
  reduce : ∀ A : Coeff 195, IsCW 100 A → ∃ (f : ZMod 39 → Coeff 5) (ε : ℤ) (h : ZMod 39),
    (∀ g, Bounded 1 (f g)) ∧ (ε = 1 ∨ ε = -1) ∧
    Fixed 5 (fun g => aug (f g)) ∧ Spike3 (fun g => aug (f g)) 10 ∧ mixedStep f ε h

theorem no_CW_195_100 (d : Descent195_100) (A : Coeff 195) (hA : IsCW 100 A) : False := by
  obtain ⟨f,ε,h,hb,hs,hf,hp,hm⟩ := d.reduce A hA
  exact no_mixed39 f ε h hb hs hf hp hm

end B5
