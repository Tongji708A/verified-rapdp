namespace VerifiedRAPDP.PolynomialRelaxedTableMemory

/-- For `d = 64` binary features and `nSyn = 1000` synthetic rows, RAP stores
`1000 * 64 = 64000` continuous variables. MWEM stores one weight for each point
of the `2 ^ 64` universe. -/
theorem rap_64_dim_relaxed_table_is_288_trillion_times_smaller_than_mwem_histogram :
    (2 ^ 64) / 64000 = 288230376151711 ∧ 288230376151711 > 2 * 10 ^ 14 := by
  decide

/-- One extra feature adds exactly `nSyn` relaxed coordinates.
The same feature doubles an MWEM histogram: `2 ^ (d + 1) - 2 ^ d = 2 ^ d`. -/
theorem rap_memory_grows_linearly_in_dimension_d (nSyn d : Nat) :
    nSyn * (d + 1) - nSyn * d = nSyn := by
  intros
  rw [Nat.mul_add, Nat.mul_one, Nat.add_sub_cancel_left]

theorem mwem_histogram_doubles_when_dimension_grows (d : Nat) :
    2 ^ (d + 1) - 2 ^ d = 2 ^ d := by
  rw [Nat.pow_succ, Nat.mul_two, Nat.add_sub_cancel_left]

end VerifiedRAPDP.PolynomialRelaxedTableMemory
