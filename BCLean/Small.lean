import BCLean.Chain

namespace BC

/-- A divisor 1 signals a prime companion; any other divisor supplies a factor pair. -/
def goodCheck (s : Shift) (rough : Bool) (p q : ℕ) : Bool :=
  let m := s.other p
  decide p.Prime && (if q = 1 then decide (m.Prime ∧ (rough = true → p < m^10))
    else decide (q.Prime ∧ (m/q).Prime ∧ m = q*(m/q) ∧
      (rough = true → p < q^10 ∧ p < (m/q)^10)))

theorem goodCheck_sound {s : Shift} {r : Bool} {p q : ℕ}
    (h : goodCheck s r p q = true) : Good s r p := by
  simp only [goodCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨hp,h⟩ := h
  split at h
  · obtain ⟨hm,hr⟩ := of_decide_eq_true h
    refine ⟨hp, Or.inl hm, fun t v hv hd => ?_⟩
    rw [((Nat.dvd_prime hm).mp hd).resolve_left hv.ne_one]
    exact hr t
  · obtain ⟨hq,hv,he,hr⟩ := of_decide_eq_true h
    refine ⟨hp, Or.inr ⟨_,_,hq,hv,he⟩, fun t k hk hd => ?_⟩
    rw [he] at hd
    rcases hk.dvd_mul.mp hd with hq' | hv'
    · rw [((Nat.dvd_prime hq).mp hq').resolve_left hk.ne_one]
      exact (hr t).1
    · rw [((Nat.dvd_prime hv).mp hv').resolve_left hk.ne_one]
      exact (hr t).2

abbrev BlockTest := ℕ → ℕ → ℕ → Bool
abbrev Block := ℕ × ℕ × ℕ

def scan (s : Shift) (r : Bool) (test : BlockTest) (stop lo : ℕ) : List Block → Bool
  | [] => lo == stop
  | (hi,p,q) :: xs =>
    (goodCheck s r p q && test lo hi p) && scan s r test stop hi xs

def small (s : Shift) (r : Bool) (test : BlockTest) (lo hi : ℕ) (data : String) :=
  let blocks := (data.splitOn "|").map fun row => match row.splitOn " " with
    | [u,p,q] => (u.toNat?.getD 0, p.toNat?.getD 0, q.toNat?.getD 0)
    | _ => (0,0,0)
  scan s r test hi lo blocks

def Found (s : Shift) (r : Bool) (window : ℕ → ℕ → Prop) (n : ℕ) :=
  ∃ p, Good s r p ∧ window n p

theorem scan_sound {s : Shift} {r : Bool} {test : BlockTest} {window : ℕ → ℕ → Prop}
    (valid : ∀ {l u p n}, test l u p = true → l ≤ n → n < u → window n p)
    {stop lo : ℕ} {xs : List Block} (h : scan s r test stop lo xs = true) :
    ∀ n, lo ≤ n → n < stop → Found s r window n := by
  induction xs generalizing lo with
  | nil => simp [scan] at h; intro n; omega
  | cons x xs ih =>
    obtain ⟨u,p,q⟩ := x
    simp only [scan, Bool.and_eq_true] at h
    intro n hl hu
    by_cases hh : n < u
    · exact ⟨p, goodCheck_sound h.1.1, valid h.1.2 hl hh⟩
    · exact ih h.2 n (by omega) hu

theorem small_sound {s : Shift} {r : Bool} {test : BlockTest} {window : ℕ → ℕ → Prop}
    {lo hi : ℕ} {data : String} (h : small s r test lo hi data = true)
    (valid : ∀ {l u p n}, test l u p = true → l ≤ n → n < u → window n p) :
    ∀ n, lo ≤ n → n < hi → Found s r window n :=
  scan_sound (test := test) (window := window) (fun h hl hu => valid h hl hu) h

def Ratio (d n p : ℕ) := n < p ∧ d*p ≤ (d+1)*n
def ratioBlock (d l u p : ℕ) := decide (u ≤ p ∧ d*p ≤ (d+1)*l)

theorem ratioBlock_sound {d l u p n : ℕ} (h : ratioBlock d l u p) (hl : l ≤ n)
    (hu : n < u) : Ratio d n p := by
  obtain ⟨ha,hb⟩ := of_decide_eq_true h
  exact ⟨by omega, hb.trans (Nat.mul_le_mul_left _ hl)⟩

theorem ratio_of_chain {d lo hi n : ℕ} (c : Covered (ratioGap d) lo hi) (s : Shift) (r : Bool)
    (hl : lo+s.offset ≤ n) (hu : n < hi+s.offset) : Found s r (Ratio d) n := by
  obtain ⟨a,b,ha,hb,_,ht,hg⟩ := c (n-s.offset) (by omega) (by omega)
  have he : n-s.offset+s.offset = n := by omega
  have hgap := of_decide_eq_true hg
  refine ⟨b+s.offset,ht.good s r,by omega,?_⟩
  calc
    d*(b+s.offset) = d*b+d*s.offset := Nat.mul_add ..
    _ ≤ (d+1)*a + (d+1)*s.offset := Nat.add_le_add hgap (Nat.mul_le_mul_right _ (by omega))
    _ = (d+1)*(a+s.offset) := (Nat.mul_add ..).symm
    _ ≤ (d+1)*n := Nat.mul_le_mul_left _ (by omega)

end BC
