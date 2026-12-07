import B5Lean.Fibres
import B5Lean.Order22
import B5Lean.Matching

namespace B5

theorem no_C3_lift65 (B X : Coeff 65) (hb : Bounded 3 B) (hf : Fixed 3 B)
    (hn : HasNorm B 81) (hx : Bounded 2 X) (hc : ∀ g, X g ≡ B g [ZMOD 3])
    (hX : HasNorm X 81) : False := by
  have hd := Columns65.contraction65_divisible B hb hf hn
  have hz (g) : X g = 0 := by
    have h := abs_le.mp (hx g)
    have hm := hc g
    change X g % 3 = B g % 3 at hm
    have := hd g
    omega
  have h := hX.energy_eq
  simp [energy, hz] at h

/-- Theorem 5. The C9 Galois descent and McFarland translation are hypotheses.
The anti-invariant branch produces an integer augmentation with square 27. -/
structure Descent198 : Prop where
  reduce : ∀ A : Coeff 198, IsCW 81 A → (∃ c : ℤ, c^2 = 27) ∨
    ∃ X : Coeff 22, Bounded 2 X ∧ Fixed 3 X ∧ HasNorm X 81 ∧ |aug X| = 9

theorem no_CW_198_81 (d : Descent198) (A : Coeff 198) (hA : IsCW 81 A) : False := by
  rcases d.reduce A hA with ⟨c,h⟩ | ⟨X,hb,hf,hn,ha⟩
  · have hh : -5 ≤ c ∧ c ≤ 5 := by constructor <;> nlinarith
    obtain ⟨_,_⟩ := hh
    interval_cases c <;> norm_num at h
  · exact no_X22 X hb hf hn ha

/-- Theorem 4. The C5 Galois descent, the shape of each rational fibre and the
two identity coefficients are assumed. The anti-invariant branch gives square 20. -/
structure Descent155 : Prop where
  reduce : ∀ A : Coeff 155, IsCW 100 A → (∃ c : ℤ, c^2 = 20) ∨
    ∃ a b : Coeff 31, Bounded 1 a ∧ Bounded 1 b ∧
      energy (a + 4*b) = 100 ∧ energy (a-b) = 100

theorem no_CW_155_100 (d : Descent155) (A : Coeff 155) (hA : IsCW 100 A) : False := by
  rcases d.reduce A hA with ⟨c,h⟩ | ⟨a,b,ha,hb,hB,hX⟩
  · have hh : -4 ≤ c ∧ c ≤ 4 := by constructor <;> nlinarith
    obtain ⟨_,_⟩ := hh
    interval_cases c <;> norm_num at h
  · exact no_fibres31 a b ha hb hB hX

/-- Theorem 1. Lemma R and McFarland for the contraction supply aligned B and X.
Neither algebraic theorem is formalized. -/
structure Descent195_81 : Prop where
  reduce : ∀ A : Coeff 195, IsCW 81 A → ∃ B X : Coeff 65,
    Bounded 3 B ∧ Fixed 3 B ∧ HasNorm B 81 ∧ Bounded 2 X ∧
    (∀ g, X g ≡ B g [ZMOD 3]) ∧ HasNorm X 81

theorem no_CW_195_81 (d : Descent195_81) (A : Coeff 195) (hA : IsCW 81 A) : False := by
  obtain ⟨B,X,hb,hf,hn,hx,hc,hX⟩ := d.reduce A hA
  exact no_C3_lift65 B X hb hf hn hx hc hX

/-- Theorem 2. Lemma R (52 ≡ 4 mod 8) and McFarland supply an integral fixed
translate. The finite proof needs no assumption on its C4 image. -/
structure Descent156_81 : Prop where
  reduce : ∀ A : Coeff 156, IsCW 81 A → ∃ X : Coeff 52, Bounded 2 X ∧ Fixed 3 X ∧ HasNorm X 81

theorem no_CW_156_81 (d : Descent156_81) (A : Coeff 156) (hA : IsCW 81 A) : False := by
  obtain ⟨X,hb,hf,hn⟩ := d.reduce A hA
  exact Columns52.no_X52 X hb hf hn

end B5
