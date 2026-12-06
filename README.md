# mathoverflow-238770

Lean 4 formalization answering MathOverflow question 238770, *Finite groups inside an infinite
group with the same homology*, posed by Ilias A. (<https://mathoverflow.net/questions/238770>).

## Main Results

We prove that a single countable infinite group `K` can contain non-isomorphic finite subgroups
whose inclusions induce isomorphisms on integral group homology `H_n(-; Z)` and integral group
cohomology `H^n(-; Z)` in every degree `n >= 0`, including in the perfect-group setting, and we
establish sharp small-order minimality and multiplicative cohomology obstructions
(`Mathoverflow238770.lean`):

- `isIntegralCohomologyEquiv_of_isIntegralHomologyEquiv`: every integral homology equivalence
  between groups is an integral cohomology equivalence (via a free bar mapping-cone argument).
- `exists_countable_perfect_acyclic_overgroup`: every countable group embeds into a countable
  infinite `Z`-acyclic group of commutator width one.
- `coprime_split_amalgamation_homology_equiv`: for finite groups `N, S, Q` with
  `gcd(|N|, |S|) = gcd(|N|, |Q|) = 1` and `rho : S ->* MulAut N`, forms a countable infinite group
  `K = ((N rtimes S) *_S B_S) x Q` (perfect when `Q` is perfect and `S`-displacements generate `N`)
  receiving an injective integral homology and cohomology equivalence from `N rtimes Q` for every
  surjection `pi : Q ->* S`.
- `order_twenty_four_witness_and_homology` and `mathoverflow_238770`: embeds `Dic_3 x C_2` and
  `S_3 x C_4` of order `24` into a countable infinite group `K_24` and computes `H_n(K_24; Z)` for
  all `n >= 0`.
- `perfect_family_homology_equiv` and `perfect_pair_mathoverflow_238770`: for every `r >= 2`,
  embeds `r` pairwise non-isomorphic equal-order finite perfect groups into a countable infinite
  perfect group, with an explicit pair of order `60^2 * 7^4 * 11^4 = 126550947600`.
- `abelian_rigidity_and_invariants`, `coprime_semidirect_min_order_twenty_four`, and
  `order_sixteen_cup_cube_obstruction`: abelian rigidity, sharp `|N||Q| >= 24` minimality across
  coprime surjective twists, and a degree-three mod-`2` cup-cube obstruction ruling out any common
  integral homology target for `Q_8 x C_2` and `D_8 * C_4` of order `16`.

## Repository Layout

- `Mathoverflow238770.lean`: complete self-contained formalization and public theorems.
- `Challenge.lean` and `Solution.lean`: standalone statement specification and solution entry
  point verified by `comparator` via `comparator.json`.
- `paper/mathoverflow_238770.tex` and `paper/mathoverflow_238770.pdf`: mathematical exposition.
- `formalization.yaml`: metadata formatted for the Palomar registry
  (<https://submit.palomar-registry.org/>).

## Building and Verification

Requires Lean `v4.35.0-rc2` (specified in `lean-toolchain`) and Lake:

```sh
lake exe cache get
lake build
./scripts/verify-comparator.sh
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
```

All exported theorems depend only on the standard Lean axioms `propext`, `Classical.choice`, and
`Quot.sound`.

## License

Apache License 2.0 (see `LICENSE`).
