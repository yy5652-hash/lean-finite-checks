import B5Lean.Contractions39

namespace B5
namespace Gaussian

def straight (F : Coeff 4) : ℤ := F 0 + F 1 + F 2 + F 3
def alternating (F : Coeff 4) : ℤ := F 0 - F 1 + F 2 - F 3
def value (F : Coeff 4) : ℤ × ℤ := (F 0 - F 2, F 1 - F 3)

structure Normalized (B : Coeff 39) : Prop where
  bound : Bounded 4 B
  fixed : Fixed 5 B
  norm : HasNorm B 100
  sum : aug B = 10
  spike : Spike3 B 10

private def fit (b y : ℤ) : Prop := (b+y)%2 = 0 ∧ |b+y| ≤ 4 ∧ |b-y| ≤ 4
private def residues (b y : ℤ) : ℤ × ℤ := ((b+y)%4, (b-y)%4)

open Contractions39 in
private def survives (b y : Pattern) (c : ZMod 39) : Bool :=
  let bval := b.value
  let yval := fun g => y.value (g-c)
  let rs := fun g => residues (bval g) (yval g)
  (decide (∀ g, (bval g+yval g)%2 = 0 ∧ |bval g+yval g| ≤ 4 ∧ |bval g-yval g| ≤ 4)) &&
    decide (∃ d : ZMod 39, ∀ g, rs (5*g+d) = rs g)

open Contractions39 in
set_option maxHeartbeats 0 in
private theorem certificate : patterns.all fun b => patterns.all fun y =>
    decide (∀ c : ZMod 39, survives b y c = false) := by decide +kernel

/-- Exact Gaussian coordinates give (b±y) mod 4 from twice the real/imaginary
coordinate. These residues alone obstruct all relative translates. -/
theorem no_gaussian39 (f : ZMod 39 → Coeff 4) (Y : Coeff 39) (c d : ZMod 39) (ε : ℤ)
    (hb : ∀ g, Bounded 1 (f g)) (hs : ε = 1 ∨ ε = -1)
    (hB : Normalized (fun g => straight (f g))) (hY : Normalized Y)
    (hy : ∀ g, alternating (f g) = ε * Y (g-c))
    (hx : ∀ g, value (f (5*g+d)) = value (f g)) : False := by
  obtain ⟨p,hp,p_eq⟩ := Contractions39.classified _ hB.bound hB.fixed hB.norm hB.sum hB.spike
  obtain ⟨q,hq,q_eq⟩ := Contractions39.classified _ hY.bound hY.fixed hY.norm hY.sum hY.spike
  have bp (g) : p.value g = straight (f g) := (congrFun p_eq g).symm
  have yq (g) : q.value g = Y g := (congrFun q_eq g).symm
  have fits (g) : fit (p.value g) (q.value (g-c)) := by
    rw [bp, yq]
    have h := hy g
    unfold alternating at h
    have := abs_le.mp (hb g 0)
    have := abs_le.mp (hb g 1)
    have := abs_le.mp (hb g 2)
    have := abs_le.mp (hb g 3)
    rcases hs with rfl | rfl <;> simp only [one_mul, neg_one_mul] at h <;>
      simp only [fit, straight, abs_le] <;> omega
  have agree (g) : residues (p.value (5*g+d)) (q.value ((5*g+d)-c)) =
      residues (p.value g) (q.value (g-c)) := by
    simp only [bp, yq, residues, straight, Prod.mk.injEq]
    have h₁ := hy g
    have h₂ := hy (5*g+d)
    unfold alternating at h₁ h₂
    have eq := hx g
    simp only [value, Prod.mk.injEq] at eq
    rcases hs with rfl | rfl <;> simp only [one_mul, neg_one_mul] at h₁ h₂ <;> omega
  have impossible := of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp certificate _ hp) _ hq) c
  have pass : survives p q c := by
    simp only [survives, Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨fits, d, agree⟩
  simp [pass] at impossible

end Gaussian

/-- Theorem 6. Lemma 1 / McFarland and Turyn supply two normalized integral
images, the sign and relative translate of the alternating image, and a fixed
translate of the Gaussian image. The algebraic reduction is a hypothesis. -/
structure Descent156_100 : Prop where
  reduce : ∀ A : Coeff 156, IsCW 100 A → ∃ (f : ZMod 39 → Coeff 4) (Y : Coeff 39)
    (c d : ZMod 39) (ε : ℤ), (∀ g, Bounded 1 (f g)) ∧ (ε = 1 ∨ ε = -1) ∧
    Gaussian.Normalized (fun g => Gaussian.straight (f g)) ∧ Gaussian.Normalized Y ∧
    (∀ g, Gaussian.alternating (f g) = ε * Y (g-c)) ∧
    (∀ g, Gaussian.value (f (5*g+d)) = Gaussian.value (f g))

theorem no_CW_156_100 (d : Descent156_100) (A : Coeff 156) (hA : IsCW 100 A) : False := by
  obtain ⟨f,Y,c,t,ε,hb,hs,hB,hY,hy,hx⟩ := d.reduce A hA
  exact Gaussian.no_gaussian39 f Y c t ε hb hs hB hY hy hx

end B5
