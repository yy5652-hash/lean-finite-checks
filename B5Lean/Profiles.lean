import B5Lean.Search

namespace B5
namespace Thirteen

structure Profile where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  e : ℤ
  deriving DecidableEq

def sample (P : Coeff 13) : Profile := ⟨P 0, P 1, P 2, P 4, P 7⟩

def Profile.value (p : Profile) (g : ZMod 13) : ℤ :=
  match g.val with
  | 0 => p.a
  | 1 | 3 | 9 => p.b
  | 2 | 5 | 6 => p.c
  | 4 | 10 | 12 => p.d
  | _ => p.e

private def rep (g : ZMod 13) : ZMod 13 :=
  match g.val with
  | 0 => 0
  | 1 | 3 | 9 => 1
  | 2 | 5 | 6 => 2
  | 4 | 10 | 12 => 4
  | _ => 7

theorem value_sample {P : Coeff 13} (h : Fixed 3 P) (g : ZMod 13) :
    (sample P).value g = P g := by
  have hc : ∀ j : ZMod 13, ∃ i : Fin 3, 3^(i:ℕ) * rep j = j := by decide +kernel
  obtain ⟨i, hi⟩ := hc g
  calc
    _ = P (rep g) := by fin_cases g <;> rfl
    _ = _ := (Search.fixed_pow h i (rep g)).symm.trans (congrArg P hi)

private def sites : List (ZMod 13) := [0,1,2,3,4,5,6,7,8,9,10,11,12]

private def dot (p : Profile) (s : ZMod 13) : ℤ :=
  (sites.map fun g => p.value g * p.value (g+s)).sum

/-- Candidate values at the representatives 0,1,2,4,7. -/
def profiles : List Profile := [
  ⟨-9, 0, 0, 0, 0⟩,
  ⟨-6, -3, -1, 2, 1⟩,
  ⟨-6, -3, 2, 1, -1⟩,
  ⟨-6, -1, -3, 2, 1⟩,
  ⟨-6, -1, 1, 3, 2⟩,
  ⟨-6, -1, 2, 1, -3⟩,
  ⟨-6, 1, -3, -1, 2⟩,
  ⟨-6, 1, -1, -3, 2⟩,
  ⟨-6, 1, 3, 2, -1⟩,
  ⟨-6, 2, -1, 1, 3⟩,
  ⟨-6, 2, 1, -3, -1⟩,
  ⟨-6, 2, 1, -1, -3⟩,
  ⟨-6, 3, 2, -1, 1⟩,
  ⟨-3, -2, 4, 2, 0⟩,
  ⟨-3, 0, -2, 4, 2⟩,
  ⟨-3, 2, 0, -2, 4⟩,
  ⟨-3, 4, 2, 0, -2⟩,
  ⟨0, -3, -3, 3, 0⟩,
  ⟨0, -3, 0, -3, 3⟩,
  ⟨0, -3, 0, 3, 3⟩,
  ⟨0, -3, 3, -3, 0⟩,
  ⟨0, -3, 3, 0, -3⟩,
  ⟨0, -3, 3, 0, 3⟩,
  ⟨0, 0, -3, -3, 3⟩,
  ⟨0, 0, -3, 3, -3⟩,
  ⟨0, 0, 3, -3, 3⟩,
  ⟨0, 0, 3, 3, -3⟩,
  ⟨0, 3, -3, 0, -3⟩,
  ⟨0, 3, -3, 0, 3⟩,
  ⟨0, 3, -3, 3, 0⟩,
  ⟨0, 3, 0, -3, -3⟩,
  ⟨0, 3, 0, 3, -3⟩,
  ⟨0, 3, 3, -3, 0⟩,
  ⟨3, -4, -2, 0, 2⟩,
  ⟨3, -2, 0, 2, -4⟩,
  ⟨3, 0, 2, -4, -2⟩,
  ⟨3, 2, -4, -2, 0⟩,
  ⟨6, -3, -2, 1, -1⟩,
  ⟨6, -2, -1, 1, 3⟩,
  ⟨6, -2, -1, 3, 1⟩,
  ⟨6, -2, 1, -1, -3⟩,
  ⟨6, -1, -3, -2, 1⟩,
  ⟨6, -1, 1, 3, -2⟩,
  ⟨6, -1, 3, 1, -2⟩,
  ⟨6, 1, -2, -1, 3⟩,
  ⟨6, 1, -1, -3, -2⟩,
  ⟨6, 1, 3, -2, -1⟩,
  ⟨6, 3, -2, -1, 1⟩,
  ⟨6, 3, 1, -2, -1⟩,
  ⟨9, 0, 0, 0, 0⟩]




private theorem dot_eq (p : Profile) (s : ZMod 13) :
    corr p.value s = (sites.map fun g => p.value g * p.value (g+s)).sum := by
  have hu : sites.toFinset = Finset.univ := by decide +kernel
  unfold corr
  rw [← hu, List.sum_toFinset _ (by decide +kernel : sites.Nodup)]

private def longOrbits : List (Search.Orbit 13) := [(1,3),(2,3),(4,3),(7,3)]

private def accepts (a : ℤ) (e : ℤ) (_ : ℤ) : List ℤ → Bool
  | [v,u,t,s] =>
    let p : Profile := ⟨a,s,t,u,v⟩
    e != 0 || dot p 1 != 0 || dot p 2 != 0 || profiles.contains p
  | _ => false

private def exhaustive (a : ℤ) : Bool :=
  Search.walk (Search.choices 9) (accepts a) longOrbits (81-a^2) 0 []

set_option maxHeartbeats 0 in
private theorem certificate : [-9,-6,-3,0,3,6,9].all exhaustive := by decide +kernel

theorem classified (P : Coeff 13) (hf : Fixed 3 P) (hn : HasNorm P 81) :
    sample P ∈ profiles := by
  let os : List (Search.Orbit 13) := (0,1) :: longOrbits
  have hc : Search.covered 3 os := by decide +kernel
  have hE := hn.energy_eq
  rw [energy, Search.total hc hf (·^2)] at hE
  change 1 * P 0 ^ 2 + Search.moment P (·^2) longOrbits = 81 at hE
  rw [one_mul] at hE
  have hB (g : ZMod 13) : |P g| ≤ 9 := by
    have hsingle := Finset.single_le_sum (s := Finset.univ) (f := fun j => P j ^ 2)
      (fun j _ => sq_nonneg (P j)) (Finset.mem_univ g)
    change P g ^ 2 ≤ energy P at hsingle
    rw [hn.energy_eq] at hsingle
    rw [abs_le]
    constructor <;> nlinarith
  have ha : P 0 ∈ ([-9,-6,-3,0,3,6,9] : List ℤ) := by
    have h := abs_le.mp (hB 0)
    simp [Search.moment, longOrbits] at hE
    generalize hx : P 0 = x at h hE ⊢
    obtain ⟨_,_⟩ := h
    interval_cases x <;> norm_num at * <;> omega
  have hx := Search.walk_sound P (fun g => Search.mem_choices (hB g)) longOrbits
    (81-P 0^2) 0 [] (by omega) (List.all_eq_true.mp certificate (P 0) ha)
  have h₁ := hn 1
  have h₂ := hn 2
  have hfun : P = (sample P).value := funext fun g => (value_sample hf g).symm
  rw [hfun, dot_eq] at h₁ h₂
  change dot (sample P) 1 = 0 at h₁
  change dot (sample P) 2 = 0 at h₂
  have hz : 81 - P 0^2 - Search.moment P (·^2) longOrbits = 0 := by omega
  change accepts (P 0) _ _ [P 7, P 4, P 2, P 1] = true at hx
  rw [hz] at hx
  change ((0 : ℤ) != 0 || dot (sample P) 1 != 0 || dot (sample P) 2 != 0 || profiles.contains (sample P)) = true at hx
  simpa [h₁, h₂] using hx

end Thirteen
end B5
