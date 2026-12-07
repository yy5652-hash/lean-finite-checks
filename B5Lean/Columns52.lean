import B5Lean.Projection
import B5Lean.Profiles

namespace B5
namespace Columns52

abbrev cop : Nat.Coprime 4 13 := by decide
abbrev row (A : Coeff 52) := column cop A

def repr (i : ZMod 4) : ZMod 4 := if i = 3 then 1 else i

theorem shape {A : Coeff 52} (hf : Fixed 3 A) (i : ZMod 4) (j : ZMod 13) :
    row A i j = row A (repr i) j := by
  have hc : ∀ r : ZMod 4, ∃ d : Fin 12,
      (3:ZMod 4)^(d:ℕ) * repr r = r ∧ (3:ZMod 13)^(d:ℕ) = 1 := by decide +kernel
  obtain ⟨d,hq,hm⟩ := hc i
  have h := column_pow cop hf d (repr i) j
  simpa only [hq, hm, one_mul] using h

theorem row_fixed {A : Coeff 52} (hf : Fixed 3 A) (i : ZMod 4) : Fixed 3 (row A i) := by
  intro j
  have h := column_pow cop hf 4 i j
  simpa only [show (3:ZMod 4)^4 = 1 by decide, show (3:ZMod 13)^4 = 3 by decide, one_mul] using h

private def sites : List (ZMod 4) := [0,1,2,3]

private theorem sum_sites (F : Coeff 4) : ∑ i, F i = (sites.map F).sum := by
  rw [← show sites.toFinset = Finset.univ by decide +kernel, List.sum_toFinset _ (by decide : sites.Nodup)]

def plus (A : Coeff 52) (j : ZMod 13) : ℤ := (1) * row A 0 j + (2) * row A 1 j + (1) * row A 2 j

private def plusMask (i : ZMod 4) : ℤ :=
  match i.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | _ => 1

theorem plus_norm {A : Coeff 52} (hf : Fixed 3 A) (hn : HasNorm A 81) : HasNorm (plus A) 81 := by
  apply projected_norm cop hn plusMask (fun i => plusMask (-i)) _ (by decide)
  · intro j
    change (∑ i, plusMask (-i) * row A i j) = _
    rw [sum_sites]
    simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    simp only [shape hf 0 j, shape hf 1 j, shape hf 2 j, shape hf 3 j]
    change (1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 2 j + ((1) * row A 1 j + 0))) = _
    unfold plus
    ring
  intro i j
  change (∑ c, plusMask c * row A (i+c) j) = _
  rw [sum_sites]
  simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  have hshape (c : ZMod 4) := shape hf (i+c) j
  simp only [hshape 0, hshape 1, hshape 2, hshape 3]
  fin_cases i
  · change (1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 2 j + ((1) * row A 1 j + 0))) = (1) * ((1) * row A 0 j + (2) * row A 1 j + (1) * row A 2 j)
    ring
  · change (1) * row A 1 j + ((1) * row A 2 j + ((1) * row A 1 j + ((1) * row A 0 j + 0))) = (1) * ((1) * row A 0 j + (2) * row A 1 j + (1) * row A 2 j)
    ring
  · change (1) * row A 2 j + ((1) * row A 1 j + ((1) * row A 0 j + ((1) * row A 1 j + 0))) = (1) * ((1) * row A 0 j + (2) * row A 1 j + (1) * row A 2 j)
    ring
  · change (1) * row A 1 j + ((1) * row A 0 j + ((1) * row A 1 j + ((1) * row A 2 j + 0))) = (1) * ((1) * row A 0 j + (2) * row A 1 j + (1) * row A 2 j)
    ring

theorem plus_fixed {A : Coeff 52} (hf : Fixed 3 A) : Fixed 3 (plus A) := by
  intro j
  simp only [plus, row_fixed hf _ j]

def alt (A : Coeff 52) (j : ZMod 13) : ℤ := (1) * row A 0 j + (-2) * row A 1 j + (1) * row A 2 j

private def altMask (i : ZMod 4) : ℤ :=
  match i.val with
  | 0 => 1
  | 1 => -1
  | 2 => 1
  | _ => -1

theorem alt_norm {A : Coeff 52} (hf : Fixed 3 A) (hn : HasNorm A 81) : HasNorm (alt A) 81 := by
  apply projected_norm cop hn altMask (fun i => altMask (-i)) _ (by decide)
  · intro j
    change (∑ i, altMask (-i) * row A i j) = _
    rw [sum_sites]
    simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    simp only [shape hf 0 j, shape hf 1 j, shape hf 2 j, shape hf 3 j]
    change (1) * row A 0 j + ((-1) * row A 1 j + ((1) * row A 2 j + ((-1) * row A 1 j + 0))) = _
    unfold alt
    ring
  intro i j
  change (∑ c, altMask c * row A (i+c) j) = _
  rw [sum_sites]
  simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  have hshape (c : ZMod 4) := shape hf (i+c) j
  simp only [hshape 0, hshape 1, hshape 2, hshape 3]
  fin_cases i
  · change (1) * row A 0 j + ((-1) * row A 1 j + ((1) * row A 2 j + ((-1) * row A 1 j + 0))) = (1) * ((1) * row A 0 j + (-2) * row A 1 j + (1) * row A 2 j)
    ring
  · change (1) * row A 1 j + ((-1) * row A 2 j + ((1) * row A 1 j + ((-1) * row A 0 j + 0))) = (-1) * ((1) * row A 0 j + (-2) * row A 1 j + (1) * row A 2 j)
    ring
  · change (1) * row A 2 j + ((-1) * row A 1 j + ((1) * row A 0 j + ((-1) * row A 1 j + 0))) = (1) * ((1) * row A 0 j + (-2) * row A 1 j + (1) * row A 2 j)
    ring
  · change (1) * row A 1 j + ((-1) * row A 0 j + ((1) * row A 1 j + ((-1) * row A 2 j + 0))) = (-1) * ((1) * row A 0 j + (-2) * row A 1 j + (1) * row A 2 j)
    ring

theorem alt_fixed {A : Coeff 52} (hf : Fixed 3 A) : Fixed 3 (alt A) := by
  intro j
  simp only [alt, row_fixed hf _ j]

def realPart (A : Coeff 52) (j : ZMod 13) : ℤ := (1) * row A 0 j + (-1) * row A 2 j

private def realPartMask (i : ZMod 4) : ℤ :=
  match i.val with
  | 0 => 1
  | 1 => 0
  | 2 => -1
  | _ => 0

theorem realPart_norm {A : Coeff 52} (hf : Fixed 3 A) (hn : HasNorm A 81) : HasNorm (realPart A) 81 := by
  apply projected_norm cop hn realPartMask (fun i => realPartMask (-i)) _ (by decide)
  · intro j
    change (∑ i, realPartMask (-i) * row A i j) = _
    rw [sum_sites]
    simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    simp only [shape hf 0 j, shape hf 1 j, shape hf 2 j, shape hf 3 j]
    change (1) * row A 0 j + ((0) * row A 1 j + ((-1) * row A 2 j + ((0) * row A 1 j + 0))) = _
    unfold realPart
    ring
  intro i j
  change (∑ c, realPartMask c * row A (i+c) j) = _
  rw [sum_sites]
  simp only [sites, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  have hshape (c : ZMod 4) := shape hf (i+c) j
  simp only [hshape 0, hshape 1, hshape 2, hshape 3]
  fin_cases i
  · change (1) * row A 0 j + ((0) * row A 1 j + ((-1) * row A 2 j + ((0) * row A 1 j + 0))) = (1) * ((1) * row A 0 j + (-1) * row A 2 j)
    ring
  · change (1) * row A 1 j + ((0) * row A 2 j + ((-1) * row A 1 j + ((0) * row A 0 j + 0))) = (0) * ((1) * row A 0 j + (-1) * row A 2 j)
    ring
  · change (1) * row A 2 j + ((0) * row A 1 j + ((-1) * row A 0 j + ((0) * row A 1 j + 0))) = (-1) * ((1) * row A 0 j + (-1) * row A 2 j)
    ring
  · change (1) * row A 1 j + ((0) * row A 0 j + ((-1) * row A 1 j + ((0) * row A 2 j + 0))) = (0) * ((1) * row A 0 j + (-1) * row A 2 j)
    ring

theorem realPart_fixed {A : Coeff 52} (hf : Fixed 3 A) : Fixed 3 (realPart A) := by
  intro j
  simp only [realPart, row_fixed hf _ j]

end Columns52
end B5
