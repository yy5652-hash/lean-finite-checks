import B4Lean.Fast

namespace B4

def I.mid (a : I) := (a.lo+a.hi)/2
def I.left (a : I) : I := ⟨a.lo,a.mid⟩
def I.right (a : I) : I := ⟨a.mid,a.hi⟩
theorem I.split_mem {a : I} {x : ℝ} (h : a.Mem x) : a.left.Mem x ∨ a.right.Mem x := by
  rcases le_total x (val a.mid) with h'|h'
  · exact Or.inl ⟨h.1,h'⟩
  · exact Or.inr ⟨h',h.2⟩

/-- A list of surviving slices, represented by a tree of jointly sufficient row tests.
The cap is the magnitude of the most negative surviving lower endpoint. -/
structure Rows (b : Box) (kind : Kind) (cell : I) where
  cap : ℤ
  capNonneg : 0 ≤ cap
  lower : ∀ z : Row b kind cell, -z.u.X ≤ val cap
  run : ∀ (c : Choice) (cap' : ℤ), Trial b c cap' → Pass (∀ z : Row b kind cell, Wins c z.o z.s z.u)

def leaf {b : Box} (p : Prepared b) (kind : Kind) (hk : kind ≠ .distinct) (cell : I) :
    Rows b kind cell := Id.run do
  let s := slice p kind hk cell
  if h : s.empty.ok then
    have impossible := s.empty.sound h
    return ⟨0,le_rfl,fun z => (impossible.false z).elim,fun _ _ _ => Pass.yes fun z => (impossible.false z).elim⟩
  else
    let cap := max 0 (-cell.lo)
    have low (z : Row b kind cell) : -z.u.X ≤ val cap := by
      exact (neg_le_neg z.member.1).trans (by rw [← I.val_neg]; exact I.val_le.mpr (le_max_right ..))
    return ⟨cap,le_max_left ..,low,fun _ _ t =>
      (fastRow hk p t s ⟨0,1,by decide,by decide,by decide⟩).any fun _ =>
      if t.χ.i.hi ≤ 0 then Pass.no else
      (fastRow hk p t s ⟨1,1,by decide,by decide,by decide⟩).any fun _ =>
      fastRow hk p t s ⟨1,2,by decide,by decide,by decide⟩⟩

private def Row.restrict {b : Box} {kind : Kind} {cell sub : I} (z : Row b kind cell)
    (hm : sub.Mem z.u.X) : Row b kind sub := { z with member := hm }

/-- Stop once a surviving left descendant bounds the entire right half. -/
structure NegativeBound (b : Box) (cell : I) where
  cap : ℤ
  nonneg : 0 ≤ cap
  lower : ∀ z : Row b .tail cell, -z.u.X ≤ val cap

private def trivialCap {b : Box} (cell : I) : NegativeBound b cell :=
  ⟨max 0 (-cell.lo),le_max_left ..,fun z => (neg_le_neg z.member.1).trans
    (by rw [← I.val_neg]; exact I.val_le.mpr (le_max_right ..))⟩

def searchCap {b : Box} (p : Prepared b) (cell : I) (depth : ℕ) : NegativeBound b cell :=
  let s := slice p .tail (by decide) cell
  if h : s.empty.ok then ⟨0,le_rfl,fun z => ((s.empty.sound h).false z).elim⟩ else
  match depth with
  | 0 => trivialCap cell
  | d+1 => Id.run do
    let left := searchCap p cell.left d
    let right₀ : NegativeBound b cell.right := trivialCap _
    if h : right₀.cap ≤ left.cap then
      return ⟨left.cap,left.nonneg,fun z => by
        rcases I.split_mem z.member with hl|hr
        · exact left.lower (z.restrict hl)
        · exact (right₀.lower (z.restrict hr)).trans (I.val_le.mpr h)⟩
    let right := searchCap p cell.right d
    return ⟨max left.cap right.cap,le_max_of_le_left left.nonneg,fun z => by
      rw [I.val_max]; rcases I.split_mem z.member with hl|hr
      · exact le_max_of_le_left (left.lower (z.restrict hl))
      · exact le_max_of_le_right (right.lower (z.restrict hr))⟩

/-- Check the whole inner cell first. Its two closed halves need checking only
when the coarser enclosure fails, always using the same outer multiplier. -/
def adaptiveRows {b : Box} (p : Prepared b) {c : Choice} {cap : ℤ} (t : Trial b c cap)
    (cell : I) (depth : ℕ) : Pass (∀ z : Row b .tail cell, Wins c z.o z.s z.u) :=
  let here := (leaf p .tail (by decide) cell).run c cap t
  match depth with
  | 0 => here
  | d+1 => here.any fun _ =>
    ((adaptiveRows p t cell.left d).both (fun _ => adaptiveRows p t cell.right d)).map
      fun ⟨left,right⟩ z => by
        rcases I.split_mem z.member with hl|hr
        · exact left (z.restrict hl)
        · exact right (z.restrict hr)

def adaptiveCover {b : Box} (p : Prepared b) (cell : I) (depth : ℕ) : Rows b .tail cell :=
  let cap := searchCap p cell depth
  ⟨cap.cap,cap.nonneg,cap.lower,fun _ _ t => adaptiveRows p t cell depth⟩

private theorem mass_contradiction {g : ℕ} {a F : Fin g → ℝ} {h : ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : ∑ i, a i = 1) (hf : ∀ i, h+F i < 0) :
    h + ∑ i, a i*F i < 0 := by
  obtain ⟨j,hj⟩ : ∃ j, 0 < a j := by
    by_contra! hn
    have hz : ∀ i, a i = 0 := fun i => le_antisymm (hn i) (ha i)
    simp [hz] at hs
  have hlt : ∑ i, a i*(h+F i) < ∑ _ : Fin g, (0:ℝ) :=
    Finset.sum_lt_sum (fun i _ => mul_nonpos_of_nonneg_of_nonpos (ha i) (hf i).le)
      ⟨j,Finset.mem_univ _,mul_neg_of_pos_of_neg hj (hf j)⟩
  simpa [mul_add,Finset.sum_add_distrib,← Finset.sum_mul,hs] using hlt

/-- Fixed-dimensional necessary system for (7). For each multiplier one group
has nonnegative per-unit contribution. The witness group can depend on the multiplier.
No dimension or arbitrary-length array occurs in this predicate. -/
def ScalarSystem7 (t : ℝ) (o : Outer) : Prop :=
  ∃ s : Higher, Spectral o s ∧ Support o s ∧
    ∀ L α N : ℝ, 0 ≤ L → L ≤ 2 → 0 ≤ α → α ≤ 4+4*L/3 →
      ∃ u : Group, GroupFacts o s u ∧ 0 ≤ H o s t L α N+contribution o t L α N u

theorem system7_scalar {t : ℝ} {o : Outer} (h : System7 t o) : ScalarSystem7 t o := by
  obtain ⟨s,g,u,mass,sp,sup,facts,hm,hs,ineq⟩ := h
  refine ⟨s,sp,sup,fun L α N hL hLu hα hαu => ?_⟩
  by_contra! hn
  exact (not_lt_of_ge (ineq L α N hL hLu hα hαu))
    (mass_contradiction hm hs (fun i => hn (u i) (facts i)))

/-- A successful leaf excludes all positive t up to and including the endpoint. -/
def Excluded (b : Box) : Prop :=
  ∀ o : Outer, b.Mem o → ∀ t : ℝ, 0 < t → t ≤ endpoint → ¬ScalarSystem7 t o

private def useChoice {b : Box} (p : Prepared b) (head : Rows b .head b.m)
    (tail : Rows b .tail ⟨-p.w.i.hi,p.w.i.hi⟩) (c : Choice) : Pass (Excluded b) := Id.run do
  have memTail (z : World b) (u : Group) (facts : GroupFacts z.o z.s u) (hk : u.kind = .tail) :
      (I.mk (-p.w.i.hi) p.w.i.hi).Mem u.X := by
    have h := (facts.tailX hk).trans (p.w.mem z).2
    simpa [I.Mem] using abs_le.mp h
  have low (z : World b) : z.s.negWidth ≤ val tail.cap := by
    by_cases hn : 0 < z.s.negWidth
    · obtain ⟨u,hg,hk,hx⟩ := z.support.tail hn
      have h := tail.lower ⟨z,u,hg,hk,memTail z u hg hk⟩
      simpa only [hx,neg_neg] using h
    · exact (le_of_not_gt hn).trans (by simpa [val] using (I.val_le.mpr tail.capNonneg : val 0 ≤ _))
  let t := trial p c tail.cap low
  let checks := t.allowed.both fun _ => t.distinct.both fun _ =>
    (head.run c tail.cap t).both fun _ => tail.run c tail.cap t
  return checks.map fun ⟨hg,hd,hh,htail⟩ o hbox time ht he sys => by
    obtain ⟨s,sp,support,hsys⟩ := sys
    let z : World b := ⟨o,s,sp,support,hbox⟩
    obtain ⟨u,facts,ineq⟩ := hsys c.L c.α (c.N o) c.bounds.1 c.bounds.2.1 c.bounds.2.2.1 c.bounds.2.2.2
    have win : Wins c o s u := by
      cases hk : u.kind with
      | distinct => exact hd z _ facts hk
      | head => exact hh ⟨z,u,facts,hk,(facts.headX hk) ▸ hbox.1⟩
      | tail => exact htail ⟨z,u,facts,hk,memTail z _ facts hk⟩
    exact (not_lt_of_ge ineq) ((add_le_add (common_upper sp ht he (hg z)) le_rfl).trans_lt (win time ht he))

def choice? (l f e : ℤ) : Option Choice :=
  if h : 0 ≤ l ∧ l ≤ 20 ∧ 0 ≤ f ∧ f ≤ 100 then some ⟨l,f,e,h.1,h.2.1,h.2.2.1,h.2.2.2⟩ else none

def choices : List Choice := Id.run do
  let mut triples : List (ℤ × ℤ × ℤ) :=
    [(10,100,0),(0,80,0),(5,70,0),(15,100,0),(5,90,0),(8,80,0),(13,90,0),(2,60,0)]
  triples := triples ++ (do
    let f ← [10,9,8,7,6,5,4,2,0]
    let l ← [0,3,6,9,12,15,18,20]
    pure (l,10*f,0))
  triples := triples ++ (do
    let f ← [65,75,85,95]
    let l ← [0,2,4,6,8,10,12,15]
    pure (l,f,0))
  triples := triples ++ (do
    let e ← [-2,2,-4,4,-1,1]
    let f ← [70,75,80,85,90,100]
    let l ← [0,4,8,12]
    pure (l,f,e))
  return triples.filterMap fun (l,f,e) => choice? l f e

private def tryChoices {p : Prop} (f : Choice → Pass p) : List Choice → Pass p
  | [] => Pass.no
  | c::cs => (f c).any fun _ => tryChoices f cs

def boxWidth (b : Box) := max (max (b.m.hi-b.m.lo) (b.p.hi-b.p.lo)) (max (b.h.hi-b.h.lo) (b.τ.hi-b.τ.lo))

def autoBins (b : Box) : ℕ :=
  let w := boxWidth b
  if w < scale/2500 then 11 else if w < scale/450 then 9 else if w < scale/180 then 7
  else if w < scale/40 then 6 else 5

/-- Optional hints only select valid multipliers and the number of closed X-bins. -/
def close (b : Box) (cs : List Choice) (binDepth : ℕ) : Pass (Excluded b) := Id.run do
  let p := prepare b
  if h : p.empty.ok then
    return Pass.yes fun o hm _ _ _ ⟨s,sp,sup,_⟩ => (p.empty.sound h).false ⟨o,s,sp,sup,hm⟩
  let headSlice := slice p .head (by decide) b.m
  if h : headSlice.empty.ok then
    return Pass.yes fun o hm _ _ _ ⟨s,sp,sup,_⟩ => by
      obtain ⟨u,hg,hk⟩ := sup.head
      exact (headSlice.empty.sound h).false ⟨⟨o,s,sp,sup,hm⟩,u,hg,hk,(hg.headX hk) ▸ hm.1⟩
  let head := leaf p .head (by decide) b.m
  let tail := adaptiveCover p ⟨-p.w.i.hi,p.w.i.hi⟩ binDepth
  return tryChoices (useChoice p head tail) cs

inductive Axis | m | p | h | τ deriving Repr, DecidableEq
def halves (a : Axis) (b : Box) : Box × Box := match a with
  | .m => ({b with m:=b.m.left},{b with m:=b.m.right})
  | .p => ({b with p:=b.p.left},{b with p:=b.p.right})
  | .h => ({b with h:=b.h.left},{b with h:=b.h.right})
  | .τ => ({b with τ:=b.τ.left},{b with τ:=b.τ.right})

theorem halves_cover (a : Axis) {b : Box} {o : Outer} (h : b.Mem o) :
    (halves a b).1.Mem o ∨ (halves a b).2.Mem o := by
  obtain ⟨hm,hp,hh,hτ⟩ := h
  cases a <;> simp only [halves,Box.Mem]
  · rcases I.split_mem hm with h|h <;> simp_all
  · rcases I.split_mem hp with h|h <;> simp_all
  · rcases I.split_mem hh with h|h <;> simp_all
  · rcases I.split_mem hτ with h|h <;> simp_all

def splitAxis (b : Box) : Axis := Id.run do
  let a := 3*(b.m.hi-b.m.lo)
  let p := 2*(b.p.hi-b.p.lo)
  let h := 3*(b.h.hi-b.h.lo)
  let t := 2*(b.τ.hi-b.τ.lo)
  let best := max (max a p) (max h t)
  return if a = best then .m else if p = best then .p else if h = best then .h else .τ

def checker (b : Box) (cs : List Choice) : ℕ → Bool
  | 0 => (close b cs (autoBins b)).ok
  | d+1 => (close b cs (autoBins b)).ok ||
    let halves := halves (splitAxis b) b
    checker halves.1 cs d && checker halves.2 cs d

theorem checker_sound (b : Box) (cs : List Choice) (depth : ℕ)
    (ok : checker b cs depth = true) : Excluded b := by
  induction depth generalizing b with
  | zero => exact (close b cs (autoBins b)).proof ok
  | succ d ih =>
    simp only [checker,Bool.or_eq_true,Bool.and_eq_true] at ok
    rcases ok with h|⟨hl,hr⟩
    · exact (close b cs (autoBins b)).proof h
    · intro o hm
      rcases halves_cover (splitAxis b) hm with h|h
      · exact ih _ hl o h
      · exact ih _ hr o h

def rootBox : Box := ⟨⟨0,scale⟩,⟨-scale,scale⟩,⟨0,scale⟩,⟨0,(I.rat 1 3).hi⟩⟩

theorem domain_mem {o : Outer} (h : Domain o) : rootBox.Mem o := by
  obtain ⟨hm,hp,hh,hτ⟩ := h
  have u : (1:ℝ)/3 ≤ val (I.rat 1 3).hi := (I.rat_mem 1 (by decide : (0:ℤ)<3)).2
  exact ⟨by simpa [rootBox,I.Mem,val,scale] using hm,by simpa [rootBox,I.Mem,val,scale] using hp,
    by simpa [rootBox,I.Mem,val,scale] using hh,⟨by simpa [rootBox,val] using hτ.1,hτ.2.trans u⟩⟩
end B4
