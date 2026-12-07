import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring

namespace VerifiedRAPDP.MultilinearQueryRelaxation

def mlLit (x : ℚ) (targetBit : Bool) : ℚ := if targetBit then x else (1 - x)

def mlConj3 (x1 x2 x3 : ℚ) (b1 b2 b3 : Bool) : ℚ := mlLit x1 b1 * mlLit x2 b2 * mlLit x3 b3

def boolToRat (b : Bool) : ℚ := if b then 1 else 0

lemma boolToRat_and (a b : Bool) : boolToRat (a && b) = boolToRat a * boolToRat b := by
  cases a <;> cases b <;> norm_num [boolToRat]

theorem mlLit_agrees_with_discrete_equality_on_boolean_inputs (x target : Bool) :
    mlLit (boolToRat x) target = boolToRat (x == target) := by
  cases x <;> cases target <;> norm_num [mlLit, boolToRat]

theorem mlConj3_agrees_identically_with_3_way_marginal_on_all_8_boolean_vertices
    (x1 x2 x3 b1 b2 b3 : Bool) :
    mlConj3 (boolToRat x1) (boolToRat x2) (boolToRat x3) b1 b2 b3 =
      boolToRat ((x1 == b1) && (x2 == b2) && (x3 == b3)) := by
  unfold mlConj3
  rw [mlLit_agrees_with_discrete_equality_on_boolean_inputs,
    mlLit_agrees_with_discrete_equality_on_boolean_inputs,
    mlLit_agrees_with_discrete_equality_on_boolean_inputs]
  cases (x1 == b1) <;> cases (x2 == b2) <;> cases (x3 == b3) <;> norm_num [boolToRat]

end VerifiedRAPDP.MultilinearQueryRelaxation
