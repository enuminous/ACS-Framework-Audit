import Std

/-! Core-only field-generic weighted-kernel normalization.
For provenance see Rubinstein, RH outline, Def. 2.1 and Holtz, arXiv:2612.03144 §2.
This is elementary finite algebra, not a proof of either paper's analytic bounds. -/

namespace ACSPublicBridgeCore

theorem weighted_ramp_term {K : Type _} [Lean.Grind.Field K] (w a y : K) (hy : y ≠ 0) :
    w * (y / a - 1) = y * (w * (1 / a - 1 / y)) := by
  have h := Lean.Grind.Field.inv_mul_cancel hy
  simp only [Lean.Grind.Field.div_eq_mul_inv]
  grind

def rampSum {K : Type _} [Lean.Grind.Field K] (w a : Nat → K) (y : K) : Nat → K
  | 0 => 0
  | n+1 => rampSum w a y n + w n * (y / a n - 1)

def normalizedSum {K : Type _} [Lean.Grind.Field K] (w a : Nat → K) (y : K) : Nat → K
  | 0 => 0
  | n+1 => normalizedSum w a y n + w n * (1 / a n - 1 / y)

theorem weighted_ramp_sum {K : Type _} [Lean.Grind.Field K] (w a : Nat → K) (y : K) (hy : y ≠ 0)
    (N : Nat) : rampSum w a y N = y * normalizedSum w a y N := by
  induction N with
  | zero => simp [rampSum, normalizedSum, Lean.Grind.Semiring.mul_zero]
  | succ n ih =>
    simp only [rampSum, normalizedSum, ih, weighted_ramp_term (w n) (a n) y hy]
    grind

#print axioms weighted_ramp_term
#print axioms weighted_ramp_sum
end ACSPublicBridgeCore
