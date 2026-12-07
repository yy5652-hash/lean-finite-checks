import B4Lean.Interval

namespace B4

/-- Enclosure over an arbitrary set of realizations. The realization and its real
coordinates occur only in types and proofs; evaluation computes integer endpoints. -/
structure Bound {Ω : Type} (f : Ω → ℝ) where
  i : I
  mem : ∀ z, i.Mem (f z)

namespace Bound
variable {Ω Γ : Type} {f g : Ω → ℝ}

@[macro_inline] def pull (a : Bound f) (j : Γ → Ω) : Bound (fun z => f (j z)) :=
  ⟨a.i, fun z => a.mem (j z)⟩
@[macro_inline] def num (n : ℤ) : Bound (fun _ : Ω => (n:ℝ)) := ⟨I.const n, fun _ => I.const_mem _⟩
@[macro_inline] def rat (n d : ℤ) (hd : 0 < d := by decide) : Bound (fun _ : Ω => (n:ℝ)/d) :=
  ⟨I.rat n d, fun _ => I.rat_mem _ hd⟩
@[macro_inline] def add (a : Bound f) (b : Bound g) : Bound (fun z => f z+g z) :=
  ⟨a.i.add b.i, fun z => I.add_mem (a.mem z) (b.mem z)⟩
@[macro_inline] def neg (a : Bound f) : Bound (fun z => -f z) :=
  ⟨a.i.neg, fun z => I.neg_mem (a.mem z)⟩
@[macro_inline] def sub (a : Bound f) (b : Bound g) : Bound (fun z => f z-g z) :=
  ⟨a.i.add b.i.neg, fun z => by simpa only [sub_eq_add_neg] using I.add_mem (a.mem z) (I.neg_mem (b.mem z))⟩
@[macro_inline] def mul (a : Bound f) (b : Bound g) : Bound (fun z => f z*g z) :=
  ⟨a.i.mul b.i, fun z => I.mul_mem (a.mem z) (b.mem z)⟩
@[macro_inline] def sq (a : Bound f) : Bound (fun z => (f z)^2) :=
  ⟨a.i.sq, fun z => I.sq_mem (a.mem z)⟩
@[macro_inline] def minB (a : Bound f) (b : Bound g) : Bound (fun z => min (f z) (g z)) :=
  ⟨a.i.minI b.i, fun z => I.min_mem (a.mem z) (b.mem z)⟩
@[macro_inline] def maxB (a : Bound f) (b : Bound g) : Bound (fun z => max (f z) (g z)) :=
  ⟨a.i.maxI b.i, fun z => I.max_mem (a.mem z) (b.mem z)⟩
@[macro_inline] def pos (a : Bound f) : Bound (fun z => max 0 (f z)) := maxB (num 0) a

/-- Intersect an enclosure with certified one-sided bounds. -/
@[macro_inline] def lower (a : Bound f) (b : Bound g) (h : ∀ z, g z ≤ f z) : Bound f :=
  ⟨⟨max a.i.lo b.i.lo,a.i.hi⟩, fun z => ⟨I.val_max .. ▸ max_le (a.mem z).1 ((b.mem z).1.trans (h z)), (a.mem z).2⟩⟩
@[macro_inline] def upper (a : Bound f) (b : Bound g) (h : ∀ z, f z ≤ g z) : Bound f :=
  ⟨⟨a.i.lo,min a.i.hi b.i.hi⟩, fun z => ⟨(a.mem z).1,I.val_min .. ▸ le_min (a.mem z).2 ((h z).trans (b.mem z).2)⟩⟩

@[macro_inline] def between (a : Bound f) (b : Bound g) {v : Ω → ℝ}
    (ha : ∀ z, f z ≤ v z) (hb : ∀ z, v z ≤ g z) : Bound v :=
  ⟨⟨a.i.lo,b.i.hi⟩,fun z => ⟨(a.mem z).1.trans (ha z),(hb z).trans (b.mem z).2⟩⟩

@[macro_inline] def div (a : Bound f) (b : Bound g) (hb : 0 < b.i.lo) : Bound (fun z => f z/g z) :=
  ⟨a.i.mul b.i.inv, fun z => by simpa only [div_eq_mul_inv] using I.mul_mem (a.mem z) (I.inv_mem (b.mem z) hb)⟩

/-- The reciprocal denominator is at least one in exact real arithmetic. -/
@[macro_inline] def divOne (a : Bound f) (b : Bound g) (hb : ∀ z, 1 ≤ g z) : Bound (fun z => f z/g z) :=
  div a (b.lower (num 1) (by simpa using hb)) (lt_max_of_lt_right (by change (0:ℤ)<4194304; decide))

private def rootLo (i : ℤ) : ℤ := (i*scale).toNat.sqrt
private def rootHi (i : ℤ) : ℤ :=
  let k := rootLo i
  if k*k = i*scale then k else k+1

private theorem root_endpoint (i : ℤ) :
    val (rootLo i) ≤ Real.sqrt (val i) ∧ Real.sqrt (val i) ≤ val (rootHi i) := by
  by_cases hi : i < 0
  · have h : i*scale < 0 := mul_neg_of_neg_of_pos hi (by decide)
    have hz : (i*scale).toNat = 0 := Int.toNat_eq_zero.mpr h.le
    simp [rootHi,rootLo,hz,val,Real.sqrt_eq_zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
      (by exact_mod_cast hi.le) (by norm_num) : (i:ℝ)/4194304 ≤ 0)]
    split <;> norm_num
  · have hi' : 0 ≤ i := le_of_not_gt hi
    have h : 0 ≤ i*scale := mul_nonneg hi' (by decide)
    have e : (((i*scale).toNat : ℕ) : ℤ) = i*scale := Int.toNat_of_nonneg h
    have l : rootLo i * rootLo i ≤ i*scale := by
      apply le_trans _ e.le
      unfold rootLo; exact_mod_cast Nat.sqrt_le (i*scale).toNat
    have u : i*scale < (rootLo i+1)*(rootLo i+1) := by
      apply lt_of_le_of_lt e.ge
      unfold rootLo; exact_mod_cast Nat.lt_succ_sqrt (i*scale).toNat
    have le' : (rootLo i : ℝ)*(rootLo i : ℝ) ≤ (i:ℝ)*4194304 := by exact_mod_cast l
    have hiSq : i*scale ≤ rootHi i*rootHi i := by unfold rootHi; dsimp only; split <;> omega
    have he' : (i:ℝ)*4194304 ≤ (rootHi i : ℝ)*(rootHi i : ℝ) := by exact_mod_cast hiSq
    have hlow : 0 ≤ rootLo i := by unfold rootLo; positivity
    have hhi : 0 ≤ rootHi i := by unfold rootHi; dsimp only; split <;> omega
    constructor
    · apply Real.le_sqrt_of_sq_le; unfold val; nlinarith
    · apply (Real.sqrt_le_iff).mpr
      exact ⟨div_nonneg (by exact_mod_cast hhi) (by norm_num),by unfold val; nlinarith⟩

@[macro_inline] def root (a : Bound f) : Bound (fun z => Real.sqrt (f z)) :=
  ⟨⟨rootLo a.i.lo,rootHi a.i.hi⟩, fun z =>
    ⟨(root_endpoint _).1.trans (Real.sqrt_le_sqrt (a.mem z).1),
      (Real.sqrt_le_sqrt (a.mem z).2).trans (root_endpoint _).2⟩⟩

end Bound

/-- A successful boolean carries an emptiness proof. -/
structure Test (Ω : Type) where
  ok : Bool
  sound : ok = true → IsEmpty Ω

namespace Test
variable {Ω : Type} {f g : Ω → ℝ}
@[macro_inline] def fail : Test Ω := ⟨false, by simp⟩
@[macro_inline] def le (a : Bound f) (b : Bound g) (h : ∀ z, f z ≤ g z) : Test Ω :=
  ⟨decide (b.i.hi < a.i.lo), fun ok => ⟨fun z => not_lt_of_ge
    (((a.mem z).1.trans (h z)).trans (b.mem z).2) (I.val_lt.mpr (of_decide_eq_true ok))⟩⟩
@[macro_inline] def empty (a : Bound f) : Test Ω := le a a fun _ => le_rfl
@[macro_inline] def any (a : Test Ω) (b : Unit → Test Ω) : Test Ω :=
  if h : a.ok then ⟨true,fun _ => a.sound h⟩ else b ()
end Test
end B4
