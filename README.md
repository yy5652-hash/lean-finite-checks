# Lean checks of the finite parts of six results (Chen primes, circulant weighing matrices, a gap theorem for minimal hypersurfaces)

Yi Yu, New York University.

This repository holds Lean 4 formalizations of the **finite, computer-checked parts** of results that are already public on Zenodo. Each top-level theorem states exactly what Lean proves. Where a proof depends on analytic number theory or algebraic number theory that is not formalized here, that input is an **explicit hypothesis** of the Lean theorem. None of the conditional theorems should be read as "the full theorem verified in Lean".

| Result (Zenodo) | Fully formal in Lean (no hypotheses) | Assumed as explicit hypothesis | Details |
|---|---|---|---|
| Chen primes in short intervals, every even shift (10.5281/zenodo.24727767) | `BC.b1_finite`: a Chen prime in (n, 1.01n] for shifts ±2, for every n from 5,584 to the end of a chain of 77,386 BLS-certified twin pairs | `RatioAnalytic 100 388`: the paper's GRH-based large-x theorem; gives `BC.b1_all` | [docs/chen_primes.md](docs/chen_primes.md) |
| Chen primes in (n, 1.001n] and (n − n/log n, n] (10.5281/zenodo.24867985) | `BC.b2_ratio_finite`, `BC.b2_log_finite`: thresholds up to chains of 476,538 and 105,545 certified twin pairs | `RatioAnalytic 1000 491`, `LogAnalytic`; gives `BC.b2_ratio_all`, `BC.b2_log_all` | [docs/chen_primes.md](docs/chen_primes.md) |
| Chen primes in (n − n^0.99, n] for all n (10.5281/zenodo.24868464) | `BC.b3_finite` (n ≤ 10^6, with `BC.theta_iff` proving the integer test equivalent to the real window) and `BC.b3_bridge` (10^6 < n, log n < 455, from the B1 chain) | `ThetaAnalytic` (log n ≥ 455); gives `BC.b3_all`, `BC.b3_distinct_all` | [docs/chen_primes.md](docs/chen_primes.md) |
| Nonexistence of 7 circulant weighing matrices (10.5281/zenodo.24850640) | every orbit enumeration, fibre arithmetic and final contradiction of Theorems 1–7 | `Descent*` structures: the conclusions of the Galois descent (Lemma 1), McFarland's multiplier theorem, Lemma R and Turyn's theorem; gives `B5.no_CW_195_81`, `no_CW_156_81`, `no_CW_165_100`, `no_CW_155_100`, `no_CW_198_81`, `no_CW_156_100`, `no_CW_195_100` | [docs/circulant_weighing.md](docs/circulant_weighing.md) |
| Dimension-free gap S > 8n/5 for complete minimal hypersurfaces with constant scalar curvature (10.5281/zenodo.24866277) | a verified interval branch-and-bound checker excludes solutions of the paper's system (7) for every 0 < t ≤ 3/8 on `B4.VerifiedRegion`, which is 99.24524594% of the four-dimensional outer box (all of the slice τ = 1/n for 3 ≤ n ≤ 5) | `B4.AnalyticReduction` (Omori–Yau, Simons, trace constraints, PMD projections ⇒ a witness of (7)); for n ≥ 6 also `B4.ResidualCertificate` (exclusion on the remaining 0.75475406%) | [docs/gap_8n5.md](docs/gap_8n5.md) |

Primality of every chain entry is proved in Lean by the cube-root Brillhart–Lehmer–Selfridge N−1 test (`BCLean/BLS.lean`: Pocklington's lemma and the cube-root step are proved, then a Boolean checker with a soundness theorem). The GRH-based analytic theorems are **not** formalized. (A Lean proof of GRH for Dirichlet L-functions has been published by others; the sieve arguments of these papers are not formalized here.)

## Axioms

`#print axioms` for every main theorem is in `Axioms.lean` (all) and `Axioms_<library>.lean` (per library); each CI job uploads its `axioms_<library>.log`.

- Circulant weighing matrices (`B5Lean`): `propext`, `Classical.choice`, `Quot.sound` only. All enumerations are checked by kernel reduction (`decide`), no `native_decide`.
- Gap 8n/5 (`B4Lean`): `propext`, `Classical.choice`, `Quot.sound` only (kernel `decide`).
- Chen primes (`BCLean`): `propext`, `Classical.choice`, `Quot.sound`, plus the compiler-trust axioms that Lean 4.36 creates for each `native_decide` call (named `..._native.native_decide.ax_*`). These trust the Lean compiler and runtime for the chain and small-range checks.

No `sorry`, `admit` or user-declared `axiom` occurs in the sources.

## Build

Lean `v4.36.0` (see `lean-toolchain`), Mathlib `v4.36.0`.

```sh
lake exe cache get
lake build
lake env lean Axioms.lean
```

The chain data are Lean source files under `BCLean/B1`, `BCLean/B2Ratio`, `BCLean/B2Log` (generated from the public Zenodo supplements by `gen_chains.py`; `gen_small.py` generates the small-range tables). The gap certificate data and generators are in `b4/`. `verify.sh` builds the modules one at a time. GitHub Actions builds everything with `.github/workflows/lean.yml`.

## AI use

The Lean code was written with OpenAI Codex (GPT-6.2) under the direction of Claude Code (Anthropic), and checked by Lean's kernel; the conditional statements and their hypotheses were reviewed by Claude Code.

## License

MIT (see `LICENSE`).
