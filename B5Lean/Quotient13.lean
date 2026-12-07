import B5Lean.Projection

namespace B5
namespace Quotient13

abbrev cop : Nat.Coprime 3 13 := by decide

def proj (B : Coeff 39) (j : ZMod 13) := ∑ i, column cop B i j

theorem norm {B : Coeff 39} (hn : HasNorm B 100) : HasNorm (proj B) 100 := by
  apply projected_norm cop hn (fun _ => 1) (fun _ => 1) _ rfl
  · simp [proj, column]
  · intro i j
    simp only [one_mul]
    exact Equiv.sum_comp (Equiv.addLeft i) (fun c => column cop B c j)

theorem fixed {B : Coeff 39} (hf : Fixed 5 B) : Fixed 5 (proj B) := by
  let E := (ZMod.chineseRemainder cop).symm
  have eq (i : ZMod 3) (j : ZMod 13) : column cop B (5*i) (5*j) = column cop B i j := by
    change B (E ((5:ZMod 3 × ZMod 13)*(i,j))) = _
    rw [map_mul, map_ofNat]
    exact hf _
  intro j
  let e : ZMod 3 ≃ ZMod 3 := Equiv.neg _
  have he (i : ZMod 3) : e i = 5*i := (by decide : ∀ i : ZMod 3, -i = 5*i) i
  unfold proj
  rw [← e.sum_comp (fun i => column cop B i (5*j))]
  simp only [he, eq]

theorem augmentation (B : Coeff 39) : aug (proj B) = aug B := by
  unfold proj aug
  rw [Finset.sum_comm]
  have h := (ZMod.chineseRemainder cop).symm.toEquiv.sum_comp B
  rw [Fintype.sum_prod_type] at h
  exact h

private def rep : Fin 4 → ZMod 13 := ![0,1,2,4]

private def idx (g : ZMod 13) : Fin 4 :=
  match g.val with
  | 0 => 0
  | 1 | 5 | 8 | 12 => 1
  | 2 | 3 | 10 | 11 => 2
  | _ => 3

private def modCorr {m : ℕ} [NeZero m] (v : Fin 4 → ZMod m) (s : ZMod 13) : ZMod m :=
  ∑ g, v (idx g) * v (idx (g+s))

private def Check (m : ℕ) [NeZero m] : Prop := ∀ a b c d : ZMod m,
  let v := ![a,b,c,d]
  (∀ s, modCorr v s = 0) → ∀ i, v i = 0

private theorem zero_mod {m : ℕ} [NeZero m] (hcheck : Check m) (hm : (100:ZMod m) = 0)
    {P : Coeff 13} (hf : Fixed 5 P) (hn : HasNorm P 100) (g : ZMod 13) : P g % (m:ℤ) = 0 := by
  have reach : ∀ j : ZMod 13, ∃ k : Fin 4, 5^(k:ℕ)*rep (idx j) = j := by decide +kernel
  let v : Fin 4 → ZMod m := fun r => P (rep r)
  have val (j) : v (idx j) = (P j : ZMod m) := by
    obtain ⟨k,hk⟩ := reach j
    exact congrArg (fun x : ℤ => (x : ZMod m))
      ((Search.fixed_pow hf k (rep (idx j))).symm.trans (congrArg P hk))
  have hc (s) : modCorr v s = 0 := by
    simp only [modCorr, val, ← Int.cast_mul, ← Int.cast_sum]
    change ((corr P s : ℤ) : ZMod m) = 0
    rw [hn]
    split <;> simp [hm]
  have hv : ![v 0,v 1,v 2,v 3] = v := by funext r; fin_cases r <;> rfl
  have hh := hcheck (v 0) (v 1) (v 2) (v 3)
  dsimp only at hh
  rw [hv] at hh
  have z : (P g : ZMod m) = 0 := (val g).symm.trans (hh hc (idx g))
  simpa using (ZMod.intCast_eq_intCast_iff' (P g) 0 m).mp (by simpa using z)

set_option maxHeartbeats 0 in
private theorem check2 : Check 2 := by unfold Check; decide +kernel
set_option maxHeartbeats 0 in
private theorem check5 : Check 5 := by unfold Check; decide +kernel

theorem spike {B : Coeff 39} (hf : Fixed 5 B) (hn : HasNorm B 100) (ha : aug B = 10) :
    ∀ j, proj B j = if j = 0 then 10 else 0 := by
  let P := proj B
  have hP := norm hn
  have hF := fixed hf
  have hs (j) := zero_mod check2 (by decide) hF hP j
  have ht (j) := zero_mod check5 (by decide) hF hP j
  have he := hP.energy_eq
  let os : List (Search.Orbit 13) := [(0,1),(1,4),(2,4),(4,4)]
  rw [energy, Search.total (os := os) (by decide +kernel) hF (·^2)] at he
  change 1*P 0^2 + (4*P 1^2 + (4*P 2^2 + (4*P 4^2 + 0))) = 100 at he
  have small (j) (h : P j ^ 2 ≤ 25) : P j = 0 := by
    have m2 : P j % 2 = 0 := hs j
    have m5 : P j % 5 = 0 := ht j
    have b : -5 ≤ P j ∧ P j ≤ 5 := by constructor <;> nlinarith
    omega
  have h1 := small 1 (by nlinarith [sq_nonneg (P 0), sq_nonneg (P 2), sq_nonneg (P 4)])
  have h2 := small 2 (by nlinarith [sq_nonneg (P 0), sq_nonneg (P 1), sq_nonneg (P 4)])
  have h4 := small 4 (by nlinarith [sq_nonneg (P 0), sq_nonneg (P 1), sq_nonneg (P 2)])
  have haug := (augmentation B).trans ha
  change (∑ g, id (proj B g)) = 10 at haug
  rw [Search.total (os := os) (by decide +kernel) hF id] at haug
  change 1*P 0 + (4*P 1 + (4*P 2 + (4*P 4 + 0))) = 10 at haug
  have h0 : P 0 = 10 := by omega
  have reach : ∀ j : ZMod 13, ∃ k : Fin 4, 5^(k:ℕ)*rep (idx j) = j := by decide +kernel
  intro j
  obtain ⟨k,hk⟩ := reach j
  have hj := (congrArg P hk).symm.trans (Search.fixed_pow hF k _)
  change P j = _
  rw [hj]
  fin_cases j <;> first | exact h0 | exact h1 | exact h2 | exact h4

end Quotient13
end B5
