module

public import Mathlib

@[expose] public section

namespace B5

abbrev Coeff (n : ℕ) := ZMod n → ℤ

def aug {n : ℕ} [NeZero n] (A : Coeff n) : ℤ := ∑ g, A g

def energy {n : ℕ} [NeZero n] (A : Coeff n) : ℤ := ∑ g, A g ^ 2

/-- Integer periodic autocorrelation in additive cyclic-group notation. -/
def corr {n : ℕ} [NeZero n] (A : Coeff n) (s : ZMod n) : ℤ :=
  ∑ g, A g * A (g + s)

/-- Delta autocorrelation of weight k. -/
def HasNorm {n : ℕ} [NeZero n] (A : Coeff n) (k : ℤ) : Prop :=
  ∀ s, corr A s = if s = 0 then k else 0

def Fixed {n : ℕ} (t : ZMod n) (A : Coeff n) : Prop := ∀ g, A (t * g) = A g

def Bounded {n : ℕ} (b : ℤ) (A : Coeff n) : Prop := ∀ g, |A g| ≤ b

/-- A circulant weighing matrix with first row A. -/
def IsCW {n : ℕ} [NeZero n] (k : ℤ) (A : Coeff n) : Prop := Bounded 1 A ∧ HasNorm A k

theorem HasNorm.energy_eq {n : ℕ} [NeZero n] {A : Coeff n} {k : ℤ}
    (h : HasNorm A k) : energy A = k := by
  simpa [corr, energy, pow_two] using h 0

end B5
