import BCLean.BLS

namespace BC

def P2 (m : ℕ) : Prop := m.Prime ∨ ∃ q r, q.Prime ∧ r.Prime ∧ m = q*r
def ChenPrime (p : ℕ) : Prop := p.Prime ∧ P2 (p+2)

inductive Shift | plus | minus deriving DecidableEq, Repr

def Shift.other : Shift → ℕ → ℕ
  | .plus, p => p + 2
  | .minus, p => p - 2

def Shift.offset : Shift → ℕ
  | .plus => 0
  | .minus => 2

/-- The finite convention allows squares. Roughness uses the prime p as its reference. -/
def Good (s : Shift) (rough : Bool) (p : ℕ) : Prop :=
  p.Prime ∧ P2 (s.other p) ∧ (rough = true → ∀ q, q.Prime → q ∣ s.other p → p < q^10)

def Twin (a : ℕ) := a.Prime ∧ (a+2).Prime

theorem Twin.good {a : ℕ} (h : Twin a) (s : Shift) (r : Bool) : Good s r (a+s.offset) := by
  have ha := h.1.two_le
  have hpow : a^2 ≤ a^10 := Nat.pow_le_pow_right (by omega) (by decide)
  cases s with
  | plus =>
    refine ⟨h.1, Or.inl h.2, fun _ q hq hd => ?_⟩
    have e := ((Nat.dvd_prime h.2).mp hd).resolve_left hq.ne_one
    subst q
    exact lt_of_lt_of_le (by omega : a+0 < a+2)
      (Nat.le_self_pow (by decide : 10 ≠ 0) _)
  | minus =>
    simp only [Shift.offset, Good, Shift.other, Nat.add_sub_cancel]
    refine ⟨h.2, Or.inl h.1, fun _ q hq hd => ?_⟩
    have e := ((Nat.dvd_prime h.1).mp hd).resolve_left hq.ne_one
    subst q
    rcases eq_or_lt_of_le ha with e | e
    · subst a
      decide
    · nlinarith [Nat.zero_le ((a-3)^2)]

abbrev Cert := List (ℕ × ℕ)
abbrev Row := ℕ × Cert × Cert

def checked (x : Row) := BLS.blsCheck x.1 x.2.1 && BLS.blsCheck (x.1+2) x.2.2

theorem checked_sound {x : Row} (h : checked x = true) : Twin x.1 :=
  by
    simp only [checked, Bool.and_eq_true] at h
    exact ⟨BLS.blsCheck_sound h.1, BLS.blsCheck_sound h.2⟩

abbrev Gap := ℕ → ℕ → Bool

def Covered (gap : Gap) (lo hi : ℕ) : Prop :=
  ∀ n, lo ≤ n → n < hi → ∃ a b, a ≤ n ∧ n < b ∧ Twin a ∧ Twin b ∧ gap a b = true

theorem Covered.join {g : Gap} {a b c : ℕ} (u : Covered g a b) (v : Covered g b c) :
    Covered g a c := fun n hn hm => if h : n < b then u n hn h else v n (by omega) hm

def walk (g : Gap) (hi prev : ℕ) : List Row → Bool
  | [] => prev == hi
  | row :: tail => (prev < row.1 && g prev row.1 && checked row) && walk g hi row.1 tail

theorem walk_sound {g : Gap} {hi prev : ℕ} {xs : List Row} (hp : Twin prev)
    (h : walk g hi prev xs = true) : Covered g prev hi := by
  induction xs generalizing prev with
  | nil => simp [walk] at h; intro n; omega
  | cons x xs ih =>
    simp only [walk, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨_, hg⟩, hx⟩, ht⟩ := h
    have hq := checked_sound hx
    exact Covered.join (fun n hl hu => ⟨prev,x.1,hl,hu,hp,hq,hg⟩) (ih hq ht)

def parseCert (s : String) : Cert :=
  (s.splitOn ",").map fun v => match v.splitOn ":" with
    | [q,w] => (q.toNat?.getD 0, w.toNat?.getD 0)
    | _ => (0,0)

def parseRow (s : String) : Row := match s.splitOn " " with
  | [p,l,r] => (p.toNat?.getD 0, parseCert l, parseCert r)
  | _ => (0,[],[])

def segment (g : Gap) (lo hi : ℕ) (data : String) : Bool :=
  match (data.splitOn "|").map parseRow with
  | [] => false
  | x :: xs => (x.1 == lo && checked x) && walk g hi x.1 xs

theorem segment_sound {g : Gap} {lo hi : ℕ} {data : String}
    (h : segment g lo hi data = true) : Covered g lo hi := by
  unfold segment at h
  split at h
  · contradiction
  · simp only [Bool.and_eq_true, beq_iff_eq] at h
    obtain ⟨⟨rfl,hx⟩,ht⟩ := h
    exact walk_sound (checked_sound hx) ht

def ratioGap (d a b : ℕ) := decide (d*b ≤ (d+1)*a)
def logGap (a b : ℕ) := decide ((b-a)*6932*((b+2).log2+1) ≤ 10000*a)

end BC
