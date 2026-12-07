import B5Lean.Search

namespace B5

/-- Horizontal image of a cyclic array in CRT coordinates. If translating the
column against mask w yields v(i) * P(j), and v recovers the same image P,
the weighted sum of the original correlations gives the autocorrelation of P. -/
theorem projected_norm {q m : ℕ} [NeZero q] [NeZero m] [NeZero (q*m)]
    (hc : q.Coprime m) {A : Coeff (q*m)} {k : ℤ} (hA : HasNorm A k)
    (w v : Coeff q) (P : Coeff m) (hw : w 0 = 1)
    (hcol : ∀ j, ∑ i, v i * A ((ZMod.chineseRemainder hc).symm (i,j)) = P j)
    (eigen : ∀ i j, ∑ c, w c * A ((ZMod.chineseRemainder hc).symm (i+c,j)) = v i * P j) :
    HasNorm P k := by
  let E := ZMod.chineseRemainder hc
  let F := fun (i : ZMod q) (j : ZMod m) => A (E.symm (i,j))
  change ∀ j, ∑ i, v i * F i j = P j at hcol
  intro s
  have hcorr (c : ZMod q) : (∑ j, ∑ i, F i j * F (i+c) (j+s)) =
      if (c,s) = (0,0) then k else 0 := by
    rw [Finset.sum_comm]
    have h := hA (E.symm (c,s))
    unfold corr at h
    rw [← E.symm.toEquiv.sum_comp (fun g => A g * A (g + E.symm (c,s))), Fintype.sum_prod_type] at h
    simpa [F, ← map_add, Prod.mk_add_mk] using h
  calc
    corr P s = ∑ j, ∑ i, F i j * (v i * P (j+s)) := by
      unfold corr
      apply Finset.sum_congr rfl
      intro j _
      rw [← hcol j, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = ∑ j, ∑ i, ∑ c, w c * (F i j * F (i+c) (j+s)) := by
      apply Finset.sum_congr rfl
      intro j _
      apply Finset.sum_congr rfl
      intro i _
      rw [← eigen, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro c _
      change F i j * (w c * F (i+c) (j+s)) = _
      ring
    _ = ∑ c, w c * (∑ j, ∑ i, F i j * F (i+c) (j+s)) := by
      simp_rw [Finset.mul_sum]
      conv_rhs => rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.sum_comm]
    _ = _ := by
      simp_rw [hcorr]
      by_cases hs : s = 0 <;> simp [hs, Prod.ext_iff, hw, mul_ite]

def column {q m : ℕ} (hc : q.Coprime m) (A : Coeff (q*m)) (i : ZMod q) (j : ZMod m) : ℤ :=
  A ((ZMod.chineseRemainder hc).symm (i,j))

theorem column_pow {q m : ℕ} (hc : q.Coprime m) {A : Coeff (q*m)} (h : Fixed 3 A)
    (d : ℕ) (i : ZMod q) (j : ZMod m) :
    column hc A (3^d*i) (3^d*j) = column hc A i j := by
  let E := (ZMod.chineseRemainder hc).symm
  change A (E ((3 : ZMod q × ZMod m)^d * (i,j))) = A (E (i,j))
  rw [map_mul, map_pow, map_ofNat]
  exact Search.fixed_pow h d _

end B5
