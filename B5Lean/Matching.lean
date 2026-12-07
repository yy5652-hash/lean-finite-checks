import B5Lean.Columns65
import B5Lean.Columns52

namespace B5
open Thirteen

private def test₂ (f : ℤ → ℤ → Bool) (p q : Profile) : Bool :=
  f p.a q.a && (f p.b q.b && (f p.c q.c && (f p.d q.d && f p.e q.e)))

private theorem test₂_iff (f : ℤ → ℤ → Bool) (p q : Profile) :
    test₂ f p q ↔ ∀ j, f (p.value j) (q.value j) = true := by
  simp only [test₂, Bool.and_eq_true]
  constructor
  · rintro ⟨ha,hb,hc,hd,he⟩ j
    fin_cases j <;> first | exact ha | exact hb | exact hc | exact hd | exact he
  · intro h
    exact ⟨h 0, h 1, h 2, h 4, h 7⟩

private def test₃ (f : ℤ → ℤ → ℤ → Bool) (p q r : Profile) : Bool :=
  f p.a q.a r.a && (f p.b q.b r.b && (f p.c q.c r.c && (f p.d q.d r.d && f p.e q.e r.e)))

private theorem test₃_intro {f : ℤ → ℤ → ℤ → Bool} {p q r : Profile}
    (h : ∀ j, f (p.value j) (q.value j) (r.value j) = true) : test₃ f p q r := by
  simp only [test₃, Bool.and_eq_true]
  exact ⟨h 0, h 1, h 2, h 4, h 7⟩

namespace Columns65

private def compatible (s t : ℤ) : Bool :=
  (s-t)%5 == 0 && decide (|s-t| ≤ 15) && decide (|s+4*t| ≤ 15)

private def divisible (s t : ℤ) : Bool := (s-t)%15 == 0 && (s+4*t)%15 == 0

set_option maxHeartbeats 0 in
private theorem certificate : profiles.all fun p => profiles.all fun q =>
    !test₂ compatible p q || test₂ divisible p q := by decide +kernel

/-- Exhaustion of the paired character images gives divisibility on every multiplier orbit.
The bound and autocorrelation suffice for both signs of the augmentation. -/
theorem contraction65_divisible (A : Coeff 65) (hb : Bounded 3 A)
    (hf : Fixed 3 A) (hn : HasNorm A 81) : ∀ g, 3 ∣ A g := by
  have hp := classified _ (plus_fixed hf) (plus_norm hf hn)
  have hq := classified _ (minus_fixed hf) (minus_norm hf hn)
  have check := List.all_eq_true.mp (List.all_eq_true.mp certificate _ hp) _ hq
  have ok : test₂ compatible (sample (plus A)) (sample (minus A)) := by
    apply (test₂_iff ..).2
    intro j
    rw [value_sample (plus_fixed hf), value_sample (minus_fixed hf)]
    have h₀ := abs_le.mp (hb ((ZMod.chineseRemainder cop).symm (0,j)))
    have h₁ := abs_le.mp (hb ((ZMod.chineseRemainder cop).symm (1,j)))
    change -3 ≤ row A 0 j ∧ row A 0 j ≤ 3 at h₀
    change -3 ≤ row A 1 j ∧ row A 1 j ≤ 3 at h₁
    simp [compatible, plus, minus, abs_le]
    omega
  simp only [ok, Bool.not_true, Bool.false_or] at check
  intro g
  let E := ZMod.chineseRemainder cop
  obtain ⟨⟨i,j⟩,rfl⟩ := E.symm.surjective g
  have h := (test₂_iff ..).1 check j
  rw [value_sample (plus_fixed hf), value_sample (minus_fixed hf)] at h
  simp [divisible, plus, minus] at h
  change 3 ∣ row A i j
  rw [shape hf]
  by_cases hi : i = 0 <;> simp [repr, hi] <;> omega

end Columns65

namespace Columns52

private def compatiblePair (s r : ℤ) : Bool := (s-r)%4 == 0 && decide (|s-r| ≤ 8)
private def compatibleTriple (s r q : ℤ) : Bool :=
  (s+r+2*q)%4 == 0 && decide (|s+r+2*q| ≤ 8) && decide (|s+r-2*q| ≤ 8)

set_option maxHeartbeats 0 in
private theorem certificate : profiles.all fun p => profiles.all fun r =>
    !test₂ compatiblePair p r || profiles.all fun q => !test₃ compatibleTriple p r q := by
  decide +kernel

/-- Exhaustion of the three horizontal images; even the C4-image and augmentation
hypotheses can be dropped. -/
theorem no_X52 (A : Coeff 52) (hb : Bounded 2 A) (hf : Fixed 3 A) (hn : HasNorm A 81) : False := by
  have hp := classified _ (plus_fixed hf) (plus_norm hf hn)
  have hr := classified _ (alt_fixed hf) (alt_norm hf hn)
  have hq := classified _ (realPart_fixed hf) (realPart_norm hf hn)
  have check := List.all_eq_true.mp (List.all_eq_true.mp certificate _ hp) _ hr
  have bounds (i : ZMod 4) (j : ZMod 13) : -2 ≤ row A i j ∧ row A i j ≤ 2 :=
    abs_le.mp (hb _)
  have ok : test₂ compatiblePair (sample (plus A)) (sample (alt A)) := by
    apply (test₂_iff ..).2
    intro j
    rw [value_sample (plus_fixed hf), value_sample (alt_fixed hf)]
    have := bounds 1 j
    simp [compatiblePair, plus, alt, abs_le]
    omega
  simp only [ok, Bool.not_true, Bool.false_or] at check
  have bad := List.all_eq_true.mp check _ hq
  have good : test₃ compatibleTriple (sample (plus A)) (sample (alt A)) (sample (realPart A)) := by
    apply test₃_intro
    intro j
    rw [value_sample (plus_fixed hf), value_sample (alt_fixed hf), value_sample (realPart_fixed hf)]
    have := bounds 0 j
    have := bounds 2 j
    simp [compatibleTriple, plus, alt, realPart, abs_le]
    omega
  simp [good] at bad

end Columns52
end B5
