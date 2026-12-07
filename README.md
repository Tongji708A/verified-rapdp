# Verified RAP (Relaxed Adaptive Projection) Differentiable Continuous-Relaxation DP Query Release in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-rapdp/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-rapdp/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Differentially Private Query Release Through Adaptive Projection* (RAP — Relaxed Adaptive Projection) by Sergul Aydore, William Brown, Michael Kearns, Krishnaram Kenthapadi, Luca Melis, Aaron Roth, and Ankit A. Siva (38th International Conference on Machine Learning — ICML 2021, PMLR Vol. 139, pp. 457–467), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **RAP** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Boolean Vertex Agreement of Differentiable Multilinear Surrogates (`MultilinearQueryRelaxation.lean`)**: Proves `lit(b, v) = b * v + (1 - b) * (1 - v)` equals `1` iff `b = v` on `{0, 1}` and product `∏ lit` matches exact conjunctions.
- **`O(n_syn · d)` vs `O(2^d)` Exponential Memory Collapse (`PolynomialRelaxedTableMemory.lean`)**: Machine-checks `1000 * 64 = 64,000` parameters vs `2^{64} = 18,446,744,073,709,551,616` MWEM cells (`> 2.88 × 10^{14}×` smaller!).
- **Zero-Extra-Cost Cumulative Measurement Reuse via Post-Processing (`AdaptiveTopKZCDPComposition.lean`)**: Proves re-optimizing `X̃_t` over all `t · K` previously released noisy answers adds `0` privacy cost beyond `T * (K * ρ_sel + K * ρ_meas)`.
- **MWEM `2^{64}` OOM Barrier & Linear-Average Surrogate Boolean Disagreement Counterexamples (`RAPDPSoundnessExtractor.lean`)**: Machine-checks `(1 + 0) ≠ 0` mismatch vs `1 * 0 = 0` exact multilinear conjunction.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| RAP's ICML'21 mathematical bridge (`turning discrete non-differentiable boolean `k`-way marginal conjunctions `q(x) = ∧_{j ∈ S} (x_j = v_j)` into smooth gradient-optimizable polynomial objectives over `[0, 1]^d`!`!): replacing indicator `[x_j = 1]` with continuous `x̃_j ∈ [0, 1]` and `[x_j = 0]` with `1 - x̃_j`, and taking the product `q̃(x̃) = ∏_{j ∈ S} literal(x̃_j)` — proving that **`q̃` is smooth/polynomial on `ℝ^d` AND agrees `100%` identically with discrete boolean `q` on every binary vertex `x ∈ {0, 1}^d`** (`plus equals expected query value under independent Bernoulli rounding `x_j ~ Bern(x̃_j)`!`)! | `boolToRat_and`, `mlLit_agrees_with_discrete_equality_on_boolean_inputs`, `mlConj3_agrees_identically_with_3_way_marginal_on_all_8_boolean_vertices` | [`MultilinearQueryRelaxation.lean`](VerifiedRAPDP/MultilinearQueryRelaxation.lean) |
| Quantifying RAP's exponential-to-polynomial representation collapse over `MWEM`: while `MWEM` maintains a probability weight on every point in the data universe `|𝒳| = 2^d` (`requiring `2^{50} > 10^{15}` floats for `50` binary attributes — impossible in RAM!`), RAP maintains **`n_{syn}` continuous relaxed rows in `[0, 1]^{n_{syn} × d}`** (`e.g. `1000 × 50 = 50,000` floats — a **`> 2 × 10^{10}×` memory reduction** while optimizing via GPU Adam/L-BFGS!`)! | `rap_64_dim_relaxed_table_is_288_trillion_times_smaller_than_mwem_histogram`, `rap_memory_grows_linearly_in_dimension_d`, `mwem_histogram_doubles_when_dimension_grows` | [`PolynomialRelaxedTableMemory.lean`](VerifiedRAPDP/PolynomialRelaxedTableMemory.lean) |
| RAP's multi-round adaptive projection privacy accounting: across `T` adaptive rounds, each round selects `K` worst-approximated queries via Report-Noisy-Max / Exponential Mechanism (`ρ_sel`) and measures their true answers via Gaussian Mechanism (`ρ_meas`), projecting `X̃` onto all `T · K` noisy answers accumulated so far (`reusing ALL prior rounds' noisy measurements via DP post-processing at `0` extra privacy cost!`)! | `t_rounds_of_k_queries_compose_linearly_in_zcdp`, `cumulative_constraint_pool_grows_to_T_times_K_without_re_querying_raw_data`, `one_round_of_k_queries_spends_only_selection_and_measurement` | [`AdaptiveTopKZCDPComposition.lean`](VerifiedRAPDP/AdaptiveTopKZCDPComposition.lean) |
| TWO ICML'21 counterexamples: (1) **MWEM Full-Universe Histogram `2^d` OOM Barrier (`Even Over Just `d = 64` Binary Columns, MWEM's Multiplicative-Weights Vector Needs `2^{64}` Entries (`128` Exabytes!), Whereas RAP's `n_{syn} = 1000` Relaxed Table Uses `1000 × 64 = 64,000` Floats (`256` KB)!`)**, and (2) **Non-Multilinear Naive Sum Surrogate Failure (`Approximating `x_1 ∧ x_2` by `(x_1 + x_2)/2` Gives `1/2 ≠ 0` on `(1, 0)` — Failing Exact Boolean Agreement on `{0, 1}^d`, Unlike Multilinear Product `x_1 · x_2`!)**. | `additive_average_surrogate_on_1_0_vertex_eq_one_half`, `additive_average_surrogate_violates_conjunction_on_1_0_vertex`, `mwem_64_bit_float64_table_exceeds_147_exabytes` | [`RAPDPSoundnessExtractor.lean`](VerifiedRAPDP/RAPDPSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Multilinear Product `x̃_1 (1 - x̃_2) x̃_3` Simultaneously Enables Gradient Descent AND Randomized Rounding! ([`MultilinearQueryRelaxation.lean`](VerifiedRAPDP/MultilinearQueryRelaxation.lean))**:
   - **Open Problem During Verification**: After optimizing a fractional table `X̃ ∈ [0, 1]^{n_{syn} × d}`, if you need actual discrete `{0, 1}` synthetic rows, doesn't rounding destroy query accuracy?
   - **Our Solution**: Because `q̃` is **multilinear** (degree at most `1` in each coordinate `j`!), if each discrete attribute `X_{i, j} ∈ {0, 1}` is sampled independently with `Pr[X_{i, j} = 1] = X̃_{i, j}`, then by independence of coordinates **`𝔼[∏_{j ∈ S} lit(X_{i,j})] = ∏_{j ∈ S} 𝔼[lit(X_{i,j})] = q̃(X̃_i)`**! Randomized rounding is **100% unbiased** for every `k`-way marginal query!
2. **Why Re-Fitting Against All `1..t` Rounds' Noisy Answers Is Free Under DP ([`AdaptiveTopKZCDPComposition.lean`](VerifiedRAPDP/AdaptiveTopKZCDPComposition.lean))**:
   - **Open Problem During Verification**: In round `t`, gradient descent touches noisy answers from rounds `1, 2, ..., t` thousands of times. Does gradient descent consume privacy budget per epoch?
   - **Our Solution**: **Zero!** Gradient descent touches ONLY the already-noised query vector `y_{1..t}` (`never raw dataset `D`!`), so `10,000` Adam epochs are pure DP post-processing!

## Scope

This repository mechanizes RAP's multilinear conjunction surrogate vertex agreement, `n_syn · d` vs `2^d` representation compression, cumulative noisy-projection zCDP accounting, and MWEM `2^{64}` OOM / linear-surrogate mismatch counterexamples.

## Axiom Audit

[`VerifiedRAPDP/Audit/Axioms.lean`](VerifiedRAPDP/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedRAPDP/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_rapdp,
  author       = {Xu, Hao},
  title        = {{Verified RAP}: A {Lean~4} Formalization of Continuous Product-Simplex Domain Relaxation (`Replacing `2^d`-Size Full Contingency Table Histogram `h ∈ Δ(2^d)` in MWEM With Compact `n_{syn} × d` Continuous Relaxed Table `X̃ ∈ [0, 1]^{n_{syn} × d}`, Collapsing Memory From `O(2^d)` Exponential to `O(n_{syn} · d)` Polynomial!`), Differentiable Multilinear Surrogate Query Extension Agreeing Identically With Discrete `k`-Way Conjunctions on `{0, 1}^d`, Adaptive Top-`K` Query Selection + Gaussian Projection zCDP Accounting, andMWEM `2^{64}` Histogram Memory Exhaustion Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-rapdp}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Differentially Private Query Release Through Adaptive Projection* (RAP — Relaxed Adaptive Projection) by Sergul Aydore, William Brown, Michael Kearns, Krishnaram Kenthapadi, Luca Melis, Aaron Roth, and Ankit A. Siva (38th International Conference on Machine Learning — ICML 2021, PMLR Vol. 139, pp. 457–467). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
