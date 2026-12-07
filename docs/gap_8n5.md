# Lean certificate for the 8n/5 gap

Lean excludes solutions to the paper's equation (7) for every real `0 < t ≤ 3/8`
throughout `B4.VerifiedRegion`. This region occupies exactly
**2182426038215/2199023255552 (99.24524594%)** of the four-dimensional outer box.
The complement occupies **16597217337/2199023255552 (0.75475406%)**. The fractions
measure the geometric volume of the box union. [Exact volume audit](../b4/tools/audit_coverage.py)

## Region and assumptions

The outer domain is `[0,1] × [−1,1] × [0,1] × [0,1/3]` in coordinates
`(m, p, h, τ)`. Within that domain, the verified region is the union of

- the closed slab `τ ≥ 209715/1048576`, with the lower endpoint on the
  dyadic grid just below `1/5`
- the closed half `m ≤ 1/2`
- the 10,568 closed dyadic patches in `B4.certifiedBlocks`

The complement has `m > 1/2`, `τ < 209715/1048576`, and lies outside every
patch. The analytic reduction in §§1–6, including the Omori–Yau maximum principle,
Simons' identity, the trace constraints and PMD projections, is an explicit
hypothesis `B4.AnalyticReduction`. It supplies a witness to (7) at
`τ = 1/n` when `n < S ≤ 8n/5`. The two geometric implications also assume
`n < S`. Paper proof (Zenodo record 10.5281/zenodo.24866277) · [Lean results](../B4Lean/Results.lean)

For `3 ≤ n ≤ 5`, the slab covers the entire slice `τ = 1/n`, so the analytic
reduction suffices with `n < S`. The general implication additionally needs
`B4.ResidualCertificate n S` to exclude witnesses on the complement.
The covered fraction of the `n = 6` slice is `64945/65536` (99.09820557%).
The covered fraction of the limiting `τ = 0` face is `64339/65536`
(98.17352295%).

## Certificate replay

`System7` states equation (7) with common spectral data and a normalized
finite distribution of cubic group masses. `system7_scalar` derives the
fixed-dimensional necessary condition used by the checker. It allows the
group witness to vary with the multipliers while preserving the common
spectral data. Lean proves the endpoint bound, exact interval enclosures on
the integer grid of scale `2^22`, and the soundness of box exclusion and
closed bisection. [System](../B4Lean/System.lean) · [Checker](../B4Lean/Checker.lean)
· [Interval arithmetic](../B4Lean/Interval.lean)

Lean replayed 41 patch shards and 45 slab shards. The 359 slab subtrees are
joined in 30 modules with at most 12 joins each. The 19 small-m shards add
1,400 kernel checks and 1,687 references to proved patches. They use named
join lemmas within each shard and five assembly modules across shards. Each
join checks its two child boxes against the parent's exact bisection. Adding
the small-m half raises the certified volume from
`2181306159299/2199023255552` (99.19431974%) by
`279969729/549755813888` (0.05092620 percentage points).
[Join lemma](../B4Lean/Splice.lean) · [Patch sources](../B4Lean/Certificates)
· [Slab sources](../B4Lean/Slab) · [Small-m sources](../B4Lean/SmallM)

The certificate arithmetic uses `decide +kernel`. The axiom audit records
the dependencies of the main declarations. The original C++ hint trees and
the refined trees are retained with the generators.
[Certificates](certificates) · [Original packer](../b4/tools/pack_replay.py)
· [Small-m packer](../b4/tools/pack_small_m.py) · [Splice generator](../b4/tools/pack_splice.py)

## Local build

Lean and Mathlib are pinned to v4.36.0. With the Mathlib cache in place,
`sh tools/build_serial.sh` replays the project shards in dependency order.
The validation used `LEAN_NUM_THREADS=1`. The upper-slab splice built locally,
as did small-m Part00 (27.47 s) and Part02
(45.29 s). The small-m replay also ran on Vast with
six workers. The local build reused the other 17 portable artifacts from that
replay after verifying matching source and dependency checksums and checking
the restored artifacts against local Lake input hashes. The local sandbox
declined the `nice -n 15` priority adjustment.

```sh
env LEAN_NUM_THREADS=1 lake build
env LEAN_NUM_THREADS=1 lake env lean Axioms.lean > axioms.log 2>&1
python3 -B tools/audit_coverage.py
```

The cached default build took **2.54 s** and the axiom audit
took **2.53 s**. Module wall times below include Lake startup.
The timed supporting-module command was
`env LEAN_NUM_THREADS=1 lake build B4Lean.Certificate B4Lean.Checker B4Lean.Estimates B4Lean.Replay B4Lean.Coverage`
(3.04 s with cached dependencies). [Axiom output](../axioms.log)

## Exact statements

### `B4.System7`

Equation (7) of §5 with the support and spectral constraints of §§4–6. [Source](../B4Lean/System.lean)

```lean
def System7 (t : ℝ) (o : Outer) : Prop :=
  ∃ (s : Higher) (g : ℕ) (u : Fin g → Group) (mass : Fin g → ℝ),
    Spectral o s ∧ Support o s ∧ (∀ i, GroupFacts o s (u i)) ∧ (∀ i, 0 ≤ mass i) ∧
    ∑ i, mass i = 1 ∧
    ∀ L α N : ℝ, 0 ≤ L → L ≤ 2 → 0 ≤ α → α ≤ 4+4*L/3 →
      0 ≤ H o s t L α N + ∑ i, mass i * contribution o t L α N (u i)
```

### `B4.VerifiedRegion`

The precise domain of the Lean exclusion theorem. [Source](../B4Lean/Results.lean)

```lean
def VerifiedRegion (o : Outer) : Prop :=
  Domain o ∧ ((slabBox 5).Mem o ∨ o.m ≤ 1/2 ∨ CertifiedRegion o)
```

### `B4.AnalyticReduction`

Witness assumption from §§1–6 of the paper. [Source](../B4Lean/Certificate.lean)

```lean
def AnalyticReduction (n : ℕ) (S : ℝ) : Prop :=
  (n:ℝ) < S → S ≤ 8*(n:ℝ)/5 →
    ∃ o : Outer, o.τ = 1/(n:ℝ) ∧ System7 ((S-(n:ℝ))/S) o
```

### `B4.ResidualCertificate`

Remaining finite exclusion on the witness slice. [Source](../B4Lean/Results.lean)

```lean
def ResidualCertificate (n : ℕ) (S : ℝ) : Prop :=
  (n:ℝ) < S → S ≤ 8*(n:ℝ)/5 →
    ∀ o : Outer, Domain o → o.τ = 1/(n:ℝ) → ¬VerifiedRegion o →
      ¬System7 ((S-(n:ℝ))/S) o
```

### `B4.grouped_seven`

Expansion of (7) into the five cubic aggregate terms. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Certificate.lean)

```lean
theorem grouped_seven (o : Outer) (s : Higher) (t L α N : ℝ) {g : ℕ}
    (u : Fin g → Group) (w : Fin g → ℝ) :
    H o s t L α N + ∑ i, w i*contribution o t L α N (u i) =
    H o s t L α N + chi L α*(∑ i, w i*(u i).a) +
      2*linear o L α N*(∑ i, w i*(u i).c) - beta α*(∑ i, w i*(u i).z) +
      3*α*k*(∑ i, w i*(u i).D) - J t L*(∑ i, w i*((u i).X^2*(u i).D))
```

### `B4.system7_scalar`

Necessary fixed-dimensional condition from §5. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Checker.lean)

```lean
theorem system7_scalar {t : ℝ} {o : Outer} (h : System7 t o) : ScalarSystem7 t o
```

### `B4.common_upper`

Endpoint bound in §5 with the sign guard for the optional multiplier. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Estimates.lean)

```lean
theorem common_upper {o : Outer} {s : Higher} (sp : Spectral o s)
    {t L α N : ℝ} (ht : 0 < t) (he : t ≤ endpoint) (hg : guard o s L N ≤ 0) :
    H o s t L α N ≤ common o s L α N
```

### `B4.checker_sound`

Soundness of exclusion on a complete closed box. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Checker.lean)

```lean
theorem checker_sound (b : Box) (cs : List Choice) (depth : ℕ)
    (ok : checker b cs depth = true) : Excluded b
```

### `B4.replay_sound`

Soundness on the marked region of a hint tree. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Replay.lean)

```lean
theorem replay_sound {b : Box} {tree : PlanTree} (h : replay b tree = true)
    {o : Outer} (ho : CheckedRegion o b tree) {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) :
    ¬ScalarSystem7 t o
```

### `B4.upper_slab_certificate`

Scalar exclusion on the entire upper slab. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.UpperSlab` took 15.73 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/UpperSlab.lean)

```lean
theorem upper_slab_certificate : Excluded (slabBox 5)
```

### `B4.upper_slab_excluded`

Exclusion of (7) on the slab for the paper's cutoff τ ≥ 1/5. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.UpperSlab` took 15.73 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/UpperSlab.lean)

```lean
theorem upper_slab_excluded {o : Outer} (hτ : 1/5 ≤ o.τ) {t : ℝ}
    (ht : 0 < t) (he : t ≤ endpoint) : ¬System7 t o
```

### `B4.small_m_certificate`

Scalar exclusion on the entire m ≤ 1/2 half. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.SmallM` took 4.57 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/SmallM.lean)

```lean
theorem small_m_certificate : Excluded smallMBox
```

### `B4.finite_certificate`

Scalar exclusion on the union of the listed patches. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Coverage.lean)

```lean
theorem finite_certificate {o : Outer} (inside : CertifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o
```

### `B4.system7_excluded`

Exclusion of (7) on the listed patches. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Coverage.lean)

```lean
theorem system7_excluded {o : Outer} (inside : CertifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬System7 t o
```

### `B4.verifiedRegion_iff`

Real-coordinate characterization of the verified region. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.Results` took 6.10 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Results.lean)

```lean
theorem verifiedRegion_iff (o : Outer) : VerifiedRegion o ↔
    Domain o ∧ (209715/1048576 ≤ o.τ ∨ o.m ≤ 1/2 ∨ CertifiedRegion o)
```

### `B4.no_scalar_system7`

Scalar exclusion throughout the verified region. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.Results` took 6.10 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Results.lean)

```lean
theorem no_scalar_system7 {o : Outer} (inside : VerifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o
```

### `B4.no_system7`

Exclusion of (7) throughout the verified region for all allowed t. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.Results` took 6.10 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Results.lean)

```lean
theorem no_system7 {o : Outer} (inside : VerifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬System7 t o
```

### `B4.no_system7_endpoint`

Exclusion of (7) at t = 3/8 throughout the verified region. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.Results` took 6.10 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Results.lean)

```lean
theorem no_system7_endpoint {o : Outer} (inside : VerifiedRegion o) : ¬System7 (3/8) o
```

### `gap_8n5_three_to_five`

Geometric implication for dimensions 3 through 5 under the analytic hypothesis. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.Results` took 6.10 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Results.lean)

```lean
theorem gap_8n5_three_to_five {n : ℕ} {S : ℝ} (h3 : 3 ≤ n) (h5 : n ≤ 5)
    (hSn : (n:ℝ) < S) (reduce : AnalyticReduction n S) : 8*(n:ℝ)/5 < S
```

### `gap_8n5_conditional`

General implication under both the analytic and residual hypotheses. Module build `env LEAN_NUM_THREADS=1 lake build B4Lean.Results` took 6.10 s. Axioms `[propext, Classical.choice, Quot.sound]`. [Source](../B4Lean/Results.lean)

```lean
theorem gap_8n5_conditional {n : ℕ} {S : ℝ} (hSn : (n:ℝ) < S)
    (reduce : AnalyticReduction n S) (remaining : ResidualCertificate n S) :
    8*(n:ℝ)/5 < S
```
