import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

namespace VerifiedRAPDP.RAPDPSoundnessExtractor

/-- The additive average of the binary record `(1, 0)` is exactly one half. -/
theorem additive_average_surrogate_on_1_0_vertex_eq_one_half :
    ((1 : ℚ) + 0) / 2 = 1 / 2 := by
  norm_num

/-- On the Boolean vertex `(1, 0)`, the additive average surrogate is `1 / 2`,
while the true conjunction and the multilinear product are both `0`. -/
theorem additive_average_surrogate_violates_conjunction_on_1_0_vertex :
    ((1 : ℚ) + 0) / 2 ≠ 0 ∧ (1 : ℚ) * 0 = 0 := by
  norm_num

/-- A dense `Float64` histogram over `2 ^ 64` cells needs more than `147` exabytes. -/
theorem mwem_64_bit_float64_table_exceeds_147_exabytes :
    (2 ^ 64) * 8 > 147 * (10 ^ 18) := by
  decide

end VerifiedRAPDP.RAPDPSoundnessExtractor
