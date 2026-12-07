# Chen primes in short intervals

This Lean 4.36.0 / Mathlib 4.36.0 project checks the finite computations for the three public papers below. The analytic sieve, its estimates and Dirichlet GRH enter only through the explicitly parameterized large-window theorems.

## Finite statements

All ranges in this table consist of integers. Both signs are formalized. For the negative shift add 2 to the exclusive chain endpoint in the table. The definitions of the three endpoints give their exact integer values in the source.

| Paper and theorem | Interval for the witness | First n for +2 / −2 | Last bound | Evidence |
|---|---|---:|---|---|
| B1, Theorem 3, ratio 101/100 | (n, 1.01n] | 5,584 / 5,584 | [B1.last](../BCLean/B1/All.lean), exclusive | Both shifts with the factor bound. 77,386 certified twin pairs from 1,009,991, plus the small range. |
| B2, Theorem 2(i) | (n, 1.001n] | 143,928 / 158,393 | [B2Ratio.last](../BCLean/B2Ratio/All.lean), exclusive | 476,538 certified twin pairs from 8,007,869, plus two small ranges. |
| B2, Theorem 2(ii) | (n, 1.001n] | 227,766 / 212,459 | Same endpoint | Same chain, with the factor bound and separate small ranges. |
| B2, Theorem 3 | (n − n/log n, n] | 2 / 5 | [B2Log.last](../BCLean/B2Log/All.lean), exclusive | 105,545 certified twin pairs from 8,461,511, plus the small ranges, with the factor bound. |
| B3, Theorem 2(i,ii) and Appendix A | (n − n^0.99, n] | 2 / 5 | 1,000,000 inclusive | Both shifts, with the factor bound. Lean checks the integer inequality at every n. |
| B3, Theorem 2(iv) | Same window | 3 / 5 | 1,100,000 inclusive | A prime companion throughout this finite range also satisfies the distinct-factor convention. |

`P2 m` means prime or a product of two primes, allowing squares. `ChenPrime p` uses the positive shift. `Good s r p` requires a prime p with its shifted companion in P2. Setting r to true also requires every prime divisor q of the companion to satisfy p < q^10. `rough_iff` identifies this test with q > p^(1/10) over the reals. `Found` quantifies the witness p. `Ratio d` expresses the strict lower and closed upper endpoints by integer cross multiplication, with the real form in `ratio_iff`. The distinct-primes variant has its own predicate, `DistinctP2`. At n = 2 the positive-shift witness is 2 and its companion is 4.

The B1 result covers the 1.01 row for shifts ±2. The paper also studies other ratios, even shifts and sums of primes. The B2 thresholds come from the last entries of the published exception lists. This project verifies coverage from those thresholds and the boundary failures. Reproducing the complete lists and their counts below the thresholds is outside the statements here. [B1, Zenodo 24727767](https://doi.org/10.5281/zenodo.24727767) · [B2, Zenodo 24867985](https://doi.org/10.5281/zenodo.24867985) · [B3, Zenodo 24868464](https://doi.org/10.5281/zenodo.24868464)

## How the checks imply coverage

Each chain row supplies p and the two BLS certificates for p and p+2. The public chains include small prime keys other than 2 and 3. The generic library checks the primality of each key, its modular witness, the known part of N−1, the cube bound and the discriminant test. `blsCheck_sound` proves that acceptance implies primality.

`segment_sound` proves that every integer between a segment's declared endpoints lies between two certified twin pairs satisfying its gap predicate. The endpoints belong to the checked data. Neighboring modules repeat one endpoint and `Covered.join` proves coverage across the join. Each module checks at most 20,000 new edges. For the logarithmic chain, `log_bits` bounds log n by 0.6932 times the bit length. The integer gap test then places the preceding pair in the required open-left interval for both shifts.

The small-range generator proposes blocks and factorizations. Lean checks the shared boundaries, primality, multiplication and roughness. The ratio and log tests bound an entire block. For B3, `thetaBlock` checks (n−p)^100 < n^99 separately for every n and `theta_iff` proves its equivalence with the real inequality for p ≤ n. The additional distinct-prime check uses twin witnesses with a conservative endpoint test.

## Analytic inputs and the middle range

The top-level theorems take the following consequences of the cited GRH-dependent results as hypotheses. They specialize the real analytic results to the arguments and shifts actually used. A proof of GRH alone is insufficient to instantiate these arguments here; one must supply the corresponding sieve result.

| Input | Source and domain |
|---|---|
| `RatioAnalytic 100 388` | B1 Theorem 1, Table 1, existence in the open ratio window for log X ≥ 388, specialized to X = 1.01n. The finite chain reaches past exp(780). |
| `RatioAnalytic 1000 491` | B2 Theorem 4, B1 Table 1, ratio window for log X ≥ 491, specialized to X = 1.001n. |
| `LogAnalytic` | B2 Theorem 4, B1 Table 1, open logarithmic window for log n ≥ 457. |
| `ThetaAnalytic` | B3 Theorem 3 at X = n for log n ≥ 455, with a prime or a product of two distinct primes and the factor bound. |

`exp_bounds` proves exp(780) < 2^1130, exp(491) < 2^709, exp(457) < 2^660 and exp(455) < 2^657 from Mathlib's lower bound on log 2. For B3 above the exhaustive range and below log n = 455, the proof uses the finite B1 result at floor(100n/101). Its witness satisfies 101(n−p) < n. Since n < 2^657 ≤ 101^100, raising to the 100th power proves (n−p)^100 < n^99. The distinct-prime bridge uses certified twin pairs once the floor exceeds the first B1 chain entry. Neither bridge requires any analytic hypothesis.

## Reproduction

Use the pinned Lean toolchain and prebuilt Mathlib. From the project root, `./verify.sh` builds the project modules in order, runs `lake build` and writes the separate axiom audit to [axioms.log](../axioms.log). It uses one Lean thread and runs one module build at a time. It requests nice level 15 where supported. The two final commands in a sandbox that rejects setpriority are

```sh
env LEAN_NUM_THREADS=1 lake build
env LEAN_NUM_THREADS=1 lake env lean Axioms.lean > axioms.log 2>&1
```

All data modules are included. Regeneration takes only Python's standard library and the public supplements. With the paths below set to the extracted public sources,

```sh
python3 gen_chains.py B1 "$B1_ANC/chain/chain.txt.gz"
python3 gen_chains.py B2Ratio "$B2_SUPPLEMENT/chains/chain_1001_1000.txt.gz"
python3 gen_chains.py B2Log "$B2_SUPPLEMENT/chains/chain_nlogn.txt.gz"
for family in B1 B3 B2Ratio B2Log B3Distinct; do python3 gen_small.py "$family"; done
```

| Public gzip | SHA-256 of compressed bytes |
|---|---|
| chain.txt.gz | `235eeb447d5b003a560f185ff0fbd9a20093183405bc2dcd50377184da4186c7` |
| chain_1001_1000.txt.gz | `a39684fad11e4c626476088e0d63eec402d9a4147e3d6f381a0df4c8b56fd922` |
| chain_nlogn.txt.gz | `e3294428ca4f6e9d6fe030b0c79f75e2b23b35f92f8a79953588e0670104f035` |

## Exact Lean statements

The declarations below are copied from their source namespaces. Only declarations with an explicit analytic argument assume a paper result.

### BLS and generic interval checking

```lean
namespace BC.BLS

theorem bls_prime {N F : ℕ} (hN : 1 < N) (hf : 1 < F) (hF : F ∣ N - 1)
    (hcube : N ≤ F ^ 3)
    (wits : ∀ q : ℕ, q.Prime → q ∣ F → ∃ w, Witness N q w)
    (test : N < F ^ 2 ∨ ∃ c₁ c₂ : ℕ, c₁ < F ∧
      N = c₂ * F ^ 2 + c₁ * F + 1 ∧ NonSquareDisc c₁ c₂) : N.Prime

theorem blsCheck_sound {N : ℕ} {wits : List (ℕ × ℕ)} :
    blsCheck N wits = true → N.Prime

end BC.BLS

namespace BC

theorem segment_sound {g : Gap} {lo hi : ℕ} {data : String}
    (h : segment g lo hi data = true) : Covered g lo hi

theorem Covered.join {g : Gap} {a b c : ℕ} (u : Covered g a b) (v : Covered g b c) :
    Covered g a c

theorem small_sound {s : Shift} {r : Bool} {test : BlockTest} {window : ℕ → ℕ → Prop}
    {lo hi : ℕ} {data : String} (h : small s r test lo hi data = true)
    (valid : ∀ {l u p n}, test l u p = true → l ≤ n → n < u → window n p) :
    ∀ n, lo ≤ n → n < hi → Found s r window n

end BC
```

### B1, Theorem 3, ratio 101/100

```lean
namespace BC.B1

theorem covered : Covered (ratioGap 100) 1009991 last

theorem endpoint : 2^1130 ≤ last

end BC.B1

namespace BC

theorem b1_finite (s : Shift) {n : ℕ} (hn : 5584 ≤ n) (hu : n < B1.last+s.offset) :
    Found s true (Ratio 100) n

theorem b1_last_exception (s : Shift) : ¬ Found s false (Ratio 100) 5583

theorem b1_all (analytic : RatioAnalytic 100 388) (s : Shift) {n : ℕ} (hn : 5584 ≤ n) :
    Found s true (Ratio 100) n

end BC
```

### B2, Theorems 2 and 3

```lean
namespace BC.B2Ratio

theorem covered : Covered (ratioGap 1000) 8007869 last

theorem endpoint : 2^709 ≤ last

end BC.B2Ratio

namespace BC.B2Log

theorem covered : Covered (logGap) 8461511 last

theorem endpoint : 2^660 ≤ last

end BC.B2Log

namespace BC

theorem b2_ratio_finite (s : Shift) (r : Bool) {n : ℕ} (hn : ratioStart s r ≤ n)
    (hu : n < B2Ratio.last+s.offset) : Found s r (Ratio 1000) n

theorem b2_ratio_last_exception (s : Shift) (r : Bool) :
    ¬ Found s r (Ratio 1000) (ratioStart s r - 1)

theorem b2_ratio_all (analytic : RatioAnalytic 1000 491) (s : Shift) (r : Bool) {n : ℕ}
    (hn : ratioStart s r ≤ n) : Found s r (Ratio 1000) n

theorem b2_log_finite (s : Shift) {n : ℕ} (hn : backStart s ≤ n)
    (hu : n < B2Log.last+s.offset) : Found s true LogWindow n

theorem b2_log_all (analytic : LogAnalytic) (s : Shift) {n : ℕ} (hn : backStart s ≤ n) :
    Found s true LogWindow n

end BC
```

### B3, Theorem 2 and Appendix A

```lean
namespace BC

theorem theta_iff {n p : ℕ} (h : p ≤ n) :
    (n-p)^100 < n^99 ↔ (n:ℝ) - (n:ℝ)^(99/100:ℝ) < p

theorem b3_finite (s : Shift) {n : ℕ} (hn : backStart s ≤ n) (hu : n ≤ 1000000) :
    Found s true ThetaWindow n

theorem b3_bridge (s : Shift) {n : ℕ} (hn : 1000000 < n) (hl : Real.log n < 455) :
    Found s true ThetaWindow n

theorem b3_all (analytic : ThetaAnalytic) (s : Shift) {n : ℕ} (hn : backStart s ≤ n) :
    Found s true ThetaWindow n

theorem b3_distinct_finite (s : Shift) {n : ℕ} (hn : distinctStart s ≤ n) (hu : n ≤ 1100000) :
    ∃ p, Good s true p ∧ (s.other p).Prime ∧ ThetaWindow n p

theorem b3_distinct_all (analytic : ThetaAnalytic) (s : Shift) {n : ℕ} (hn : distinctStart s ≤ n) :
    ∃ p, Good s true p ∧ DistinctP2 (s.other p) ∧ ThetaWindow n p

theorem back_exceptions (s : Shift) {n p : ℕ} (hn : n < backStart s) (hp : p ≤ n) :
    ¬ Good s false p

theorem two_distinct_exception {p : ℕ} (hp : p.Prime) (hu : p ≤ 2) :
    ¬ DistinctP2 (p+2)

end BC
```

### The numeric cutovers

```lean
namespace BC

theorem exp_bounds :
    Real.exp 780 < (2:ℝ)^1130 ∧ Real.exp 491 < (2:ℝ)^709 ∧
    Real.exp 457 < (2:ℝ)^660 ∧ Real.exp 455 < (2:ℝ)^657

end BC
```

## Axioms and timings

The audit below comes from `#print axioms` for each declaration. This toolchain's built-in `native_decide` creates a separate compiler-trust axiom for each successful closed computation. The audit contains 52 such names. Lean 4.36 prints them with the suffix `_native.native_decide.ax_…`. The literal axiom names `Lean.ofReduceBool` and `Lean.trustCompiler` listed in the shared rules belong to other toolchain conventions. A literal name-only whitelist containing those names would reject these native proofs. There are no hand-written axiom declarations. The independent soundness proofs do not rely on native evaluation.

In the table, P = `propext`, C = `Classical.choice`, Q = `Quot.sound`. The numbers identify the exact native axioms in the key below. The raw, unabridged output is in [axioms.log](../axioms.log).

| Audited theorem | Logical axioms | Native axiom IDs |
|---|---|---|
| `BC.BLS.pocklington` | P, C, Q | — |
| `BC.BLS.cube_root_step` | P, C, Q | — |
| `BC.BLS.bls_prime` | P, C, Q | — |
| `BC.BLS.blsCheck_sound` | P, C, Q | — |
| `BC.segment_sound` | P, C, Q | — |
| `BC.Covered.join` | P, Q | — |
| `BC.small_sound` | P, C, Q | — |
| `BC.chenPrime_iff` | P | — |
| `BC.ratio_iff` | P, C, Q | — |
| `BC.rough_iff` | P, C, Q | — |
| `BC.theta_iff` | P, C, Q | — |
| `BC.log_bits` | P, C, Q | — |
| `BC.exp_bounds` | P, C, Q | — |
| `BC.B1.covered` | P, C, Q | 1–4 |
| `BC.B1.endpoint` | P | — |
| `BC.b1_finite` | P, C, Q | 1–6 |
| `BC.b1_last_exception` | P, C, Q | 47–48 |
| `BC.b1_all` | P, C, Q | 1–6 |
| `BC.B2Ratio.covered` | P, C, Q | 15–38 |
| `BC.B2Ratio.endpoint` | P | — |
| `BC.b2_ratio_finite` | P, C, Q | 15–42 |
| `BC.b2_ratio_last_exception` | P, C, Q | 49–52 |
| `BC.b2_ratio_all` | P, C, Q | 15–42 |
| `BC.B2Log.covered` | P, C, Q | 7–12 |
| `BC.B2Log.endpoint` | P | — |
| `BC.b2_log_finite` | P, C, Q | 7–14 |
| `BC.b2_log_all` | P, C, Q | 7–14 |
| `BC.back_exceptions` | P, C, Q | — |
| `BC.b3_finite` | P, C, Q | 43–44 |
| `BC.b3_bridge` | P, C, Q | 1–6 |
| `BC.b3_all` | P, C, Q | 1–6, 43–44 |
| `BC.b3_distinct_finite` | P, C, Q | 45–46 |
| `BC.b3_distinct_all` | P, C, Q | 1–4, 45–46 |
| `BC.two_distinct_exception` | P, C, Q | — |

<details><summary>Exact native axiom names</summary>

1. `BC.B1.S000._native.native_decide.ax_1_1`
2. `BC.B1.S001._native.native_decide.ax_1_1`
3. `BC.B1.S002._native.native_decide.ax_1_1`
4. `BC.B1.S003._native.native_decide.ax_1_1`
5. `BC.B1.minusRoughSmall._native.native_decide.ax_1_1`
6. `BC.B1.plusRoughSmall._native.native_decide.ax_1_1`
7. `BC.B2Log.S000._native.native_decide.ax_1_1`
8. `BC.B2Log.S001._native.native_decide.ax_1_1`
9. `BC.B2Log.S002._native.native_decide.ax_1_1`
10. `BC.B2Log.S003._native.native_decide.ax_1_1`
11. `BC.B2Log.S004._native.native_decide.ax_1_1`
12. `BC.B2Log.S005._native.native_decide.ax_1_1`
13. `BC.B2Log.minusRoughSmall._native.native_decide.ax_1_1`
14. `BC.B2Log.plusRoughSmall._native.native_decide.ax_1_1`
15. `BC.B2Ratio.S000._native.native_decide.ax_1_1`
16. `BC.B2Ratio.S001._native.native_decide.ax_1_1`
17. `BC.B2Ratio.S002._native.native_decide.ax_1_1`
18. `BC.B2Ratio.S003._native.native_decide.ax_1_1`
19. `BC.B2Ratio.S004._native.native_decide.ax_1_1`
20. `BC.B2Ratio.S005._native.native_decide.ax_1_1`
21. `BC.B2Ratio.S006._native.native_decide.ax_1_1`
22. `BC.B2Ratio.S007._native.native_decide.ax_1_1`
23. `BC.B2Ratio.S008._native.native_decide.ax_1_1`
24. `BC.B2Ratio.S009._native.native_decide.ax_1_1`
25. `BC.B2Ratio.S010._native.native_decide.ax_1_1`
26. `BC.B2Ratio.S011._native.native_decide.ax_1_1`
27. `BC.B2Ratio.S012._native.native_decide.ax_1_1`
28. `BC.B2Ratio.S013._native.native_decide.ax_1_1`
29. `BC.B2Ratio.S014._native.native_decide.ax_1_1`
30. `BC.B2Ratio.S015._native.native_decide.ax_1_1`
31. `BC.B2Ratio.S016._native.native_decide.ax_1_1`
32. `BC.B2Ratio.S017._native.native_decide.ax_1_1`
33. `BC.B2Ratio.S018._native.native_decide.ax_1_1`
34. `BC.B2Ratio.S019._native.native_decide.ax_1_1`
35. `BC.B2Ratio.S020._native.native_decide.ax_1_1`
36. `BC.B2Ratio.S021._native.native_decide.ax_1_1`
37. `BC.B2Ratio.S022._native.native_decide.ax_1_1`
38. `BC.B2Ratio.S023._native.native_decide.ax_1_1`
39. `BC.B2Ratio.minusPlainSmall._native.native_decide.ax_1_1`
40. `BC.B2Ratio.minusRoughSmall._native.native_decide.ax_1_1`
41. `BC.B2Ratio.plusPlainSmall._native.native_decide.ax_1_1`
42. `BC.B2Ratio.plusRoughSmall._native.native_decide.ax_1_1`
43. `BC.B3.minusRoughSmall._native.native_decide.ax_1_1`
44. `BC.B3.plusRoughSmall._native.native_decide.ax_1_1`
45. `BC.B3Distinct.minusRoughSmall._native.native_decide.ax_1_1`
46. `BC.B3Distinct.plusRoughSmall._native.native_decide.ax_1_1`
47. `BC.b1_last_exception._native.native_decide.ax_1_1`
48. `BC.b1_last_exception._native.native_decide.ax_1_2`
49. `BC.b2_ratio_last_exception._native.native_decide.ax_1_1`
50. `BC.b2_ratio_last_exception._native.native_decide.ax_1_2`
51. `BC.b2_ratio_last_exception._native.native_decide.ax_1_3`
52. `BC.b2_ratio_last_exception._native.native_decide.ax_1_4`

</details>

Lake reported the following elapsed times for successful single-threaded module builds on this machine. A sum for a chain counts its data modules, with Lake startup and cached dependencies excluded. Several theorems in one module share the same build time.

| Target | Command after the common environment prefix | Wall time |
|---|---|---:|
| B1, 4 data modules | `lake build BCLean.B1.SNNN` (each in turn) | 185.4 s total |
| B2Ratio, 24 data modules | `lake build BCLean.B2Ratio.SNNN` (each in turn) | 449 s total |
| B2Log, 6 data modules | `lake build BCLean.B2Log.SNNN` (each in turn) | 103.3 s total |
| BLS | `lake build BCLean.BLS` | 11 s |
| Chain | `lake build BCLean.Chain` | 14 s |
| Small | `lake build BCLean.Small` | 9.2 s |
| B1.All | `lake build BCLean.B1.All` | 19 s |
| B1.SmallData | `lake build BCLean.B1.SmallData` | 4.8 s |
| B1Finite | `lake build BCLean.B1Finite` | 11 s |
| Theta | `lake build BCLean.Theta` | 8.4 s |
| B3.SmallData | `lake build BCLean.B3.SmallData` | 7.4 s |
| B3Finite | `lake build BCLean.B3Finite` | 4.5 s |
| Log | `lake build BCLean.Log` | 5.1 s |
| B2Ratio.All | `lake build BCLean.B2Ratio.All` | 9.2 s |
| B2Log.All | `lake build BCLean.B2Log.All` | 4.7 s |
| B2Ratio.SmallData | `lake build BCLean.B2Ratio.SmallData` | 8.6 s |
| B2Log.SmallData | `lake build BCLean.B2Log.SmallData` | 4.7 s |
| B2Finite | `lake build BCLean.B2Finite` | 8.1 s |
| B3Distinct.SmallData | `lake build BCLean.B3Distinct.SmallData` | 7.2 s |
| RealBounds | `lake build BCLean.RealBounds` | 3.2 s |
| Analytic | `lake build BCLean.Analytic` | 12 s |
| Exceptions | `lake build BCLean.Exceptions` | 10 s |
| Conventions | `lake build BCLean.Conventions` | 8.1 s |

The final full-library build with populated caches took 20.44 s wall time. The separate axiom audit took 20.31 s.
