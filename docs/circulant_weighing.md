# Finite obstructions for seven circulant weighing matrices

Lean checks the finite contradiction in each of Theorems 1–7 of [PROOFS.md] (Zenodo record 10.5281/zenodo.24850640). Each top-level declaration takes a named descent hypothesis and a putative matrix. The Galois descent, McFarland multiplier theorem, Lemma R and Turyn’s theorem have not been formalized here. Every finite enumeration used in a proof is checked by the Lean kernel.

The definitions in [Basic.lean](../B5Lean/Basic.lean) use integer coefficients on the additive group `ZMod n`. At shift `s`, `corr A s = ∑ g, A g * A (g+s)`. `HasNorm A k` imposes the delta autocorrelation at every shift. `IsCW k A` adds the ternary coefficient bound. `Fixed t A` means `A (t*g) = A g`. `aug` is the coefficient sum and `energy` is the sum of squares.

| Theorem | Formalized part | Assumed hypotheses for a putative CW | Lean axioms |
|---|---|---|---|
| 1 · `no_CW_195_81` | Every bounded 3-fixed contraction on C65 has all coefficients divisible by 3. The congruence and bound on X give X = 0. | `Descent195_81`. Lemma R gives the aligned integral fibre image X. McFarland supplies a fixed translate of B. The reduction supplies their norms, bounds and pointwise congruence. | `propext`, `Classical.choice`, `Quot.sound` |
| 2 · `no_CW_156_81` | Three integral projections on C13 exhaust all choices for a 3-fixed X on C52. The proof uses neither its augmentation nor a C4-image assumption. | `Descent156_81`. Lemma R at 52 ≡ 4 mod 8 and McFarland supply a bounded, integral, 3-fixed image of norm 81. | `propext`, `Classical.choice`, `Quot.sound` |
| 3 · `no_CW_165_100` | The norm equations modulo 2 force the 4-fixed contraction to be even. In the positive conjugation branch the total energy is 10 modulo 4, contradicting weight 100. In the negative branch the augmentation is zero. | `Descent165`. The conjugation eigenrelation for normalized C5 fibres, McFarland for B, the contraction norm, augmentation and fibre weight. | `propext`, `Classical.choice`, `Quot.sound` |
| 4 · `no_CW_155_100` | The square-20 branch is impossible. For equal energies, summing the fibre gap forces every repeated entry to vanish. The remaining energy is at most 31. | `Descent155`. The C5 descent gives the square-20 branch or ternary fibres (a,b,b,b,b) with both energies equal to 100. | `propext`, `Classical.choice`, `Quot.sound` |
| 5 · `no_CW_198_81` | The square-27 branch is impossible. The two singleton and four length-five multiplier orbits contradict the weight and augmentation already at shift zero. | `Descent198`. The C9 descent and McFarland give the square-27 branch or an integral, translated 3-fixed X with the stated bound, norm and augmentation. | `propext`, `Classical.choice`, `Quot.sound` |
| 6 · `no_CW_156_100` | Classifies the normalized C39 contractions into a table of twelve patterns, then excludes every relative translate by the residues of the two Gaussian coordinates modulo 4. | `Descent156_100`. Lemma 1, McFarland and Turyn give positive-augmentation normalized integral images with C3 spikes, a signed translate for the alternating image, and an affine multiplier for the Gaussian image. | `propext`, `Classical.choice`, `Quot.sound` |
| 7 · `no_CW_195_100` | The mixed multiplier gives periodicity of the contraction residues modulo 5. The C3 sums and the fibre at an affine fixed point exclude both signs. | `Descent195_100`. McFarland fixes B, Turyn gives its positive C3 spike, and the mixed Galois multiplier gives the signed action on the C5 character coordinates. | `propext`, `Classical.choice`, `Quot.sound` |

## Finite searches and reductions

- **Orders 65 and 52.** In CRT coordinates the multiplier makes all four nonzero C5 rows equal for order 65 and the two odd C4 rows equal for order 52. Integral linear combinations of the rows give C13 images. The generic projection identity proves their autocorrelations by reindexing the original double sum. On C13 the orbit sizes are 1, 3, 3, 3, 3. The checker bounds coefficients by 9, prunes branches whose orbit energy exceeds the residual budget, and checks correlations at shifts 1 and 2 for the remaining profiles. Its induction proof shows every actual image reaches an accepting leaf. Matching the 50 listed profiles in pairs or triples recovers the restrictions on every original coefficient. The proof needs only completeness of the lists.
- **Order 165.** There are nine multiplier orbits in the C33 contraction. The binary autocorrelations eliminate every nonzero parity vector. A positive-sign C5 fibre has form (a,b,c,c,b). Its even sum forces a = 0, so its energy agrees with its sum modulo 4. A negative-sign fibre has sum 5a, which is even only when a = 0. The affine C33 multiplier for the character image is unnecessary in this argument.
- **Order 156, weight 100.** The C13 projection of either normalized integral contraction is 10 at 0 and zero elsewhere. Lean derives this from fixedness, the norm and augmentation, checking the C13 norm equations modulo 2 and 5. The C3 spike gives the row sums. Five bounded entries determine the entire C39 pattern. The energy and the two off-zero correlations put every pattern in the twelve-row table. For a C4 fibre, twice its real and imaginary Gaussian coordinates are congruent to `b+y` and `b-y` modulo 4. The last check uses these congruences and the fibre bounds for every relative translate, including both augmentation signs.
- **Order 195, weight 100.** Subtracting the constant coordinate represents a C5 character value by four integers in the basis ζ through ζ⁴. Summing the mixed relation modulo 5 makes `2h` a period of the contraction residues. If the subgroup generated by `2h` contains 3, the C3 row sum contradicts `B(0) = ±2`. Otherwise `h` is 0, 13 or 26. Parity and the residue period give `B(h) = B(0)` at the affine fixed point. Neither sign of the mixed character relation allows that value.

The tables are ordinary Lean data. The 12 seeds in [Contractions39.lean](../B5Lean/Contractions39.lean) use the original [C39 contraction output] (Zenodo record 10.5281/zenodo.24850640). The completeness proof checks all reduced parameters independently of that file. No Python enumeration or external search result is imported as a proof. The revised [paper] (Zenodo record 10.5281/zenodo.24850640) and the draft order the cases differently. The numbers above always refer to `PROOFS.md`.

## Build and axiom audit

Lean and Mathlib are both v4.36.0. The build that compiled all 16 project modules against prebuilt Mathlib took 266.18 seconds. After a deprecation-only edit, the final incremental build took 128.26 seconds. The audit output is in [axioms.log](../axioms.log). All finite checks used kernel reduction.

```sh
nice -n 15 env LEAN_NUM_THREADS=1 lake build
nice -n 15 env LEAN_NUM_THREADS=1 lake env lean Axioms.lean > axioms.log 2>&1
```

The host reported `nice: setpriority: Operation not permitted` when the requested wrapper ran. The commands completed with `LEAN_NUM_THREADS=1`. The priority change could not be confirmed.

## Exact declarations

Signatures below are copied from the source in their declaring namespaces. `B5` is the outer namespace throughout. The displayed inputs are the hypotheses of the finite theorems.

The following definitions specify the quotient spike, the normalized integral image and the coordinate multiplier used in the reduction hypotheses.

```lean
def HasNorm {n : ℕ} [NeZero n] (A : Coeff n) (k : ℤ) : Prop :=
  ∀ s, corr A s = if s = 0 then k else 0

def IsCW {n : ℕ} [NeZero n] (k : ℤ) (A : Coeff n) : Prop := Bounded 1 A ∧ HasNorm A k

def fibreSum3 {n : ℕ} [NeZero n] (B : Coeff n) (j : ZMod 3) : ℤ :=
  ∑ g ∈ Finset.univ.filter (fun g : ZMod n => g.val % 3 = j.val), B g

def Spike3 {n : ℕ} [NeZero n] (B : Coeff n) (s : ℤ) : Prop :=
  ∃ p : ZMod 3, ∀ j, fibreSum3 B j = if j = p then s else 0

def fifth (f : Coeff 5) (i : ZMod 5) : ℤ := f i - f 0

def mixedStep (f : ZMod 39 → Coeff 5) (ε : ℤ) (h : ZMod 39) : Prop :=
  ∀ g i, fifth (f (8*g-h)) i = ε * fifth (f g) (2*i)

structure Normalized (B : Coeff 39) : Prop where
  bound : Bounded 4 B
  fixed : Fixed 5 B
  norm : HasNorm B 100
  sum : aug B = 10
  spike : Spike3 B 10

```

<details><summary>Theorem 1 · CW(195,81)</summary>

```lean
structure Descent195_81 : Prop where
  reduce : ∀ A : Coeff 195, IsCW 81 A → ∃ B X : Coeff 65,
    Bounded 3 B ∧ Fixed 3 B ∧ HasNorm B 81 ∧ Bounded 2 X ∧
    (∀ g, X g ≡ B g [ZMOD 3]) ∧ HasNorm X 81

theorem no_CW_195_81 (d : Descent195_81) (A : Coeff 195) (hA : IsCW 81 A) : False
```

</details>

<details><summary>Theorem 2 · CW(156,81)</summary>

```lean
structure Descent156_81 : Prop where
  reduce : ∀ A : Coeff 156, IsCW 81 A → ∃ X : Coeff 52, Bounded 2 X ∧ Fixed 3 X ∧ HasNorm X 81

theorem no_CW_156_81 (d : Descent156_81) (A : Coeff 156) (hA : IsCW 81 A) : False
```

</details>

<details><summary>Theorem 3 · CW(165,100)</summary>

```lean
structure Descent165 : Prop where
  reduce : ∀ A : Coeff 165, IsCW 100 A → ∃ (f : ZMod 33 → Coeff 5) (ε : ℤ),
    (∀ g, Bounded 1 (f g)) ∧ (ε = 1 ∨ ε = -1) ∧
    (∀ g i, fifth (f g) (-i) = ε * fifth (f g) i) ∧
    Fixed 4 (fun g => aug (f g)) ∧ HasNorm (fun g => aug (f g)) 100 ∧
    aug (fun g => aug (f g)) = 10 ∧ (∑ g, energy (f g)) = 100

theorem no_CW_165_100 (d : Descent165) (A : Coeff 165) (hA : IsCW 100 A) : False
```

</details>

<details><summary>Theorem 4 · CW(155,100)</summary>

```lean
structure Descent155 : Prop where
  reduce : ∀ A : Coeff 155, IsCW 100 A → (∃ c : ℤ, c^2 = 20) ∨
    ∃ a b : Coeff 31, Bounded 1 a ∧ Bounded 1 b ∧
      energy (a + 4*b) = 100 ∧ energy (a-b) = 100

theorem no_CW_155_100 (d : Descent155) (A : Coeff 155) (hA : IsCW 100 A) : False
```

</details>

<details><summary>Theorem 5 · CW(198,81)</summary>

```lean
structure Descent198 : Prop where
  reduce : ∀ A : Coeff 198, IsCW 81 A → (∃ c : ℤ, c^2 = 27) ∨
    ∃ X : Coeff 22, Bounded 2 X ∧ Fixed 3 X ∧ HasNorm X 81 ∧ |aug X| = 9

theorem no_CW_198_81 (d : Descent198) (A : Coeff 198) (hA : IsCW 81 A) : False
```

</details>

<details><summary>Theorem 6 · CW(156,100)</summary>

```lean
structure Descent156_100 : Prop where
  reduce : ∀ A : Coeff 156, IsCW 100 A → ∃ (f : ZMod 39 → Coeff 4) (Y : Coeff 39)
    (c d : ZMod 39) (ε : ℤ), (∀ g, Bounded 1 (f g)) ∧ (ε = 1 ∨ ε = -1) ∧
    Gaussian.Normalized (fun g => Gaussian.straight (f g)) ∧ Gaussian.Normalized Y ∧
    (∀ g, Gaussian.alternating (f g) = ε * Y (g-c)) ∧
    (∀ g, Gaussian.value (f (5*g+d)) = Gaussian.value (f g))

theorem no_CW_156_100 (d : Descent156_100) (A : Coeff 156) (hA : IsCW 100 A) : False
```

</details>

<details><summary>Theorem 7 · CW(195,100)</summary>

```lean
structure Descent195_100 : Prop where
  reduce : ∀ A : Coeff 195, IsCW 100 A → ∃ (f : ZMod 39 → Coeff 5) (ε : ℤ) (h : ZMod 39),
    (∀ g, Bounded 1 (f g)) ∧ (ε = 1 ∨ ε = -1) ∧
    Fixed 5 (fun g => aug (f g)) ∧ Spike3 (fun g => aug (f g)) 10 ∧ mixedStep f ε h

theorem no_CW_195_100 (d : Descent195_100) (A : Coeff 195) (hA : IsCW 100 A) : False
```

</details>

<details><summary>B5.orbit_arithmetic22</summary>

Theorem 5, six unrestricted integer orbit variables with the displayed bounds. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem orbit_arithmetic22 (a b u v w z : ℤ)
    (ha : |a| ≤ 2) (hb : |b| ≤ 2) (hu : |u| ≤ 2) (hv : |v| ≤ 2)
    (hw : |w| ≤ 2) (hz : |z| ≤ 2)
    (he : a^2 + b^2 + 5*(u^2+v^2+w^2+z^2) = 81)
    (hs : |a+b+5*(u+v+w+z)| = 9) : False
```

</details>

<details><summary>B5.no_X22_energy</summary>

Theorem 5, only the shift-zero equation is needed. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_X22_energy (A : Coeff 22) (hb : Bounded 2 A) (hf : Fixed 3 A)
    (he : energy A = 81) (ha : |aug A| = 9) : False
```

</details>

<details><summary>B5.no_X22</summary>

Theorem 5, the full autocorrelation version. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_X22 (A : Coeff 22) (hb : Bounded 2 A) (hf : Fixed 3 A)
    (hn : HasNorm A 81) (ha : |aug A| = 9) : False
```

</details>

<details><summary>B5.repeated_fibres_zero</summary>

Theorem 4, equality of energies without fixing their common value. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem repeated_fibres_zero (a b : Coeff 31) (ha : Bounded 1 a) (hb : Bounded 1 b)
    (h : energy (a + 4*b) = energy (a-b)) : ∀ g, b g = 0
```

</details>

<details><summary>B5.no_fibres31</summary>

Theorem 4, the weight-100 obstruction on 31 fibres. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_fibres31 (a b : Coeff 31) (ha : Bounded 1 a) (hb : Bounded 1 b)
    (hB : energy (a + 4*b) = 100) (hX : energy (a-b) = 100) : False
```

</details>

<details><summary>B5.Search.walk_sound</summary>

Theorem 1, completeness of the recursively pruned orbit search. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem walk_sound {n : ℕ} {choices : List ℤ} {k : ℤ → ℤ → List ℤ → Bool}
    (A : Coeff n) (hb : ∀ g, A g ∈ choices) (os : List (Orbit n))
    (e a : ℤ) (xs : List ℤ) (he : moment A (·^2) os ≤ e)
    (hc : walk choices k os e a xs) :
    k (e - moment A (·^2) os) (a + moment A id os) ((os.map (A ·.1)).reverse ++ xs)
```

</details>

<details><summary>B5.projected_norm</summary>

Theorems 1, 2 and 6, transfer of the norm through a CRT character projection. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem projected_norm {q m : ℕ} [NeZero q] [NeZero m] [NeZero (q*m)]
    (hc : q.Coprime m) {A : Coeff (q*m)} {k : ℤ} (hA : HasNorm A k)
    (w v : Coeff q) (P : Coeff m) (hw : w 0 = 1)
    (hcol : ∀ j, ∑ i, v i * A ((ZMod.chineseRemainder hc).symm (i,j)) = P j)
    (eigen : ∀ i j, ∑ c, w c * A ((ZMod.chineseRemainder hc).symm (i+c,j)) = v i * P j) :
    HasNorm P k
```

</details>

<details><summary>B5.Thirteen.classified</summary>

Theorems 1 and 2, all 3-fixed norm-81 profiles on C13 lie in the certified table. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem classified (P : Coeff 13) (hf : Fixed 3 P) (hn : HasNorm P 81) :
    sample P ∈ profiles
```

</details>

<details><summary>B5.Columns65.contraction65_divisible</summary>

Theorem 1, contraction divisibility; either augmentation sign is allowed. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem contraction65_divisible (A : Coeff 65) (hb : Bounded 3 A)
    (hf : Fixed 3 A) (hn : HasNorm A 81) : ∀ g, 3 ∣ A g
```

</details>

<details><summary>B5.no_C3_lift65</summary>

Theorem 1, contradiction from the Lemma R fibre data. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_C3_lift65 (B X : Coeff 65) (hb : Bounded 3 B) (hf : Fixed 3 B)
    (hn : HasNorm B 81) (hx : Bounded 2 X) (hc : ∀ g, X g ≡ B g [ZMOD 3])
    (hX : HasNorm X 81) : False
```

</details>

<details><summary>B5.Columns52.no_X52</summary>

Theorem 2, the integral-image obstruction. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_X52 (A : Coeff 52) (hb : Bounded 2 A) (hf : Fixed 3 A) (hn : HasNorm A 81) : False
```

</details>

<details><summary>B5.Order33.even_contraction</summary>

Theorem 3, the binary orbit equations force even coefficients. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem even_contraction (B : Coeff 33) (hf : Fixed 4 B) (hn : HasNorm B 100) :
    ∀ g, B g % 2 = 0
```

</details>

<details><summary>B5.Order33.no_real33</summary>

Theorem 3, both signs of conjugation on the C5 fibres. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_real33 (f : ZMod 33 → Coeff 5) (ε : ℤ)
    (hb : ∀ g, Bounded 1 (f g)) (hs : ε = 1 ∨ ε = -1)
    (hc : ∀ g i, fifth (f g) (-i) = ε * fifth (f g) i)
    (hf : Fixed 4 (fun g => aug (f g))) (hn : HasNorm (fun g => aug (f g)) 100)
    (ha : aug (fun g => aug (f g)) = 10) (hw : (∑ g, energy (f g)) = 100) : False
```

</details>

<details><summary>B5.Contractions39.classified</summary>

Theorem 6, completeness of the normalized C39 candidate table. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem classified (B : Coeff 39) (hb : Bounded 4 B) (hf : Fixed 5 B)
    (hn : HasNorm B 100) (ha : aug B = 10) (hc : Spike3 B 10) :
    ∃ p ∈ patterns, B = p.value
```

</details>

<details><summary>B5.Gaussian.no_gaussian39</summary>

Theorem 6, incompatibility of all Gaussian lifts. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_gaussian39 (f : ZMod 39 → Coeff 4) (Y : Coeff 39) (c d : ZMod 39) (ε : ℤ)
    (hb : ∀ g, Bounded 1 (f g)) (hs : ε = 1 ∨ ε = -1)
    (hB : Normalized (fun g => straight (f g))) (hY : Normalized Y)
    (hy : ∀ g, alternating (f g) = ε * Y (g-c))
    (hx : ∀ g, value (f (5*g+d)) = value (f g)) : False
```

</details>

<details><summary>B5.no_mixed39</summary>

Theorem 7, mixed C5 multiplier obstruction. Axioms are `propext`, `Classical.choice`, `Quot.sound`.

```lean
theorem no_mixed39 (f : ZMod 39 → Coeff 5) (ε : ℤ) (h : ZMod 39)
    (hb : ∀ g, Bounded 1 (f g)) (hs : ε = 1 ∨ ε = -1)
    (hf : Fixed 5 (fun g => aug (f g))) (hp : Spike3 (fun g => aug (f g)) 10)
    (hm : mixedStep f ε h) : False
```

</details>
