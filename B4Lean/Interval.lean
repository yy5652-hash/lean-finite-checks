import B4Numeric
import Mathlib.Tactic
import Mathlib.Analysis.Real.Sqrt

namespace B4

noncomputable def val (i : ℤ) : ℝ := (i : ℝ) / 4194304
namespace I
def Mem (a : I) (x : ℝ) : Prop := val a.lo ≤ x ∧ x ≤ val a.hi

theorem val_le {a b : ℤ} : val a ≤ val b ↔ a ≤ b := by simp [val, div_le_div_iff_of_pos_right (by norm_num : (0:ℝ)<4194304)]
theorem val_lt {a b : ℤ} : val a < val b ↔ a < b := by simp [val, div_lt_div_iff_of_pos_right (by norm_num : (0:ℝ)<4194304)]
@[simp] theorem val_neg (a : ℤ) : val (-a) = -val a := by simp [val,neg_div]
@[simp] theorem val_add (a b : ℤ) : val (a+b) = val a + val b := by push_cast [val]; ring
@[simp] theorem val_min (a b : ℤ) : val (min a b) = min (val a) (val b) :=
  (fun h => h.map_min) (show Monotone val from fun _ _ h => val_le.mpr h) ..
@[simp] theorem val_max (a b : ℤ) : val (max a b) = max (val a) (val b) :=
  (fun h => h.map_max) (show Monotone val from fun _ _ h => val_le.mpr h) ..

theorem const_mem (n : ℤ) : (const n).Mem n := by simp [Mem,const,val]
theorem add_mem {a b : I} {x y : ℝ} (hx : a.Mem x) (hy : b.Mem y) :
    (add a b).Mem (x+y) := by simpa [Mem,add] using And.intro (add_le_add hx.1 hy.1) (add_le_add hx.2 hy.2)
theorem neg_mem {a : I} {x : ℝ} (hx : a.Mem x) : (neg a).Mem (-x) := by simpa [Mem,neg] using And.intro hx.2 hx.1
theorem meet_mem {a b : I} {x : ℝ} (ha : a.Mem x) (hb : b.Mem x) : (meet a b).Mem x := by
  simpa [Mem,meet] using And.intro (And.intro ha.1 hb.1) (And.intro ha.2 hb.2)
theorem min_mem {a b : I} {x y : ℝ} (hx : a.Mem x) (hy : b.Mem y) : (minI a b).Mem (min x y) := by
  simpa only [Mem,minI,val_min] using And.intro (min_le_min hx.1 hy.1) (min_le_min hx.2 hy.2)
theorem max_mem {a b : I} {x y : ℝ} (hx : a.Mem x) (hy : b.Mem y) : (maxI a b).Mem (max x y) := by
  simpa only [Mem,maxI,val_max] using And.intro (max_le_max hx.1 hy.1) (max_le_max hx.2 hy.2)

private theorem floor_le (a : ℤ) {b : ℤ} (hb : 0 < b) : ((a/b : ℤ) : ℝ) ≤ (a:ℝ)/b := by
  apply (le_div_iff₀ (by exact_mod_cast hb : (0:ℝ) < b)).mpr
  exact_mod_cast Int.ediv_mul_le a (ne_of_gt hb)
private theorem le_ceil (a : ℤ) {b : ℤ} (hb : 0 < b) : (a:ℝ)/b ≤ (up a b : ℤ) := by
  have h := floor_le (-a) hb
  simp only [Int.cast_neg,neg_div] at h
  simpa only [up,Int.cast_neg,le_neg] using h

theorem rat_mem (n : ℤ) {d : ℤ} (hd : 0 < d) : (rat n d).Mem ((n:ℝ)/d) := by
  have h := floor_le (n*scale) hd
  have h' := le_ceil (n*scale) hd
  simp only [Int.cast_mul,Int.cast_ofNat] at h h'
  constructor <;> simp only [rat,val,div_le_iff₀ (by norm_num : (0:ℝ)<4194304),
    le_div_iff₀ (by norm_num : (0:ℝ)<4194304)]
  · convert h using 1 <;> ring
  · convert h' using 1 <;> ring

private noncomputable def prodVal (z : ℤ) : ℝ := (z:ℝ)/(4194304^2)
private theorem floor_prod (z : ℤ) : val (z/scale) ≤ prodVal z := by
  have h := floor_le z (by decide : (0:ℤ)<scale)
  simp [val,prodVal] at *; linarith
private theorem ceil_prod (z : ℤ) : prodVal z ≤ val (up z scale) := by
  have h := le_ceil z (by decide : (0:ℤ)<scale)
  simp [val,prodVal] at *; linarith
private theorem prod_pair (a b : ℤ) : prodVal (a*b) = val a * val b := by push_cast [prodVal,val]; ring
private theorem prod_mono : Monotone prodVal := by intro a b h; exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)

private theorem linear_limits {l x u y : ℝ} (hl : l ≤ x) (hu : x ≤ u) :
    min (l*y) (u*y) ≤ x*y ∧ x*y ≤ max (l*y) (u*y) := by
  rcases le_total 0 y with h|h
  · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_right hl h), le_max_of_le_right (mul_le_mul_of_nonneg_right hu h)⟩
  · exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_right hu h), le_max_of_le_left (mul_le_mul_of_nonpos_right hl h)⟩

theorem mul_mem {a b : I} {x y : ℝ} (hx : a.Mem x) (hy : b.Mem y) : (mul a b).Mem (x*y) := by
  have h := linear_limits (y:=y) hx.1 hx.2
  have l := linear_limits (y:=val a.lo) hy.1 hy.2
  have u := linear_limits (y:=val a.hi) hy.1 hy.2
  simp only [mul_comm _ (val a.lo)] at l
  simp only [mul_comm _ (val a.hi)] at u
  constructor
  · apply (floor_prod _).trans
    simpa only [prod_mono.map_min,prod_pair] using (min_le_min l.1 u.1).trans h.1
  · apply le_trans _ (ceil_prod _)
    simpa only [prod_mono.map_max,prod_pair] using h.2.trans (max_le_max l.2 u.2)

theorem sq_mem {a : I} {x : ℝ} (hx : a.Mem x) : (sq a).Mem (x^2) := by
  have h₁ : max 0 (max (val a.lo) (-val a.hi)) ≤ |x| :=
    max_le (abs_nonneg _) (max_le (hx.1.trans (le_abs_self _)) ((neg_le_neg hx.2).trans (neg_le_abs _)))
  have h₂ : |x| ≤ max (-val a.lo) (val a.hi) :=
    abs_le.mpr ⟨by simpa using (neg_le_neg (le_max_left (-val a.lo) (val a.hi))).trans (by simpa using hx.1),
      hx.2.trans (le_max_right _ _)⟩
  constructor
  · apply (floor_prod _).trans
    rw [prod_pair,val_max,val_max,val_neg]
    rw [← pow_two]; simpa [val,sq_abs] using pow_le_pow_left₀ (le_max_left 0 _) h₁ 2
  · apply le_trans _ (ceil_prod _)
    rw [prod_pair,val_max,val_neg]
    simpa [sq_abs,pow_two] using pow_le_pow_left₀ (abs_nonneg _) h₂ 2

theorem inv_mem {a : I} {x : ℝ} (hx : a.Mem x) (h : 0 < a.lo) : (inv a).Mem x⁻¹ := by
  have hl : 0 < val a.lo := by simpa [val] using (val_lt.mpr h : val 0 < _)
  have hh := hl.trans_le (hx.1.trans hx.2)
  have hp : 0 < a.hi := val_lt.mp (by simpa [val] using hh : val 0 < _)
  have low := floor_le (scale*scale) hp
  have high := le_ceil (scale*scale) h
  constructor
  · apply le_trans _ (inv_anti₀ (hl.trans_le hx.1) hx.2)
    simp [inv,val,div_eq_mul_inv] at *; linarith
  · apply le_trans (inv_anti₀ hl hx.1)
    simp [inv,val,div_eq_mul_inv] at *; linarith

end I
end B4
