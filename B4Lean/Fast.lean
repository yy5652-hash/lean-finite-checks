import B4Lean.Multiplier

namespace B4

def Slice.data {b : Box} {k : Kind} {i : I} (s : Slice b k i) : SliceData :=
  ⟨s.x.i,s.r.i,s.V.i,s.base.i,s.weight.i,s.small.i,s.ratio.i⟩

def Trial.input {b : Box} {c : Choice} {cap : ℤ} (p : Prepared b) (t : Trial b c cap) : RowInput :=
  ⟨p.m.i,t.w.i,t.L.i,t.α.i,t.β.i,t.χ.i,t.lin.i,t.common.i⟩

def fastRow {b : Box} {c : Choice} {kind : Kind} (hk : kind ≠ .distinct) {cell : I}
    {cap : ℤ} (p : Prepared b) (t : Trial b c cap) (s : Slice b kind cell) (q : Mix) :
    Pass (∀ z : Row b kind cell, Wins c z.o z.s z.u) := Id.run do
  let ok := calcRow (t.input p) s.data (I.rat q.n q.d)
  return ⟨ok,fun h => (rowTest hk p t s q).proof (by
    let bb := I.sub t.β.i (I.divN (I.mul (I.rat q.n q.d) t.χ.i) 2)
    by_cases hp : 0 < bb.lo
    · change Pass.ok (if _ : 0 < bb.lo then _ else _) = true
      rw [dif_pos hp]
      unfold ok calcRow at h
      simp only [Id.run,pure,bind] at h
      change (if bb.lo ≤ 0 then false else _) = true at h
      rw [if_neg (not_le.mpr hp)] at h
      exact h
    · change Pass.ok (if _ : 0 < bb.lo then _ else _) = true
      rw [dif_neg hp]
      change (if bb.lo ≤ 0 then false else _) = true at h
      rw [if_pos (le_of_not_gt hp)] at h
      contradiction)⟩
end B4
