import B5Lean.Projection
import B5Lean.Profiles

namespace B5
namespace Columns65

abbrev cop : Nat.Coprime 5 13 := by decide
abbrev row (A : Coeff 65) := column cop A

def repr (i : ZMod 5) : ZMod 5 := if i = 0 then 0 else 1

theorem shape {A : Coeff 65} (hf : Fixed 3 A) (i : ZMod 5) (j : ZMod 13) :
    row A i j = row A (repr i) j := by
  have hc : ∀ r : ZMod 5, ∃ d : Fin 12,
      (3:ZMod 5)^(d:ℕ) * repr r = r ∧ (3:ZMod 13)^(d:ℕ) = 1 := by decide +kernel
  obtain ⟨d,hq,hm⟩ := hc i
  have h := column_pow cop hf d (repr i) j
  simpa only [hq, hm, one_mul] using h

theorem row_fixed {A : Coeff 65} (hf : Fixed 3 A) (i : ZMod 5) : Fixed 3 (row A i) := by
  intro j
  have h := column_pow cop hf 4 i j
  simpa only [show (3:ZMod 5)^4 = 1 by decide, show (3:ZMod 13)^4 = 3 by decide, one_mul] using h

private def sites : List (ZMod 5) := [0,1,2,3,4]

private theorem sum_sites (F : Coeff 5) : ∑ i, F i = (sites.map F).sum := by
  rw [← show sites.toFinset = Finset.univ by decide +kernel, List.sum_toFinset _ (by decide : sites.Nodup)]

def plus (A : Coeff 65) (j : ZMod 13) : ℤ := (1) * row A 0 j + (4) * row A 1 j

private def plusMask (i : ZMod 5) : ℤ :=
  match i.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | _ => 1

theorem plus_norm {A : Coeff 65} (hf : Fixed 3 A) (hn : HasNorm A 81) : HasNorm (plus A) 81 := by
  apply projected_norm cop hn plusMask (fun i => plusMask (-i)) _ (by decide)
  · intro j
    change (∑ i, plusMask (-i) * row A i j) = _
    rw [sum_sites]
    simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    simp only [shape hf 0 j, shape hf 1 j, shape hf 2 j, shape hf 3 j, shape hf 4 j]
    change (1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + 0)))) = _
    unfold plus
    ring
  intro i j
  change (∑ c, plusMask c * row A (i+c) j) = _
  rw [sum_sites]
  simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  have hshape (c : ZMod 5) := shape hf (i+c) j
  simp only [hshape 0, hshape 1, hshape 2, hshape 3, hshape 4]
  fin_cases i
  · change (1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + 0)))) = (1) * ((1) * row A 0 j + (4) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 0 j + 0)))) = (1) * ((1) * row A 0 j + (4) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 0 j + ((1) * row A 1 j + 0)))) = (1) * ((1) * row A 0 j + (4) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 1 j + 0)))) = (1) * ((1) * row A 0 j + (4) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 1 j + ((1) * row A 1 j + 0)))) = (1) * ((1) * row A 0 j + (4) * row A 1 j)
    ring

theorem plus_fixed {A : Coeff 65} (hf : Fixed 3 A) : Fixed 3 (plus A) := by
  intro j
  simp only [plus, row_fixed hf _ j]

def minus (A : Coeff 65) (j : ZMod 13) : ℤ := (1) * row A 0 j + (-1) * row A 1 j

private def minusMask (i : ZMod 5) : ℤ :=
  match i.val with
  | 0 => 1
  | 1 => -1
  | 2 => 0
  | 3 => 0
  | _ => 0

theorem minus_norm {A : Coeff 65} (hf : Fixed 3 A) (hn : HasNorm A 81) : HasNorm (minus A) 81 := by
  apply projected_norm cop hn minusMask (fun i => minusMask (-i)) _ (by decide)
  · intro j
    change (∑ i, minusMask (-i) * row A i j) = _
    rw [sum_sites]
    simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    simp only [shape hf 0 j, shape hf 1 j, shape hf 2 j, shape hf 3 j, shape hf 4 j]
    change (1) * row A 0 j + ((0) * row A 1 j + ((0) * row A 1 j + ((0) * row A 1 j + ((-1) * row A 1 j + 0)))) = _
    unfold minus
    ring
  intro i j
  change (∑ c, minusMask c * row A (i+c) j) = _
  rw [sum_sites]
  simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  have hshape (c : ZMod 5) := shape hf (i+c) j
  simp only [hshape 0, hshape 1, hshape 2, hshape 3, hshape 4]
  fin_cases i
  · change (1) * row A 0 j + ((-1) * row A 1 j + ((0) * row A 1 j + ((0) * row A 1 j + ((0) * row A 1 j + 0)))) = (1) * ((1) * row A 0 j + (-1) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((-1) * row A 1 j + ((0) * row A 1 j + ((0) * row A 1 j + ((0) * row A 0 j + 0)))) = (0) * ((1) * row A 0 j + (-1) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((-1) * row A 1 j + ((0) * row A 1 j + ((0) * row A 0 j + ((0) * row A 1 j + 0)))) = (0) * ((1) * row A 0 j + (-1) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((-1) * row A 1 j + ((0) * row A 0 j + ((0) * row A 1 j + ((0) * row A 1 j + 0)))) = (0) * ((1) * row A 0 j + (-1) * row A 1 j)
    ring
  · change (1) * row A 1 j + ((-1) * row A 0 j + ((0) * row A 1 j + ((0) * row A 1 j + ((0) * row A 1 j + 0)))) = (-1) * ((1) * row A 0 j + (-1) * row A 1 j)
    ring

theorem minus_fixed {A : Coeff 65} (hf : Fixed 3 A) : Fixed 3 (minus A) := by
  intro j
  simp only [minus, row_fixed hf _ j]

end Columns65
end B5
