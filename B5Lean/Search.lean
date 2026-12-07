import B5Lean.Basic

namespace B5
namespace Search

/-- A representative and the number of successive multiplier powers to visit. -/
abbrev Orbit (n : ℕ) := ZMod n × ℕ

def points {n : ℕ} (t : ZMod n) (o : Orbit n) : List (ZMod n) :=
  (List.range o.2).map fun i => t^i * o.1

def support {n : ℕ} (t : ZMod n) (os : List (Orbit n)) := os.flatMap (points t)

theorem fixed_pow {n : ℕ} {A : Coeff n} {t : ZMod n} (h : Fixed t A)
    (i : ℕ) (g : ZMod n) : A (t^i * g) = A g := by
  induction i with
  | zero => simp
  | succ i ih => simpa [pow_succ', mul_assoc] using (h (t^i*g)).trans ih

def moment {n : ℕ} (A : Coeff n) (f : ℤ → ℤ) (os : List (Orbit n)) : ℤ :=
  (os.map fun o => (o.2 : ℤ) * f (A o.1)).sum

theorem moment_eq {n : ℕ} {A : Coeff n} {t : ZMod n} (h : Fixed t A)
    (f : ℤ → ℤ) (os : List (Orbit n)) :
    moment A f os = ((support t os).map (fun g => f (A g))).sum := by
  induction os with
  | nil => rfl
  | cons o os ih =>
    simp [moment, support, points, List.map_map, Function.comp_def, fixed_pow h]
    exact ih

theorem sum_eq_moment {n : ℕ} {A : Coeff n} {t : ZMod n} (h : Fixed t A)
    (f : ℤ → ℤ) (os : List (Orbit n)) (hn : (support t os).Nodup) :
    ∑ g ∈ (support t os).toFinset, f (A g) = moment A f os := by
  rw [moment_eq h, List.sum_toFinset _ hn]

def covered {n : ℕ} [NeZero n] (t : ZMod n) (os : List (Orbit n)) : Bool :=
  (support t os).Nodup && (support t os).toFinset == Finset.univ

theorem total {n : ℕ} [NeZero n] {A : Coeff n} {t : ZMod n} {os : List (Orbit n)}
    (hc : covered t os) (h : Fixed t A) (f : ℤ → ℤ) : ∑ g, f (A g) = moment A f os := by
  obtain ⟨hn, hu⟩ : (support t os).Nodup ∧ (support t os).toFinset = Finset.univ := by
    simpa [covered] using hc
  rw [← hu, sum_eq_moment h f os hn]

/-- DFS over orbit values. Skip a branch once its energy cost exceeds the remaining budget.
The continuation receives the residual energy, the accumulated sum, and the reversed prefix. -/
def walk {n : ℕ} (choices : List ℤ) (k : ℤ → ℤ → List ℤ → Bool) :
    List (Orbit n) → ℤ → ℤ → List ℤ → Bool
  | [], e, a, xs => k e a xs
  | o :: os, e, a, xs => choices.all fun v =>
    let cost := (o.2 : ℤ) * v^2
    decide (e < cost) || walk choices k os (e-cost) (a+o.2*v) (v::xs)

theorem walk_sound {n : ℕ} {choices : List ℤ} {k : ℤ → ℤ → List ℤ → Bool}
    (A : Coeff n) (hb : ∀ g, A g ∈ choices) (os : List (Orbit n))
    (e a : ℤ) (xs : List ℤ) (he : moment A (·^2) os ≤ e)
    (hc : walk choices k os e a xs) :
    k (e - moment A (·^2) os) (a + moment A id os) ((os.map (A ·.1)).reverse ++ xs) := by
  induction os generalizing e a xs with
  | nil => simpa [walk, moment] using hc
  | cons o os ih =>
    have hs := List.all_eq_true.mp hc (A o.1) (hb o.1)
    have hn : 0 ≤ moment A (·^2) os := List.sum_nonneg (by
      intro x hx
      obtain ⟨p, _, rfl⟩ := List.mem_map.mp hx
      positivity)
    change (o.2 : ℤ) * A o.1 ^ 2 + moment A (·^2) os ≤ e at he
    simp only [moment, List.map_cons, List.sum_cons]
    have hcost : ¬ e < (o.2 : ℤ) * A o.1 ^ 2 := by linarith only [he, hn]
    simp only [hcost, decide_false, Bool.false_or] at hs
    have hh := ih (e - o.2 * A o.1 ^ 2) (a + o.2 * A o.1) (A o.1 :: xs)
      (by linarith only [he]) hs
    simpa only [moment, id_eq, List.reverse_cons, List.append_assoc, List.cons_append,
      List.nil_append, sub_sub, add_assoc] using hh

def choices (b : ℕ) : List ℤ := (List.range (2*b+1)).map fun (i : ℕ) => (i : ℤ) - (b : ℤ)

theorem mem_choices {b : ℕ} {v : ℤ} (h : |v| ≤ (b : ℤ)) : v ∈ choices b := by
  have hh := abs_le.mp h
  unfold choices
  apply List.mem_map.mpr
  refine ⟨(v+b).toNat, ?_, ?_⟩
  · rw [List.mem_range]
    omega
  · omega

end Search
end B5
