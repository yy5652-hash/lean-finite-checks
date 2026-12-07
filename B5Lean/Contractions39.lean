import B5Lean.Quotient13
import B5Lean.Image39

namespace B5
namespace Contractions39

/-- Entries at 3,6,16,19,25. All other entries follow from the C3 and C13 projections. -/
structure Pattern where
  u : ℤ
  v : ℤ
  x : ℤ
  y : ℤ
  z : ℤ
  deriving DecidableEq, Repr

def Pattern.value (p : Pattern) (g : ZMod 39) : ℤ :=
  match g.val with
  | 0 => 2
  | 13 | 26 => 4
  | 3 | 15 | 24 | 36 => p.u
  | 2 | 10 | 11 | 16 => p.x
  | 23 | 28 | 29 | 37 => (-p.u-p.x)
  | 6 | 9 | 30 | 33 => p.v
  | 7 | 17 | 19 | 35 => p.y
  | 4 | 20 | 22 | 32 => (-p.v-p.y)
  | 12 | 18 | 21 | 27 => (2-p.u-p.v)
  | 1 | 5 | 8 | 25 => p.z
  | _ => (-(2-p.u-p.v)-p.z)

private def rep (g : ZMod 39) : ZMod 39 :=
  match g.val with
  | 0 => 0
  | 13 | 26 => 13
  | 3 | 15 | 24 | 36 => 3
  | 2 | 10 | 11 | 16 => 16
  | 23 | 28 | 29 | 37 => 29
  | 6 | 9 | 30 | 33 => 6
  | 7 | 17 | 19 | 35 => 19
  | 4 | 20 | 22 | 32 => 32
  | 12 | 18 | 21 | 27 => 12
  | 1 | 5 | 8 | 25 => 25
  | _ => 38

private def tripleCost (u v : ℤ) : ℤ := u^2 + v^2 + (u+v)^2

private def cost (p : Pattern) : ℤ :=
  tripleCost p.u p.x + tripleCost p.v p.y + tripleCost (2-p.u-p.v) p.z

def patterns : List Pattern := [
  ⟨2, 0, -2, 0, -2⟩,
  ⟨0, 0, 0, 2, -2⟩,
  ⟨-1, 1, 2, -1, -2⟩,
  ⟨1, 2, -1, -2, -1⟩,
  ⟨2, -1, 0, 2, -1⟩,
  ⟨0, 2, -2, 0, 0⟩,
  ⟨2, -1, -2, -1, 0⟩,
  ⟨-1, 1, -1, 0, 0⟩,
  ⟨0, 0, 0, -2, 0⟩,
  ⟨0, 2, 2, -2, 0⟩,
  ⟨1, 2, 0, 0, 2⟩,
  ⟨2, 0, 0, 0, 2⟩]

private def signed (i : Fin 9) : ℤ := (i.val:ℤ)-4

set_option maxHeartbeats 0 in
private theorem certificate : ∀ i j k l m : Fin 9,
    let p : Pattern := ⟨signed i,signed j,signed k,signed l,signed m⟩
    cost p = 16 → corr p.value 1 = 0 → corr p.value 2 = 0 → p ∈ patterns := by
  decide +kernel

private theorem signed_surj {x : ℤ} (h : |x| ≤ 4) : ∃ i : Fin 9, signed i = x := by
  have := abs_le.mp h
  exact ⟨⟨(x+4).toNat, by omega⟩, by change ((x+4).toNat : ℤ) - 4 = x; omega⟩

theorem classified (B : Coeff 39) (hb : Bounded 4 B) (hf : Fixed 5 B)
    (hn : HasNorm B 100) (ha : aug B = 10) (hc : Spike3 B 10) :
    ∃ p ∈ patterns, B = p.value := by
  let p : Pattern := ⟨B 3,B 6,B 16,B 19,B 25⟩
  have row := Image39.rowData hf hc
  have proj := Quotient13.spike hf hn ha
  have Psum (j : ZMod 13) : Quotient13.proj B j =
      column Quotient13.cop B 0 j + column Quotient13.cop B 1 j + column Quotient13.cop B 2 j := by
    let l : List (ZMod 3) := [0,1,2]
    unfold Quotient13.proj
    rw [← show l.toFinset = Finset.univ by decide, List.sum_toFinset _ (by decide : l.Nodup)]
    simp [l, add_assoc]
  have cv (r : ℕ) (i : ZMod 3) (j : ZMod 13) (hi : (r : ZMod 3) = i)
      (hj : (r : ZMod 13) = j) : column Quotient13.cop B i j = B r := by
    subst i j
    change B ((ZMod.chineseRemainder Quotient13.cop).symm (r : ZMod 3 × ZMod 13)) = _
    rw [map_natCast]
  have h0 := (Psum 0).symm.trans (proj 0)
  rw [cv 0 0 0 rfl rfl, cv 13 1 0 rfl rfl, cv 26 2 0 rfl rfl] at h0
  change B 0 + B 13 + B 26 = 10 at h0
  have h3 := (Psum 3).symm.trans (proj 3)
  rw [cv 3 0 3 rfl rfl, cv 16 1 3 rfl rfl, cv 29 2 3 rfl rfl] at h3
  change B 3 + B 16 + B 29 = 0 at h3
  have h6 := (Psum 6).symm.trans (proj 6)
  rw [cv 6 0 6 rfl rfl, cv 19 1 6 rfl rfl, cv 32 2 6 rfl rfl] at h6
  change B 6 + B 19 + B 32 = 0 at h6
  have h12 := (Psum 12).symm.trans (proj 12)
  rw [cv 12 0 12 rfl rfl, cv 25 1 12 rfl rfl, cv 38 2 12 rfl rfl] at h12
  change B 12 + B 25 + B 38 = 0 at h12
  have := abs_le.mp (hb 0)
  have := abs_le.mp (hb 13)
  have a : B 0 = 2 := by omega
  have z : B 13 = 4 := by omega
  have recovers : B = p.value := by
    funext g
    have reach : ∀ j : ZMod 39, ∃ k : Fin 4, 5^(k:ℕ)*rep j = j := by decide +kernel
    obtain ⟨k,hk⟩ := reach g
    calc
      _ = B (rep g) := (congrArg B hk).symm.trans (Search.fixed_pow hf k _)
      _ = _ := by
        fin_cases g <;> first | rfl | exact a | exact z |
          change B 12 = 2-B 3-B 6; omega |
          change B 29 = -B 3-B 16; omega |
          change B 32 = -B 6-B 19; omega |
          change B 38 = -(2-B 3-B 6)-B 25; omega
  have he := hn.energy_eq
  let os : List (Search.Orbit 39) := [(0,1),(13,2),(3,4),(16,4),(29,4),(6,4),(19,4),(32,4),(12,4),(25,4),(38,4)]
  rw [energy, Search.total (os := os) (by decide +kernel) hf (·^2), recovers] at he
  have costEq : cost p = 16 := by
    change 1*(2)^2 + (2*(4)^2 + (4*(p.u)^2 + (4*(p.x)^2 + (4*((-p.u-p.x))^2 + (4*(p.v)^2 + (4*(p.y)^2 + (4*((-p.v-p.y))^2 + (4*((2-p.u-p.v))^2 + (4*(p.z)^2 + (4*((-(2-p.u-p.v)-p.z))^2 + 0)))))))))) = 100 at he
    unfold cost tripleCost
    linarith only [he]
  have test (s : ZMod 39) (hs : s ≠ 0) : corr p.value s = 0 := by
    rw [← recovers, hn, ite_eq_right hs]
  obtain ⟨i,hi⟩ := signed_surj (hb 3)
  obtain ⟨j,hj⟩ := signed_surj (hb 6)
  obtain ⟨k,hk⟩ := signed_surj (hb 16)
  obtain ⟨l,hl⟩ := signed_surj (hb 19)
  obtain ⟨m,hm⟩ := signed_surj (hb 25)
  have check := certificate i j k l m
  dsimp only at check
  rw [hi,hj,hk,hl,hm] at check
  exact ⟨p, check costEq (test 1 (by decide)) (test 2 (by decide)), recovers⟩

end Contractions39
end B5
