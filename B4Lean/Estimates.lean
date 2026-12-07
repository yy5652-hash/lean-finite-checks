import B4Lean.System

namespace B4
noncomputable section

/-- The sign guard used for optional nonzero N. -/
def guard (o : Outer) (s : Higher) (L N : ℝ) :=
  (L^2/2-3/2-L)*o.v+extra o s L N

theorem zero_guard {o : Outer} {s : Higher} (sp : Spectral o s) {L : ℝ}
    (hL : 0 ≤ L) (hu : L ≤ 2) : guard o s L 0 ≤ 0 := by
  simp [guard,extra]
  exact mul_nonpos_of_nonpos_of_nonneg (by nlinarith [mul_nonneg hL (sub_nonneg.mpr hu)]) sp.vnonneg

/-- Regroup the common v before interval evaluation, as in check_gap.cpp. -/
def specTerm (o : Outer) (s : Higher) (L α : ℝ) :=
  min ((α-(3/2+L-L^2/2)*(8/3))*o.v)
      ((α-(3/2+L-L^2/6)*(8/3))*o.v+16/9*L^2*s.W)

def common (o : Outer) (s : Higher) (L α N : ℝ) :=
  -(1/4)+α*(1-k)*o.p^2+specTerm o s L α+(α-3-2*L)*o.τ+
  o.τ*((9/4)*o.τ-4*(L*o.v+N*o.p)-(64/9)*(L*o.v+N*o.p)^2)/(1+4*o.τ)
  +(8/3)*extra o s L N

private theorem H_expanded {o : Outer} {s : Higher} {t : ℝ} (ht : 0 < t)
    (hτ : 0 ≤ o.τ) (L α N : ℝ) :
    H o s t L α N =
    (2+6*o.τ^2/(1+4*o.τ))*t+
    (-1+α*(1-k)*o.p^2+α*o.v+(α-3-2*L)*o.τ-4*o.τ*(L*o.v+N*o.p)/(1+4*o.τ))+
    (L^2*((o.v+4*s.W)/6)-(3/2+L)*o.v+extra o s L N-
      (8/3)*o.τ*(L*o.v+N*o.p)^2/(1+4*o.τ))/t := by
  have h : 0 < 1+4*o.τ := by positivity
  unfold H
  field_simp
  <;> ring

theorem common_upper {o : Outer} {s : Higher} (sp : Spectral o s)
    {t L α N : ℝ} (ht : 0 < t) (he : t ≤ endpoint) (hg : guard o s L N ≤ 0) :
    H o s t L α N ≤ common o s L α N := by
  have hτ := sp.domain.2.2.2.1
  have hd : 0 < 1+4*o.τ := by positivity
  have hw := mul_le_mul_of_nonneg_left sp.Whalf (sq_nonneg L)
  have hs : (α-(3/2+L-L^2/6)*(8/3))*o.v+16/9*L^2*s.W ≤
      (α-(3/2+L-L^2/2)*(8/3))*o.v := by nlinarith only [hw]
  have hn : L^2*((o.v+4*s.W)/6)-(3/2+L)*o.v+extra o s L N-
      (8/3)*o.τ*(L*o.v+N*o.p)^2/(1+4*o.τ) ≤ 0 := by
    apply sub_nonpos.mpr
    apply le_trans _ (show 0 ≤ (8/3:ℝ)*o.τ*(L*o.v+N*o.p)^2/(1+4*o.τ) by positivity)
    unfold guard at hg; nlinarith only [hg,hw]
  calc
    H o s t L α N ≤ H o s endpoint L α N := by
      rw [H_expanded ht hτ,H_expanded (show 0 < endpoint by norm_num [endpoint]) hτ]
      apply add_le_add (add_le_add (mul_le_mul_of_nonneg_left he (by positivity)) (le_refl _))
      simpa only [div_eq_mul_inv] using mul_le_mul_of_nonpos_left (inv_anti₀ ht he) hn
    _ = common o s L α N := by
      unfold H common specTerm endpoint
      rw [min_eq_right hs]
      field_simp
      <;> ring

theorem J_lower {t L : ℝ} (ht : 0 < t) (he : t ≤ endpoint) :
    (2/3)*(3+L)^2 ≤ J t L := by
  unfold J
  apply (le_div_iff₀ (by positivity)).mpr
  unfold endpoint at he
  nlinarith only [mul_nonneg (sq_nonneg (3+L)) (sub_nonneg.mpr he)]

def center (lin χ β m w X q : ℝ) := (lin+χ*((1-q)*(m-w)-q*X)/2)/(β-q*χ/2)
def rowConst (χ β m w X q c : ℝ) :=
  (β-q*χ/2)*c^2/3 + χ*((1-q)*m*w+q*X^2/2-(1-q)*(m-X)*(X+w)/3)

theorem distinct_upper {o : Outer} {s : Higher} {u : Group} (g : GroupFacts o s u)
    (hd : u.kind = .distinct) (w : ℝ) (hl : s.negWidth ≤ w) (hu : w ≤ o.w) (t L α N : ℝ) (hc : 0 ≤ chi L α) (hb : 0 < beta α) :
    contribution o t L α N u ≤ min
      (chi L α*o.m*w+beta α*((linear o L α N+chi L α*(o.m-w)/2)/beta α)^2/3)
      (chi L α*o.mass₃/3+(linear o L α N)^2/(3*beta α)) := by
  unfold contribution
  rw [g.distinctD hd]; simp only [mul_zero,add_zero]
  generalize linear o L α N = l
  generalize chi L α = c at *
  generalize beta α = b at *
  apply le_min
  · have h := mul_nonneg hb.le (g.variance ((l+c*(o.m-w)/2)/b))
    have a := mul_le_mul_of_nonneg_left (g.secant w hl hu) hc
    field_simp at h ⊢
    nlinarith [mul_le_mul_of_nonneg_right a hb.le]
  · have h := mul_nonneg hb.le (g.variance (l/b))
    have a := mul_le_mul_of_nonneg_left (g.distinctMass hd) hc
    field_simp at h ⊢
    nlinarith [mul_le_mul_of_nonneg_right a hb.le]

/-- The coefficient bound retains the sharper norm bound even in the negative-square
alternative. No division by V is used in the theorem, including when V=0. -/
theorem row_upper {o : Outer} {s : Higher} {u : Group} (g : GroupFacts o s u)
    (hr : u.kind ≠ .distinct) (w : ℝ) (hl : s.negWidth ≤ w) (hu : w ≤ o.w) {t L α N q : ℝ} (ht : 0 < t) (he : t ≤ endpoint)
    (hc : 0 ≤ chi L α) (hq : 0 ≤ q) (hq' : q ≤ 1) (hb : 0 < beta α-q*chi L α/2)
    {small ratio : ℝ} (hsmall : 3*u.D ≤ small) (hRatio : 0 ≤ ratio)
    (hfrac : 3*u.D ≤ ratio*o.V u.X) :
    let b := beta α-q*chi L α/2
    let c := center (linear o L α N) (chi L α) (beta α) o.m w u.X q
    let A := 3*α*k-4*b*o.weight u.X-(2/3)*(3+L)^2*u.X^2
    contribution o t L α N u ≤ rowConst (chi L α) (beta α) o.m w u.X q c+
      max 0 (min (max 0 (A*o.V u.X-b*(o.base u.X-c)^2)*ratio) (max 0 A*small))/3 := by
  dsimp only
  let b := beta α-q*chi L α/2
  let c := center (linear o L α N) (chi L α) (beta α) o.m w u.X q
  let E := (u.z-2*c*u.c+c^2/3)-4*o.weight u.X*u.D
  let A := 3*α*k-4*b*o.weight u.X-(2/3)*(3+L)^2*u.X^2
  have hd := g.Dnonneg
  have hb' : 0 ≤ b := hb.le
  have hE : 0 ≤ E := sub_nonneg.mpr (g.trace hr c)
  have hV := g.norm hr
  have hV0 : 0 ≤ o.V u.X := by linarith
  have hC : c*b = linear o L α N+chi L α*((1-q)*(o.m-w)-q*u.X)/2 :=
    div_mul_cancel₀ _ hb.ne'
  have hJ := mul_le_mul_of_nonneg_right (J_lower (L:=L) ht he) (mul_nonneg (sq_nonneg u.X) hd)
  have ha := mul_le_mul_of_nonneg_left (g.rowSecant hr w hl hu) (mul_nonneg hc (sub_nonneg.mpr hq'))
  have hid := congrArg (fun x : ℝ => chi L α*q*x) (g.rowIdentity hr)
  have main : contribution o t L α N u ≤ rowConst (chi L α) (beta α) o.m w u.X q c+A*u.D-b*E := by
    unfold contribution rowConst
    dsimp only [A,E]
    have heq := congrArg (fun x : ℝ => 2*x*u.c) hC
    try dsimp only at heq hid
    dsimp only [b] at *
    linarith only [hJ,ha,hid,heq]
  let coarse := A*o.V u.X-b*(o.base u.X-c)^2
  have hsch := mul_le_mul_of_nonneg_left (g.schur hr c) hb.le
  have hcoarse : (A*u.D-b*E)*o.V u.X ≤ coarse*u.D := by
    dsimp only [E,coarse,b] at *; linarith only [hsch]
  have first : 3*(A*u.D-b*E) ≤ max 0 coarse*ratio := by
    by_cases hv : o.V u.X = 0
    · have hz : u.D = 0 := by linarith
      rw [hz,mul_zero]
      nlinarith only [mul_nonneg hb' hE,mul_nonneg (le_max_left 0 coarse) hRatio]
    · apply le_of_mul_le_mul_right _ (lt_of_le_of_ne hV0 (Ne.symm hv))
      have h₁ := mul_le_mul_of_nonneg_right (le_max_right 0 coarse) hd
      have h₂ := mul_le_mul_of_nonneg_left hfrac (le_max_left 0 coarse)
      linarith only [hcoarse,h₁,h₂]
  have second : 3*(A*u.D-b*E) ≤ max 0 A*small := by
    have h₁ := mul_le_mul_of_nonneg_right (le_max_right 0 A) hd
    have h₂ := mul_le_mul_of_nonneg_left hsmall (le_max_left 0 A)
    nlinarith only [h₁,h₂,mul_nonneg hb' hE]
  have h := (le_min first second).trans (le_max_right 0 _)
  change _ ≤ rowConst _ _ _ _ _ _ c+max 0 (min (max 0 coarse*ratio) (max 0 A*small))/3
  linarith only [main,h]

end
end B4
