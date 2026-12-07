import Mathlib.Tactic
import Mathlib.Analysis.Real.Sqrt

namespace B4
noncomputable section

structure Outer where
  m : ℝ
  p : ℝ
  h : ℝ
  τ : ℝ

def Domain (o : Outer) : Prop :=
  o.m ∈ Set.Icc 0 1 ∧ o.p ∈ Set.Icc (-1) 1 ∧ o.h ∈ Set.Icc 0 1 ∧ o.τ ∈ Set.Icc 0 (1/3)

def k : ℝ := 7/5
def endpoint : ℝ := 3/8
def Outer.R (o : Outer) := o.m^2
def Outer.u₂ (o : Outer) := 1-o.R
def Outer.u₃ (o : Outer) := o.p-o.m*o.R
def Outer.u₄ (o : Outer) := o.h-o.R^2
def Outer.v (o : Outer) := o.h-o.p^2-o.τ
def Outer.φ (o : Outer) (X : ℝ) := X^2-o.p*X-o.τ
def Outer.r₂ (o : Outer) := min o.R (min o.u₂ (Real.sqrt o.u₄))
def Outer.w (o : Outer) := Real.sqrt o.r₂
def Outer.mass₃ (o : Outer) := min 1 (o.R+Real.sqrt (2*o.u₄))
def Outer.den (o : Outer) (X : ℝ) := 1+2*o.τ+2*X^2
def Outer.V (o : Outer) (X : ℝ) := o.v+2*(o.φ X)^2/o.den X
def Outer.base (o : Outer) (X : ℝ) := X+2*(k-1)*o.p-4*X*o.φ X/o.den X
def Outer.weight (o : Outer) (X : ℝ) := (1+2*o.τ)/o.den X
def Outer.divisor (o : Outer) := ((k*o.p-o.m)*o.u₂-o.u₃)^2
def Outer.numerator (o : Outer) (X : ℝ) :=
  (o.m+o.w)^2*o.u₂*(o.u₂*o.u₄-o.u₃^2)+2*X^2*(X-o.m)^2*(o.u₂*X-o.u₃)^2

/-- Section 6, for a subcollection of atoms with moments of orders 2, 3, 4. -/
structure Moments (s₂ s₃ s₄ : ℝ) : Prop where
  two : 0 ≤ s₂
  four : 0 ≤ s₄
  upper : s₄ ≤ s₂^2
  hankel : s₃^2 ≤ s₂*s₄
  cubic : 2*s₂*s₄-s₃^2 ≤ s₂*s₂^2

structure Higher where
  W : ℝ
  fifth : ℝ -- fifth moment of the tail
  m₆ : ℝ
  negWidth : ℝ -- magnitude of the most negative tail coordinate, or zero

def Higher.m₅ (s : Higher) (o : Outer) := o.m*o.R^2+s.fifth
def Higher.cross (s : Higher) (o : Outer) := 2*(s.m₅ o-o.p*(o.h+o.τ))/3
def Higher.gnorm (s : Higher) (o : Outer) := s.m₆-2*k*o.p*s.m₅ o+(k*o.p)^2*o.h
  -o.τ*((1-k)*o.p)^2-(o.h-k*o.p^2)^2
def Outer.g (o : Outer) (X : ℝ) := X*X^2-k*o.p*X^2-o.τ*(1-k)*o.p-(o.h-k*o.p^2)*X
def Higher.B (s : Higher) (o : Outer) (X : ℝ) := s.gnorm o+2*(o.g X)^2/o.den X
def Higher.C (s : Higher) (o : Outer) (X : ℝ) :=
  3/2*s.cross o-k*o.p*o.v+2*o.φ X*o.g X/o.den X

/-- Outer spectral restrictions of §6, including the head projection and tail Hankel minor. -/
structure Spectral (o : Outer) (s : Higher) : Prop where
  domain : Domain o
  pbound : |o.p| ≤ o.m
  hbound : o.h ≤ o.R
  tail : Moments o.u₂ o.u₃ o.u₄
  tailMax : o.u₄ ≤ o.R*o.u₂
  vnonneg : 0 ≤ o.v
  vbound : o.v ≤ 1/2
  headMass : o.R+o.τ ≤ 1
  globalMoment : 2*o.h-o.p^2 ≤ 1
  headProjection : (o.φ o.m)^2 ≤ o.v*(1-o.τ-o.R)
  Wnonneg : 0 ≤ s.W
  Whalf : s.W ≤ o.v/2
  Wtail : s.W ≤ o.R*(o.φ o.m)^2+o.r₂*(o.v-(o.φ o.m)^2)
  fifthBound : |s.fifth| ≤ o.w*o.u₄
  fifthMinor : (o.u₂*s.fifth-o.u₃*o.u₄)^2 ≤
    (o.u₂*o.u₄-o.u₃^2)*(o.u₂*o.r₂*o.u₄-o.u₄^2)
  sixthLo : o.R^3 ≤ s.m₆
  sixthHi : s.m₆ ≤ o.R^3+o.r₂*o.u₄
  crossBound : |s.cross o| ≤ 2*Real.sqrt (o.h*s.W)/3
  gradientNorm : 0 ≤ s.gnorm o
  negNonneg : 0 ≤ s.negWidth
  negUpper : s.negWidth ≤ o.w

inductive Kind | distinct | head | tail deriving DecidableEq, Repr

/-- Per unit mass in a group of ordered triples (§4). In a repeated group D=d_l²/N_l.
The distinct group has D=0. All contributions use the same spectral data. -/
structure Group where
  kind : Kind
  X : ℝ
  a : ℝ
  c : ℝ
  z : ℝ
  D : ℝ

/-- The secant and completed-square moment inequalities, the repeated-group identity,
(5), (6), and the gradient projection. These are constraints on the point supplied by
the paper's reduction, independent of the interval algorithm or its subdivision. -/
structure GroupFacts (o : Outer) (s : Higher) (u : Group) : Prop where
  secant : ∀ w, s.negWidth ≤ w → w ≤ o.w → u.a ≤ (o.m-w)*u.c+o.m*w
  variance : ∀ center : ℝ, 0 ≤ u.z-2*center*u.c+center^2/3
  distinctD : u.kind = .distinct → u.D = 0
  distinctMass : u.kind = .distinct → u.a ≤ o.mass₃/3
  headX : u.kind = .head → u.X = o.m
  tailX : u.kind = .tail → |u.X| ≤ o.w
  tailRemainder : u.kind = .tail →
    Moments (o.u₂-u.X^2) (o.u₃-u.X*u.X^2) (o.u₄-(u.X^2)^2)
  projection : u.kind ≠ .distinct → (o.φ u.X)^2 ≤ o.v*(1-o.τ-u.X^2)
  Dnonneg : 0 ≤ u.D
  norm : u.kind ≠ .distinct → 3*u.D ≤ o.V u.X
  trace : u.kind ≠ .distinct → ∀ center : ℝ,
    4*o.weight u.X*u.D ≤ u.z-2*center*u.c+center^2/3
  schur : u.kind ≠ .distinct → ∀ center : ℝ,
    (o.base u.X-center)^2*u.D ≤
      ((u.z-2*center*u.c+center^2/3)-4*o.weight u.X*u.D)*o.V u.X
  polynomial : u.kind ≠ .distinct → 3*u.D*o.divisor ≤ o.numerator u.X
  gradPSD : u.kind ≠ .distinct → (s.C o u.X)^2 ≤ s.B o u.X*o.V u.X
  gradNorm : u.kind ≠ .distinct →
    3*u.D*s.B o u.X ≤ o.V u.X*s.B o u.X-(s.C o u.X)^2
  rowIdentity : u.kind ≠ .distinct → u.a = u.z/2-u.X*u.c+u.X^2/2
  rowSecant : u.kind ≠ .distinct → ∀ w, s.negWidth ≤ w → w ≤ o.w →
    u.a ≤ (o.m-w)*u.c+o.m*w-(o.m-u.X)*(u.X+w)/3

/-- The head exists even if its cubic mass vanishes. A positive negative width is
attained by a tail atom. The row constraints allow zero contraction for such atoms. -/
structure Support (o : Outer) (s : Higher) : Prop where
  head : ∃ u, GroupFacts o s u ∧ u.kind = .head
  tail : 0 < s.negWidth → ∃ u, GroupFacts o s u ∧ u.kind = .tail ∧ u.X = -s.negWidth

def beta (α : ℝ) := 3+α/2
def chi (L α : ℝ) := 6+2*L-3*α/2
def J (t L : ℝ) := (3+L)^2/(4*t)
def linear (o : Outer) (L α N : ℝ) := (α*k-L)*o.p+N
def extra (o : Outer) (s : Higher) (L N : ℝ) := 2*L*N*s.cross o+N^2*(1+2*o.h)/3

/-- Constant part of (7), including the optional N times T(x,x) from §3. -/
def H (o : Outer) (s : Higher) (t L α N : ℝ) :=
  2*t-1+α*(1-k)*o.p^2+α*o.v
    -((3/2+L)*o.v-L^2*((o.v+4*s.W)/6))/t+extra o s L N/t
    +(α-3+3*t/2-2*L)*o.τ-6*o.τ*(t/2+2*(L*o.v+N*o.p)/3)^2/(t*(1+4*o.τ))

def contribution (o : Outer) (t L α N : ℝ) (u : Group) :=
  chi L α*u.a+2*linear o L α N*u.c-beta α*u.z+(3*α*k-J t L*u.X^2)*u.D

/-- The projection of (7) onto (m,p,h,τ). Nonempty cubic groups have masses summing
to one. Summing their per-unit contributions recovers (7), since z=a+2b and
mass times D is d_l². The explicit scalar witness constraints are from §§4–6.
The number of groups is finite but unrestricted; τ is continuous even at zero. -/
def System7 (t : ℝ) (o : Outer) : Prop :=
  ∃ (s : Higher) (g : ℕ) (u : Fin g → Group) (mass : Fin g → ℝ),
    Spectral o s ∧ Support o s ∧ (∀ i, GroupFacts o s (u i)) ∧ (∀ i, 0 ≤ mass i) ∧
    ∑ i, mass i = 1 ∧
    ∀ L α N : ℝ, 0 ≤ L → L ≤ 2 → 0 ≤ α → α ≤ 4+4*L/3 →
      0 ≤ H o s t L α N + ∑ i, mass i * contribution o t L α N (u i)

theorem reciprocal_domain {n : ℕ} (hn : 3 ≤ n) : (1/(n:ℝ)) ∈ Set.Icc 0 (1/3:ℝ) := by
  have h : (3:ℝ) ≤ n := by exact_mod_cast hn
  exact ⟨by positivity, one_div_le_one_div_of_le (by norm_num) h⟩

end
end B4
