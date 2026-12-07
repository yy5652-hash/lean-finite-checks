import BCLean.Theta

namespace BC

def DistinctP2 (m : ℕ) : Prop :=
  m.Prime ∨ ∃ q r, q.Prime ∧ r.Prime ∧ q ≠ r ∧ m = q*r

def TwinTheta (s : Shift) (n p : ℕ) := ThetaInt n p ∧ (s.other p).Prime

/-- A whole block can also be checked at its two extreme powers. -/
def twinThetaBlock (s : Shift) (l u p : ℕ) :=
  decide ((s.other p).Prime ∧ p ≤ l ∧ (u-1-p)^100 < l^99)

theorem twinThetaBlock_sound {s : Shift} {l u p n : ℕ} (h : twinThetaBlock s l u p)
    (hl : l ≤ n) (hu : n < u) : TwinTheta s n p := by
  obtain ⟨hp,hpl,hpow⟩ := of_decide_eq_true h
  exact ⟨⟨by omega,lt_of_le_of_lt (Nat.pow_le_pow_left (by omega : n-p ≤ u-1-p) 100)
    (hpow.trans_le (Nat.pow_le_pow_left hl 99))⟩,hp⟩

theorem Twin.companion_prime {a : ℕ} (h : Twin a) (s : Shift) :
    (s.other (a+s.offset)).Prime := by
  cases s
  · exact h.2
  · simpa [Shift.other, Shift.offset] using h.1

end BC
