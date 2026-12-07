import BCLean.B2Finite

namespace BC

/-- Every admissible companion has one or two entries in its list of prime factors. -/
private theorem p2_length {m : ℕ} (h : P2 m) :
    m.primeFactorsList.length = 1 ∨ m.primeFactorsList.length = 2 := by
  rcases h with hp | ⟨q,r,hq,hr,rfl⟩
  · simp [Nat.primeFactorsList_prime hp]
  · right
    simpa [Nat.primeFactorsList_prime hq,Nat.primeFactorsList_prime hr] using
      (Nat.perm_primeFactorsList_mul hq.ne_zero hr.ne_zero).length_eq

private def possible (s : Shift) (r : Bool) (p : ℕ) : Bool :=
  let fs := (s.other p).primeFactorsList
  decide p.Prime && decide (fs.length = 1 ∨ fs.length = 2) &&
    (!r || fs.all (fun q => decide (p < q^10)))

private theorem possible_of_good {s : Shift} {r : Bool} {p : ℕ} (h : Good s r p) :
    possible s r p = true := by
  simp only [possible, Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, List.all_eq_true]
  refine ⟨⟨h.1,p2_length h.2.1⟩,?_⟩
  cases r with
  | false => exact Or.inl rfl
  | true => exact Or.inr (fun q hq => h.2.2 rfl q (Nat.prime_of_mem_primeFactorsList hq)
      (Nat.dvd_of_mem_primeFactorsList hq))

private def emptyRatio (s : Shift) (r : Bool) (d n : ℕ) :=
  (List.range (n/d)).all (fun i => !(possible s r (n+1+i)))

private theorem emptyRatio_sound {s : Shift} {r : Bool} {d n : ℕ} (hd : 0 < d)
    (h : emptyRatio s r d n = true) : ¬ Found s r (Ratio d) n := by
  rintro ⟨p,hp,hl,hu⟩
  have hg : d*(p-n) ≤ n := by
    rw [Nat.mul_sub, Nat.sub_le_iff_le_add]
    simpa [Nat.add_mul, Nat.add_comm] using hu
  have hdiv := (Nat.le_div_iff_mul_le hd).mpr (by simpa [Nat.mul_comm] using hg)
  have hi : p-(n+1) < n/d := by omega
  have hh := List.all_eq_true.mp h _ (List.mem_range.mpr hi)
  have he : n+1+(p-(n+1)) = p := by omega
  simp [he,possible_of_good hp] at hh

theorem b1_last_exception (s : Shift) : ¬ Found s false (Ratio 100) 5583 := by
  apply emptyRatio_sound (by decide)
  cases s <;> native_decide

theorem b2_ratio_last_exception (s : Shift) (r : Bool) :
    ¬ Found s r (Ratio 1000) (ratioStart s r - 1) := by
  apply emptyRatio_sound (by decide)
  cases s <;> cases r <;> native_decide

theorem back_exceptions (s : Shift) {n p : ℕ} (hn : n < backStart s) (hp : p ≤ n) :
    ¬ Good s false p := by
  intro h
  have hprime := h.1
  have htwo := hprime.two_le
  cases s <;> simp [backStart] at hn
  · omega
  · have hlen := p2_length h.2.1
    have hh : p = 2 ∨ p = 3 ∨ p = 4 := by omega
    rcases hh with rfl | rfl | rfl
    · simp [Shift.other] at hlen
    · simp [Shift.other] at hlen
    · exact (by decide : ¬ Nat.Prime 4) hprime

end BC
