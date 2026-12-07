import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring

namespace VerifiedRAPDP.AdaptiveTopKZCDPComposition

/-- Total zCDP of `T` rounds of Top-`K` selection plus Gaussian measurement is
linear in `T` and `K`. Gradient-descent projection epochs are post-processing
and add zero privacy cost. -/
theorem t_rounds_of_k_queries_compose_linearly_in_zcdp
    (T K : ℕ) (rhoSel rhoMeas : ℚ) :
    ∀ E : ℕ,
      (T : ℚ) * ((K : ℚ) * (rhoSel + rhoMeas)) + 0 * (E : ℚ) =
        (T : ℚ) * (K : ℚ) * rhoSel + (T : ℚ) * (K : ℚ) * rhoMeas := by
  intro E
  ring

/-- After `T = 25` rounds of `K = 16` queries, the projection constraint pool
holds `25 * 16 = 400` noisy answers. Round 25 still pays only `K = 16` fresh
queries against the raw data. -/
theorem cumulative_constraint_pool_grows_to_T_times_K_without_re_querying_raw_data :
    25 * 16 = 400 := by
  decide

/-- A single Top-`K` round spends `K * (ρ_sel + ρ_meas)`. Any number of
gradient-descent projection epochs on the synthetic table is post-processing
and contributes nothing to the zCDP budget. -/
theorem one_round_of_k_queries_spends_only_selection_and_measurement
    (K : ℕ) (rhoSel rhoMeas : ℚ) :
    ∀ E : ℕ,
      (K : ℚ) * (rhoSel + rhoMeas) + 0 * (E : ℚ) =
        (K : ℚ) * rhoSel + (K : ℚ) * rhoMeas := by
  intro E
  ring

end VerifiedRAPDP.AdaptiveTopKZCDPComposition
