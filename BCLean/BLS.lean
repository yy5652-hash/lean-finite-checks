module

public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic

@[expose] public section

namespace BC.BLS

/-- The order conditions for the prime divisor q of the known part of N − 1. -/
def Witness (N q w : ℕ) : Prop :=
  w ^ (N - 1) ≡ 1 [MOD N] ∧ ((w ^ ((N - 1) / q)) - 1).Coprime N

private theorem cast_pow_one {a e p : ℕ} :
    (a : ZMod p) ^ e = 1 ↔ a ^ e ≡ 1 [MOD p] := by
  rw [← Nat.cast_pow, ← Nat.cast_one, ZMod.natCast_eq_natCast_iff]

/-- Pocklington's order argument, for any known divisor F and arbitrary prime witnesses. -/
theorem pocklington {N F : ℕ} (hN : 1 < N) (hF : F ∣ N - 1)
    (wits : ∀ q : ℕ, q.Prime → q ∣ F → ∃ w, Witness N q w)
    {p : ℕ} (hp : p.Prime) (hpN : p ∣ N) : F ∣ p - 1 := by
  let : Fact p.Prime := ⟨hp⟩
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).2
  intro q k hq hqk
  cases k with
  | zero => simp
  | succ k =>
    obtain ⟨w, hw, hg⟩ := wits q hq ((dvd_pow_self q (by omega : k + 1 ≠ 0)).trans hqk)
    have hall := cast_pow_one.mpr (hw.of_dvd hpN)
    have hnz : (w : ZMod p) ≠ 0 := by
      intro h
      simp [h, zero_pow (by omega : N - 1 ≠ 0)] at hall
    let d := orderOf (w : ZMod p)
    obtain ⟨r, hr⟩ : d ∣ N - 1 := orderOf_dvd_of_pow_eq_one hall
    have hqr : ¬ q ∣ r := by
      rintro ⟨s, rfl⟩
      have hdiv : (N - 1) / q = d * s := by
        rw [hr, mul_left_comm d q s, Nat.mul_div_cancel_left _ hq.pos]
      have he : d ∣ (N - 1) / q := hdiv ▸ dvd_mul_right _ _
      have hmod := cast_pow_one.mp (orderOf_dvd_iff_pow_eq_one.mp he)
      exact hp.ne_one (Nat.eq_one_of_dvd_coprimes hg hmod.symm.dvd' hpN)
    have hpow : q ^ (k + 1) ∣ d * r := hr ▸ hqk.trans hF
    exact (((hq.coprime_iff_not_dvd.mpr hqr).pow_left _).dvd_mul_right.mp hpow).trans
      (ZMod.orderOf_dvd_card_sub_one hnz)

/-- The integer discriminant is negative or is a nonsquare. The addition form avoids
truncated subtraction. -/
def NonSquareDisc (c₁ c₂ : ℕ) : Prop :=
  ∀ t : ℕ, c₁ ^ 2 ≠ 4 * c₂ + t ^ 2

/-- For a composite, take one prime factor. The complementary factor is also 1 mod F
because their product is 1 mod F. The cube bound forces the two base-F digits. -/
theorem cube_root_step {N F : ℕ} (hN : 1 < N) (hf : 1 < F) (hF : F ∣ N - 1)
    (hcube : N ≤ F ^ 3)
    (factors : ∀ p : ℕ, p.Prime → p ∣ N → F ∣ p - 1)
    (test : N < F ^ 2 ∨ ∃ c₁ c₂ : ℕ, c₁ < F ∧
      N = c₂ * F ^ 2 + c₁ * F + 1 ∧ NonSquareDisc c₁ c₂) : N.Prime := by
  by_contra hn
  let p := N.minFac
  have hp : p.Prime := Nat.minFac_prime (by omega)
  obtain ⟨b, hb⟩ : p ∣ N := Nat.minFac_dvd _
  have hb1 : 1 < b := by
    rcases b with _ | _ | b
    · simp_all
    · simp_all
    · omega
  have hp1 := hp.one_lt
  have hpF := factors p hp (Nat.minFac_dvd _)
  have hpmod := ((Nat.modEq_iff_dvd' hp.one_le).mpr hpF).symm
  have hbmod : b ≡ 1 [MOD F] := by
    have h := hpmod.mul_right b
    rw [← hb, one_mul] at h
    exact h.symm.trans ((Nat.modEq_iff_dvd' (by omega)).mpr hF).symm
  obtain ⟨u, hu⟩ := hpF
  obtain ⟨v, hv⟩ := hbmod.symm.dvd'
  have hpu : p = F * u + 1 := by omega
  have hbv : b = F * v + 1 := by omega
  have hu1 : 1 ≤ u := by by_contra! h; interval_cases u; simp_all
  have hv1 : 1 ≤ v := by by_contra! h; interval_cases v; simp_all
  have hex : N = (u*v) * F^2 + (u+v)*F + 1 := by rw [hb, hpu, hbv]; ring
  have huv : u*v < F := by
    by_contra! h
    nlinarith only [hex, hcube, Nat.mul_le_mul_right (F^2) h, Nat.zero_le ((u+v)*F)]
  have hsum : u+v < F := by
    have hle : u+v ≤ u*v+1 := by
      obtain ⟨a, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : u ≠ 0)
      obtain ⟨b, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : v ≠ 0)
      nlinarith [Nat.zero_le (a*b)]
    by_contra! h
    have hprod : u*v+1 = F := by omega
    have hsum' : u+v = F := by omega
    rw [hsum'] at hex
    nlinarith only [hex, hcube, congrArg (· * F^2) hprod]
  rcases test with hs | ⟨c₁, c₂, h₁, he, hd⟩
  · have : 1 ≤ u * v := Nat.mul_pos hu1 hv1
    nlinarith only [hex, hs, Nat.mul_le_mul_right (F^2) this, Nat.zero_le ((u+v)*F)]
  · have hdigits : c₁ + F*c₂ = (u+v) + F*(u*v) := by
      apply Nat.eq_of_mul_eq_mul_left (n := F) (by omega)
      nlinarith only [hex, he]
    have he₁ := congrArg (· % F) hdigits
    simp [Nat.mod_eq_of_lt h₁, Nat.mod_eq_of_lt hsum] at he₁
    have he₂ : c₂ = u*v := by
      rw [he₁] at hdigits
      exact Nat.eq_of_mul_eq_mul_left (by omega) (Nat.add_left_cancel hdigits)
    rw [he₁, he₂] at hd
    rcases le_total u v with huv' | hvu'
    · apply hd (v-u)
      nlinarith only [Nat.sub_add_cancel huv', congrArg (fun x : ℕ => x^2) (Nat.sub_add_cancel huv'), congrArg (fun x : ℕ => u*x) (Nat.sub_add_cancel huv')]
    · apply hd (u-v)
      nlinarith only [Nat.sub_add_cancel hvu', congrArg (fun x : ℕ => x^2) (Nat.sub_add_cancel hvu'), congrArg (fun x : ℕ => v*x) (Nat.sub_add_cancel hvu')]

/-- Brillhart–Lehmer–Selfridge, cube-root N−1 test (paper, Lemma bls). -/
theorem bls_prime {N F : ℕ} (hN : 1 < N) (hf : 1 < F) (hF : F ∣ N - 1)
    (hcube : N ≤ F ^ 3)
    (wits : ∀ q : ℕ, q.Prime → q ∣ F → ∃ w, Witness N q w)
    (test : N < F ^ 2 ∨ ∃ c₁ c₂ : ℕ, c₁ < F ∧
      N = c₂ * F ^ 2 + c₁ * F + 1 ∧ NonSquareDisc c₁ c₂) : N.Prime :=
  cube_root_step hN hf hF hcube (fun _ => pocklington hN hF wits) test

/-- For prime q this extracts its entire power in m: the exponent of a prime
dividing positive m is at most log₂ m. -/
def part (m q : ℕ) := Nat.gcd m (q ^ (m.log2 + 1))

def knownPart (m : ℕ) (wits : List (ℕ × ℕ)) : ℕ :=
  (wits.map (fun qw => part m qw.1)).prod

def witnessCheck (N : ℕ) (qw : ℕ × ℕ) : Bool :=
  let (q,w) := qw
  decide (q.Prime ∧ q ∣ N-1 ∧ 1 < w ∧ w < N ∧
    Nat.powMod w (N-1) N = 1 ∧ (Nat.powMod w ((N-1)/q) N - 1).gcd N = 1)

private theorem prime_mem {m q : ℕ} (hq : q.Prime) {ws : List (ℕ × ℕ)}
    (hd : q ∣ knownPart m ws) (hw : ws.all (witnessCheck (m+1)) = true) :
    ∃ w, (q,w) ∈ ws := by
  induction ws with
  | nil => simp [knownPart, hq.not_dvd_one] at hd
  | cons a as ih =>
    obtain ⟨r,w⟩ := a
    simp only [knownPart, List.map_cons, List.prod_cons] at hd
    simp only [List.all_cons, Bool.and_eq_true] at hw
    rcases hq.dvd_mul.mp hd with hd | hd
    · have hr := (of_decide_eq_true hw.1).1
      have hrp : r.Prime := hr
      have he := ((Nat.dvd_prime hrp).mp (hq.dvd_of_dvd_pow
        (hd.trans (Nat.gcd_dvd_right _ _)))).resolve_left hq.ne_one
      exact ⟨w, by simp [he]⟩
    · obtain ⟨v, hv⟩ := ih hd hw.2
      exact ⟨v, List.mem_cons_of_mem _ hv⟩

private theorem witness_of_check {N q w : ℕ} (hN : 1 < N)
    (hc : witnessCheck N (q,w) = true) : Witness N q w := by
  obtain ⟨_, _, hw, _, ha, hg⟩ := of_decide_eq_true hc
  rw [Nat.powMod_def] at ha hg
  refine ⟨by simpa [Nat.ModEq, Nat.mod_eq_of_lt hN] using ha, ?_⟩
  by_contra h
  obtain ⟨r, hr, hd, hrN⟩ := Nat.Prime.not_coprime_iff_dvd.mp h
  have h1 : 1 ≤ w ^ ((N-1)/q) := Nat.one_le_pow _ _ (by omega)
  have hmod := ((Nat.modEq_iff_dvd' h1).mpr hd).symm
  have hrem := ((Nat.mod_modEq (w ^ ((N-1)/q)) N).of_dvd hrN).trans hmod
  exact hr.ne_one (Nat.eq_one_of_dvd_coprimes hg hrem.symm.dvd' hrN)

def discCheck (a b : ℕ) : Bool :=
  decide (a^2 < 4*b ∨ (a^2 - 4*b).sqrt ^ 2 ≠ a^2 - 4*b)

private theorem discCheck_sound {a b : ℕ} (h : discCheck a b) : NonSquareDisc a b := by
  intro t ht
  rcases of_decide_eq_true h with h | h
  · omega
  · rw [ht, Nat.add_sub_cancel_left, Nat.sqrt_eq'] at h
    exact h rfl

/-- BLS for the keys used by the paper's checker. Checking F ∣ N−1 also rejects
a repeated key, because each selected factor is the full primary part. -/
def blsCheck (N : ℕ) (wits : List (ℕ × ℕ)) : Bool :=
  let F := knownPart (N-1) wits
  let R := (N-1)/F
  decide (5 ≤ N ∧ N%2 = 1 ∧ 1 < F ∧ F ∣ N-1 ∧ N ≤ F^3) &&
    wits.all (witnessCheck N) &&
    (decide (N < F^2) || discCheck (R%F) (R/F))

theorem blsCheck_sound {N : ℕ} {wits : List (ℕ × ℕ)} :
    blsCheck N wits = true → N.Prime := by
  intro h
  simp only [blsCheck, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hN, _, hf, hF, hc⟩, hw⟩, ht⟩ := h
  let F := knownPart (N-1) wits
  let R := (N-1)/F
  apply bls_prime (F := F) (by omega) hf hF hc
  · intro q hq hqF
    have he : N-1+1 = N := by omega
    obtain ⟨w, hm⟩ := prime_mem hq hqF (by simpa only [he] using hw)
    exact ⟨w, witness_of_check (by omega) (List.all_eq_true.mp hw _ hm)⟩
  · rcases ht with hs | hd
    · exact Or.inl hs
    · refine Or.inr ⟨R%F, R/F, Nat.mod_lt _ (by omega), ?_, discCheck_sound hd⟩
      have h₁ : R*F = N-1 := Nat.div_mul_cancel hF
      have h₂ := Nat.div_add_mod R F
      nlinarith only [congrArg (· * F) h₂, h₁, Nat.sub_add_cancel (by omega : 1 ≤ N)]

end BC.BLS
