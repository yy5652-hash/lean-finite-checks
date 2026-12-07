import B4Lean.Rows
import B4Lean.Estimates

namespace B4

structure Pass (p : Prop) where
  ok : Bool
  proof : ok = true → p

namespace Pass
variable {p q : Prop}
@[macro_inline] def no : Pass p := ⟨false,by simp⟩
@[macro_inline] def yes (h : p) : Pass p := ⟨true,fun _ => h⟩
@[macro_inline] def map (a : Pass p) (h : p → q) : Pass q := ⟨a.ok,fun h' => h (a.proof h')⟩
@[macro_inline] def both (a : Pass p) (b : Unit → Pass q) : Pass (p ∧ q) :=
  if h : a.ok then (b ()).map (And.intro (a.proof h)) else no
@[macro_inline] def any (a : Pass p) (b : Unit → Pass p) : Pass p :=
  if h : a.ok then yes (a.proof h) else b ()
end Pass

@[macro_inline] def Bound.negative {Ω : Type} {f : Ω → ℝ} (a : Bound f) : Pass (∀ z, f z < 0) :=
  ⟨decide (a.i.hi<0),fun h z => (a.mem z).2.trans_lt (by
    simpa [val] using (I.val_lt.mpr (of_decide_eq_true h) : val a.i.hi < val 0))⟩
@[macro_inline] def Bound.nonpos {Ω : Type} {f : Ω → ℝ} (a : Bound f) : Pass (∀ z, f z ≤ 0) :=
  ⟨decide (a.i.hi≤0),fun h z => (a.mem z).2.trans (by
    simpa [val] using (I.val_le.mpr (of_decide_eq_true h) : val a.i.hi ≤ val 0))⟩

structure Choice where
  l : ℤ
  percent : ℤ
  eighths : ℤ
  lLo : 0 ≤ l
  lHi : l ≤ 20
  pLo : 0 ≤ percent
  pHi : percent ≤ 100
  deriving Repr

namespace Choice
noncomputable def L (c : Choice) : ℝ := c.l/10
noncomputable def α (c : Choice) : ℝ := c.percent/100*(4+4*c.L/3)
noncomputable def N (c : Choice) (o : Outer) : ℝ := c.eighths/8*o.p

theorem bounds (c : Choice) : 0 ≤ c.L ∧ c.L ≤ 2 ∧ 0 ≤ c.α ∧ c.α ≤ 4+4*c.L/3 := by
  have h₁ : (0:ℝ) ≤ c.l := by exact_mod_cast c.lLo
  have h₂ : (c.l:ℝ) ≤ 20 := by exact_mod_cast c.lHi
  have h₃ : (0:ℝ) ≤ c.percent := by exact_mod_cast c.pLo
  have h₄ : (c.percent:ℝ) ≤ 100 := by exact_mod_cast c.pHi
  unfold α L; refine ⟨by positivity,by linarith,by positivity,?_⟩
  apply mul_le_of_le_one_left (by positivity); linarith

theorem chi_pos (c : Choice) : 0 ≤ chi c.L c.α := by unfold chi; linarith only [c.bounds.2.2.2]
theorem beta_pos (c : Choice) : 0 < beta c.α := by unfold beta; linarith only [c.bounds.2.2.1]
end Choice

def Wins (c : Choice) (o : Outer) (s : Higher) (u : Group) := ∀ t : ℝ, 0 < t → t ≤ endpoint →
    common o s c.L c.α (c.N o)+contribution o t c.L c.α (c.N o) u < 0

structure Trial (b : Box) (c : Choice) (cap : ℤ) where
  w : Field b (fun o => min o.w (val cap))
  wLo : ∀ z : World b, z.s.negWidth ≤ min z.o.w (val cap)
  L : Field b (fun _ => c.L)
  α : Field b (fun _ => c.α)
  β : Field b (fun _ => beta c.α)
  χ : Field b (fun _ => chi c.L c.α)
  lin : Field b (fun o => linear o c.L c.α (c.N o))
  common : High b (fun s o => B4.common o s c.L c.α (c.N o))
  allowed : Pass (∀ z : World b, guard z.o z.s c.L (c.N z.o) ≤ 0)
  distinct : Pass (∀ (z : World b) (u : Group), GroupFacts z.o z.s u → u.kind = .distinct → Wins c z.o z.s u)

def trial {b : Box} (P : Prepared b) (c : Choice) (cap : ℤ)
    (low : ∀ z : World b, z.s.negWidth ≤ val cap) : Trial b c cap := Id.run do
  let capBound : Bound (fun _ : World b => val cap) := ⟨⟨cap,cap⟩,fun _ => ⟨le_rfl,le_rfl⟩⟩
  let w := Bound.minB P.w capBound
  have hw (z : World b) := le_min z.sp.negUpper (low z)
  let L := Bound.rat (Ω:=World b) c.l 10
  let f := Bound.rat (Ω:=World b) c.percent 100
  let α := iv% (f*(4+4*L/3))
  let β := iv% (3+α/2)
  let χ : Field b (fun _ => chi c.L c.α) :=
    let tmp := iv% ((6+2*L)*(1-f))
    ⟨tmp.i,fun z => by convert tmp.mem z using 1; unfold chi Choice.α Choice.L; push_cast; ring⟩
  let N := iv% ((Bound.rat c.eighths 8)*P.p)
  let lin := iv% ((α*(7/5)-L)*P.p+N)
  let extra := iv% (2*L*N*P.cross+N^2*(1+2*P.h)/3)
  let allowed : Pass (∀ z : World b, guard z.o z.s c.L (c.N z.o) ≤ 0) :=
    if he : c.eighths = 0 then Pass.yes fun z => by
      simpa [Choice.N,he] using zero_guard z.sp c.bounds.1 c.bounds.2.1
    else (iv% ((L^2/2-3/2-L)*P.v+extra)).nonpos
  let spectral := Bound.minB (iv% ((α-(3/2+L-L^2/2)*(8/3))*P.v))
    (iv% ((α-(3/2+L-L^2/6)*(8/3))*P.v+16/9*L^2*P.W))
  let Z := iv% (L*P.v+N*P.p)
  let adjust := (iv% (P.τ*((9/4)*P.τ-4*Z-(64/9)*Z^2))).divOne (iv% (1+4*P.τ))
    (fun z => by change 1 ≤ 1+4*z.o.τ; linarith only [z.sp.domain.2.2.2.1])
  let C := iv% (-(1/4)+α*(1-7/5)*P.p^2+spectral+(α-3-2*L)*P.τ+adjust+(8/3)*extra)
  have hb (z : World b) : (1:ℝ) ≤ beta c.α := by unfold beta; linarith only [c.bounds.2.2.1]
  let center₀ := (iv% (lin+χ*(P.m-w)/2)).divOne β hb
  let secant := iv% (χ*P.m*w+β*center₀^2/3)
  let short := iv% (χ*P.mass₃/3+((iv% (lin^2)).divOne (iv% (3*β)) (fun z => by
    change 1 ≤ 3*beta c.α; linarith only [hb z])))
  let dt := (iv% (C+(Bound.minB secant short))).negative
  return ⟨w,hw,L,α,β,χ,lin,C,allowed,dt.map (fun good z u facts hd t _ _ =>
    lt_of_le_of_lt (add_le_add le_rfl (distinct_upper facts hd _ (hw z) (min_le_left ..) t c.L c.α (c.N z.o) c.chi_pos c.beta_pos)) (good z))⟩

structure Mix where
  n : ℤ
  d : ℤ
  nonneg : 0 ≤ n
  positive : 0 < d
  leOne : n ≤ d

def rowTest {b : Box} {c : Choice} {kind : Kind} (hk : kind ≠ .distinct) {cell : I}
    {cap : ℤ} (P : Prepared b) (T : Trial b c cap) (S : Slice b kind cell) (mix : Mix) :
    Pass (∀ z : Row b kind cell, Wins c z.o z.s z.u) := Id.run do
  let pull := @Row.toWorld b kind cell
  let m := P.m.pull pull
  let w := T.w.pull pull
  let L := T.L.pull pull
  let α := T.α.pull pull
  let β := T.β.pull pull
  let χ := T.χ.pull pull
  let lin := T.lin.pull pull
  let C := T.common.pull pull
  let q := Bound.rat (Ω:=Row b kind cell) mix.n mix.d mix.positive
  let bb := iv% (β-q*χ/2)
  if hp : 0 < bb.i.lo then
    let center := (iv% (lin+χ*((1-q)*(m-w)-q*S.x)/2)).div bb hp
    let rc := iv% (bb*center^2/3+χ*((1-q)*m*w+q*S.r/2-(1-q)*(m-S.x)*(S.x+w)/3))
    let A := iv% (3*α*(7/5)-4*bb*S.weight-(2/3)*(3+L)^2*S.r)
    let coarse := iv% (A*S.V-bb*(S.base-center)^2)
    let exc := Bound.pos (Bound.minB (iv% (coarse.pos*S.ratio)) (iv% (A.pos*S.small)))
    let good := (iv% (C+(rc+exc/3))).negative
    return good.map fun h z t ht he => by
      have hq : 0 ≤ (mix.n:ℝ)/mix.d := div_nonneg (by exact_mod_cast mix.nonneg) (by exact_mod_cast mix.positive.le)
      have hu : (mix.n:ℝ)/mix.d ≤ 1 := (div_le_one (by exact_mod_cast mix.positive)).mpr (by exact_mod_cast mix.leOne)
      have hb := lt_of_lt_of_le (show (0:ℝ) < val bb.i.lo by simpa [val] using (I.val_lt.mpr hp : val 0 < _)) (bb.mem z).1
      have hr : z.u.kind ≠ .distinct := fun hd => hk (z.isKind.symm.trans hd)
      have hn := z.facts.norm hr
      have g := row_upper z.facts hr _ (T.wLo z.toWorld) (min_le_left ..) (L:=c.L) (α:=c.α) (N:=c.N z.o) ht he c.chi_pos hq hu hb
        (small:=3*z.u.D) le_rfl (fraction_nonneg z.facts.Dnonneg hn) (fraction_upper z.facts.Dnonneg hn)
      exact (add_le_add le_rfl g).trans_lt (h z)
  else return Pass.no
end B4
