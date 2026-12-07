import Init
namespace B4
/-- Integer endpoints in units of 2⁻²². All operations use unbounded integers. -/
abbrev scale : Int := 4194304

structure I where
  lo : Int
  hi : Int
  deriving Repr, Inhabited

namespace I


def const (n : Int) : I := ⟨n*scale,n*scale⟩
def add (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi⟩
def neg (a : I) : I := ⟨-a.hi,-a.lo⟩
def meet (a b : I) : I := ⟨max a.lo b.lo,min a.hi b.hi⟩
def minI (a b : I) : I := ⟨min a.lo b.lo,min a.hi b.hi⟩
def maxI (a b : I) : I := ⟨max a.lo b.lo,max a.hi b.hi⟩
def up (a b : Int) := -((-a)/b)

def mul (a b : I) : I :=
  let p := a.lo*b.lo
  let q := a.lo*b.hi
  let r := a.hi*b.lo
  let s := a.hi*b.hi
  ⟨min (min p q) (min r s) / scale, up (max (max p q) (max r s)) scale⟩

def sq (a : I) : I :=
  let l := max 0 (max a.lo (-a.hi))
  let h := max (-a.lo) a.hi
  ⟨l*l/scale, up (h*h) scale⟩

/-- Reciprocal enclosure, used only with a strictly positive lower endpoint. -/
def inv (a : I) : I := ⟨scale*scale/a.hi, up (scale*scale) a.lo⟩

def rat (n d : Int) : I := ⟨n*scale/d, up (n*scale) d⟩

def sub (a b : I) := add a (neg b)
def divN (a : I) (d : Int) := mul a (rat 1 d)
def divide (a b : I) := mul a (inv b)
def pos (a : I) := maxI (const 0) a
end I

structure Box where
  m : I
  p : I
  h : I
  τ : I
  deriving Repr, Inhabited

/-- Inputs for the repeated-coordinate interval test. -/
structure SliceData where
  x : I
  r : I
  V : I
  base : I
  weight : I
  small : I
  ratio : I

syntax "ii% " term : term
macro_rules
  | `(ii% ($e)) => `(ii% $e)
  | `(ii% $a + $b) => `(I.add (ii% $a) (ii% $b))
  | `(ii% $a - $b) => `(I.sub (ii% $a) (ii% $b))
  | `(ii% $a * $b) => `(I.mul (ii% $a) (ii% $b))
  | `(ii% $a / $d:num) => `(I.divN (ii% $a) $d)
  | `(ii% $a ^ 2) => `(I.sq (ii% $a))
  | `(ii% - $a) => `(I.neg (ii% $a))
  | `(ii% $n:num) => `(I.const $n)
  | `(ii% $a) => pure a


structure RowInput where
  m : I
  w : I
  L : I
  α : I
  β : I
  χ : I
  lin : I
  common : I

def calcRow (P : RowInput) (s : SliceData) (q : I) : Bool := Id.run do
  let b := ii% (P.β-q*P.χ/2)
  if b.lo ≤ 0 then return false
  let center := (ii% (P.lin+P.χ*((1-q)*(P.m-P.w)-q*s.x)/2)).divide b
  let rc := ii% (b*center^2/3+P.χ*((1-q)*P.m*P.w+q*s.r/2-(1-q)*(P.m-s.x)*(s.x+P.w)/3))
  let A := ii% (3*P.α*(7/5)-4*b*s.weight-(2/3)*(3+P.L)^2*s.r)
  let coarse := ii% (A*s.V-b*(s.base-center)^2)
  let exc := I.pos (I.minI (ii% (coarse.pos*s.ratio)) (ii% (A.pos*s.small)))
  return (ii% (P.common+(rc+exc/3))).hi < 0
end B4
