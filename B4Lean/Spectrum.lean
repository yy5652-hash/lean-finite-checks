import B4Lean.Bounds
import B4Lean.System

namespace B4
namespace Bound
variable {Ω : Type} {f : Ω → ℝ}
@[macro_inline] def divN (a : Bound f) (d : ℤ) (hd : 0 < d := by decide) : Bound (fun z => f z/d) :=
  ⟨a.i.mul (I.rat 1 d),fun z => by
    simpa [div_eq_mul_inv] using I.mul_mem (a.mem z) (I.rat_mem 1 hd)⟩
end Bound

/-- Syntactic arithmetic on enclosures. Each operator constructs its real enclosure proof. -/
syntax "iv% " term : term
macro_rules
  | `(iv% ($e)) => `(iv% $e)
  | `(iv% $a + $b) => `(Bound.add (iv% $a) (iv% $b))
  | `(iv% $a - $b) => `(Bound.sub (iv% $a) (iv% $b))
  | `(iv% $a * $b) => `(Bound.mul (iv% $a) (iv% $b))
  | `(iv% $a / $d:num) => `(Bound.divN (iv% $a) $d)
  | `(iv% $a ^ 2) => `(Bound.sq (iv% $a))
  | `(iv% - $a) => `(Bound.neg (iv% $a))
  | `(iv% $n:num) => `(Bound.num $n)
  | `(iv% $a) => pure a

def Box.Mem (b : Box) (o : Outer) :=
  b.m.Mem o.m ∧ b.p.Mem o.p ∧ b.h.Mem o.h ∧ b.τ.Mem o.τ

structure World (b : Box) where
  o : Outer
  s : Higher
  sp : Spectral o s
  support : Support o s
  inbox : b.Mem o

abbrev Field (b : Box) (f : Outer → ℝ) := Bound (fun z : World b => f z.o)
abbrev High (b : Box) (f : Higher → Outer → ℝ) := Bound (fun z : World b => f z.s z.o)

structure Prepared (b : Box) where
  m : Field b Outer.m
  p : Field b Outer.p
  h : Field b Outer.h
  τ : Field b Outer.τ
  R : Field b Outer.R
  u₂ : Field b Outer.u₂
  u₃ : Field b Outer.u₃
  u₄ : Field b Outer.u₄
  v : Field b Outer.v
  r₂ : Field b Outer.r₂
  w : Field b Outer.w
  W : High b (fun s _ => s.W)
  cross : High b Higher.cross
  gnorm : High b Higher.gnorm
  mass₃ : Field b Outer.mass₃
  empty : Test (World b)

@[macro_inline] def momentTest {Ω : Type} {a b c : Ω → ℝ} (u : Bound a) (p : Bound b) (h : Bound c)
    (mom : ∀ z, Moments (a z) (b z) (c z)) : Test Ω :=
  (Test.le (iv% (p^2)) (iv% (u*h)) (fun z => (mom z).hankel)).any fun _ =>
  Test.le (iv% (2*u*h-p^2)) (iv% (u*u^2)) (fun z => (mom z).cubic)

def prepare (b : Box) : Prepared b := Id.run do
  let zero := Bound.num (Ω:=World b) 0
  let m : Field b Outer.m := ⟨b.m, fun z => z.inbox.1⟩
  let p₀ : Field b Outer.p := ⟨b.p, fun z => z.inbox.2.1⟩
  let h₀ : Field b Outer.h := ⟨b.h, fun z => z.inbox.2.2.1⟩
  let τ : Field b Outer.τ := ⟨b.τ, fun z => z.inbox.2.2.2⟩
  let R := iv% (m^2)
  let u₂ := iv% (1-R)
  let p := (p₀.lower (iv% (-m)) (fun z => (abs_le.mp z.sp.pbound).1)).upper m
    (fun z => (abs_le.mp z.sp.pbound).2)
  let h := (h₀.lower zero (fun z => z.sp.domain.2.2.1.1)).upper R (fun z => z.sp.hbound)
  let u₃ := iv% (p-m*R)
  let u₄ := (((iv% (h-R^2)).lower zero (fun z => z.sp.tail.four)).upper (iv% (u₂^2))
    (fun z => z.sp.tail.upper)).upper (iv% (R*u₂)) (fun z => z.sp.tailMax)
  let v := ((iv% (h-p^2-τ)).lower zero (fun z => z.sp.vnonneg)).upper (iv% (1/2)) (fun z => z.sp.vbound)
  let f := iv% (R-p*m-τ)
  let empty := (Test.empty p).any fun _ => (Test.empty h).any fun _ => (Test.empty u₄).any fun _ =>
    (Test.empty v).any fun _ => (momentTest u₂ u₃ u₄ (fun z => z.sp.tail)).any fun _ =>
    (Test.le (iv% (R+τ)) (iv% 1) (fun z => z.sp.headMass)).any fun _ =>
    (Test.le (iv% (2*h-p^2)) (iv% 1) (fun z => z.sp.globalMoment)).any fun _ =>
    Test.le (iv% (f^2)) (iv% (v*(1-τ-R))) (fun z => z.sp.headProjection)
  let r₂ := Bound.minB R (Bound.minB u₂ u₄.root)
  let w := r₂.root
  let W₀ : High b (fun s _ => s.W) := Bound.between zero (iv% (v/2)) (fun z => z.sp.Wnonneg) (fun z => z.sp.Whalf)
  let W := W₀.upper (iv% (R*f^2+r₂*(v-f^2))) (fun z => z.sp.Wtail)
  let fr := iv% (w*u₄)
  let fifth₀ : High b (fun s _ => s.fifth) := Bound.between (iv% (-fr)) fr
    (fun z => (abs_le.mp z.sp.fifthBound).1) (fun z => (abs_le.mp z.sp.fifthBound).2)
  let fifth := if hpos : 0 < u₂.i.lo then Id.run do
    let radius := (iv% ((u₂*u₄-u₃^2)*(u₂*r₂*u₄-u₄^2))).root
    have hr (z : World b) : |z.o.u₂*z.s.fifth-z.o.u₃*z.o.u₄| ≤
        Real.sqrt ((z.o.u₂*z.o.u₄-z.o.u₃^2)*(z.o.u₂*z.o.r₂*z.o.u₄-z.o.u₄^2)) := by
      rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt z.sp.fifthMinor
    have hu (z : World b) : 0 < z.o.u₂ := lt_of_lt_of_le
      (by simpa [val] using (I.val_lt.mpr hpos : val 0 < _)) (u₂.mem z).1
    return (fifth₀.lower ((iv% (u₃*u₄-radius)).div u₂ hpos) (fun z => by
      change (z.o.u₃*z.o.u₄-_)/z.o.u₂ ≤ z.s.fifth
      apply (div_le_iff₀ (hu z)).mpr; have hh := (abs_le.mp (hr z)).1
      change z.o.u₃*z.o.u₄-Real.sqrt ((z.o.u₂*z.o.u₄-z.o.u₃^2)*(z.o.u₂*z.o.r₂*z.o.u₄-z.o.u₄^2)) ≤ z.s.fifth*z.o.u₂
      linarith only [hh])).upper
      ((iv% (u₃*u₄+radius)).div u₂ hpos) (fun z => by
        change z.s.fifth ≤ (z.o.u₃*z.o.u₄+_)/z.o.u₂
        apply (le_div_iff₀ (hu z)).mpr; have hh := (abs_le.mp (hr z)).2
        change z.s.fifth*z.o.u₂ ≤ z.o.u₃*z.o.u₄+Real.sqrt ((z.o.u₂*z.o.u₄-z.o.u₃^2)*(z.o.u₂*z.o.r₂*z.o.u₄-z.o.u₄^2))
        linarith only [hh])
    else fifth₀
  let m₅ := iv% (m*R^2+fifth)
  let m₆ : High b (fun s _ => s.m₆) := Bound.between (iv% (R*R^2)) (iv% (R*R^2+r₂*u₄))
    (fun z => by change z.o.R*z.o.R^2 ≤ _; linarith only [z.sp.sixthLo])
    (fun z => by change _ ≤ z.o.R*z.o.R^2+z.o.r₂*z.o.u₄; linarith only [z.sp.sixthHi])
  let cs := iv% (2*(Bound.root (iv% (h*W)))/3)
  let cross := (((iv% (2*(m₅-p*(h+τ))/3)).lower (iv% (-cs))
    (fun z => (abs_le.mp z.sp.crossBound).1))).upper cs (fun z => (abs_le.mp z.sp.crossBound).2)
  let k' := iv% (7/5)
  let gnorm := (iv% (m₆-2*k'*p*m₅+(k'*p)^2*h-τ*((1-k')*p)^2-(h-k'*p^2)^2)).lower zero
    (fun z => z.sp.gradientNorm)
  let mass₃ := Bound.minB (iv% 1) (iv% (R+(Bound.root (iv% (2*u₄)))))
  return ⟨m,p,h,τ,R,u₂,u₃,u₄,v,r₂,w,W,cross,gnorm,mass₃,empty.any fun _ =>
    (Test.empty W).any fun _ => (Test.empty fifth).any fun _ => (Test.empty cross).any fun _ => Test.empty gnorm⟩
end B4
