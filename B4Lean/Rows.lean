import B4Lean.Spectrum

namespace B4

@[macro_inline] def Bound.branch {Ω : Type} {f : Ω → ℝ} (P : Prop) [Decidable P]
    (yes : P → Bound f) (no : Bound f) : Bound f :=
  ⟨if h : P then (yes h).i else no.i,fun z => by
    by_cases h : P
    · rw [dif_pos h]; exact (yes h).mem z
    · rw [dif_neg h]; exact no.mem z⟩

structure Row (b : Box) (kind : Kind) (cell : I) extends World b where
  u : Group
  facts : GroupFacts o s u
  isKind : u.kind = kind
  member : cell.Mem u.X

abbrev RF {b : Box} {kind : Kind} {cell : I} (f : Row b kind cell → ℝ) := Bound f
noncomputable def fraction (v d : ℝ) := if 0 < v then 3*d/v else 1

private theorem frac_bounds {v d : ℝ} (hd : 0 ≤ d) (hu : 3*d ≤ v) :
    0 ≤ fraction v d ∧ fraction v d ≤ 1 ∧ 3*d ≤ fraction v d*v := by
  unfold fraction; split
  · rename_i h; rw [div_mul_cancel₀ _ h.ne']; exact ⟨by positivity,(div_le_one h).mpr hu,le_rfl⟩
  · simp [hu]

structure Slice (b : Box) (kind : Kind) (cell : I) where
  x : Bound (fun z : Row b kind cell => z.u.X)
  r : RF (fun z : Row b kind cell => z.u.X^2)
  V : RF (fun z : Row b kind cell => z.o.V z.u.X)
  base : RF (fun z : Row b kind cell => z.o.base z.u.X)
  weight : RF (fun z : Row b kind cell => z.o.weight z.u.X)
  small : RF (fun z : Row b kind cell => 3*z.u.D)
  ratio : RF (fun z : Row b kind cell => fraction (z.o.V z.u.X) z.u.D)
  empty : Test (Row b kind cell)

theorem fraction_nonneg {v d : ℝ} (hd : 0 ≤ d) (hu : 3*d ≤ v) : 0 ≤ fraction v d :=
  (frac_bounds hd hu).1
theorem fraction_upper {v d : ℝ} (hd : 0 ≤ d) (hu : 3*d ≤ v) : 3*d ≤ fraction v d*v :=
  (frac_bounds hd hu).2.2

def slice {b : Box} (P : Prepared b) (kind : Kind) (hk : kind ≠ .distinct) (cell : I) :
    Slice b kind cell := Id.run do
  let Ω := Row b kind cell
  have hr (z : Ω) : z.u.kind ≠ .distinct := fun h => hk (z.isKind.symm.trans h)
  let m := P.m.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let p := P.p.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let τ := P.τ.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let h := P.h.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let u₂ := P.u₂.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let u₃ := P.u₃.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let u₄ := P.u₄.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let v := P.v.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let w := P.w.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let cross := P.cross.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let gnorm := P.gnorm.pull (Row.toWorld (kind:=kind) (cell:=cell))
  let x : RF (fun z : Ω => z.u.X) := ⟨cell, fun z => z.member⟩
  let k' := Bound.rat (Ω:=Ω) 7 5
  let r := iv% (x^2)
  let f := iv% (r-p*x-τ)
  let initial := if hkind : kind = .tail then Id.run do
    let rem := iv% (u₂-r)
    let hrem := iv% (u₄-r^2)
    let prem := iv% (u₃-x*r)
    have hm (z : Ω) := z.facts.tailRemainder (z.isKind.trans hkind)
    return (Test.le (iv% 0) rem (fun z => (hm z).two)).any fun _ =>
      (Test.le (iv% 0) hrem (fun z => (hm z).four)).any fun _ =>
      (Test.le hrem (iv% (rem^2)) (fun z => (hm z).upper)).any fun _ =>
      momentTest rem prem hrem hm
    else Test.fail
  let empty := initial.any fun _ => Test.le (iv% (f^2)) (iv% (v*(1-τ-r))) (fun z => z.facts.projection (hr z))
  let den := iv% (1+2*τ+2*r)
  have hden (z : Ω) : 1 ≤ z.o.den z.u.X := by unfold Outer.den; linarith [z.sp.domain.2.2.2.1,sq_nonneg z.u.X]
  let V := iv% (v+((iv% (2*f^2)).divOne den hden))
  let base := iv% (x+2*(k'-1)*p-((iv% (4*x*f)).divOne den hden))
  let weight := (iv% (1+2*τ)).divOne den hden
  let divisor := iv% (((k'*p-m)*u₂-u₃)^2)
  let small₀ : RF (fun z : Ω => 3*z.u.D) := Bound.between (iv% 0) V
    (fun z => by change 0 ≤ 3*z.u.D; linarith only [z.facts.Dnonneg]) (fun z => z.facts.norm (hr z))
  let small₁ := Bound.branch (0 < divisor.i.lo) (fun hp => Id.run do
    let num := iv% ((m+w)^2*u₂*(u₂*u₄-u₃^2)+2*r*(x-m)^2*(u₂*x-u₃)^2)
    return small₀.upper (num.div divisor hp) (fun z => by
      have hpos : 0 < z.o.divisor := lt_of_lt_of_le (by simpa [val] using (I.val_lt.mpr hp : val 0 < _)) (divisor.mem z).1
      exact (le_div_iff₀ hpos).mpr (z.facts.polynomial (hr z)))
    ) small₀
  let g := iv% (x*r-k'*p*r-τ*(1-k')*p-(h-k'*p^2)*x)
  let C := iv% (3/2*cross-k'*p*v+((iv% (2*f*g)).divOne den hden))
  let B := iv% (gnorm+((iv% (2*g^2)).divOne den hden))
  let Bhi : Bound (fun _ : Ω => val B.i.hi) := ⟨⟨B.i.hi,B.i.hi⟩,fun _ => ⟨le_rfl,le_rfl⟩⟩
  let small := Bound.branch (0 < B.i.hi) (fun hp =>
    small₁.upper (iv% (V-((iv% (C^2)).div Bhi hp))) (fun z => by
      have hpos : 0 < val B.i.hi := by simpa [val] using (I.val_lt.mpr hp : val 0 < _)
      have hb : z.s.B z.o z.u.X ≤ val B.i.hi := (B.mem z).2
      have hm := mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr (z.facts.norm (hr z)))
      change 3*z.u.D ≤ z.o.V z.u.X-(z.s.C z.o z.u.X)^2/val B.i.hi
      apply le_sub_iff_add_le.mpr; apply (le_sub_iff_add_le').mp
      apply (div_le_iff₀ hpos).mpr
      linarith only [hm,z.facts.gradNorm (hr z)])
    ) small₁
  let ratio₀ : RF (fun z : Ω => fraction (z.o.V z.u.X) z.u.D) := Bound.between (iv% 0) (iv% 1)
    (fun z => (frac_bounds z.facts.Dnonneg (z.facts.norm (hr z))).1)
    (fun z => (frac_bounds z.facts.Dnonneg (z.facts.norm (hr z))).2.1)
  let ratio := Bound.branch (0 < V.i.lo) (fun hp => ratio₀.upper (small.div V hp) (fun z => by
    have hpos : 0 < z.o.V z.u.X := lt_of_lt_of_le (by simpa [val] using (I.val_lt.mpr hp : val 0 < _)) (V.mem z).1
    change fraction _ _ ≤ 3*z.u.D/z.o.V z.u.X
    rw [fraction, if_pos hpos])
    ) ratio₀
  return ⟨x,r,V,base,weight,small,ratio,empty.any fun _ => Test.empty small⟩
end B4
