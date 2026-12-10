import Std

/-! Core-only exact rational version of the weighted-kernel normalization.
For provenance see Rubinstein, RH outline, Def. 2.1 and Holtz, arXiv:2612.03144 §2.
This is elementary finite algebra, not a proof of either paper's analytic bounds. -/

namespace ACSPublicBridge

theorem weighted_ramp_term_rat (w a y : Rat) (hy : y ≠ 0) :
    w * (y / a - 1) = y * (w * (1 / a - 1 / y)) := by
  have h := Rat.inv_mul_cancel y hy
  simp only [Rat.div_def]
  grind

def rampSum (w a : Nat → Rat) (y : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => rampSum w a y n + w n * (y / a n - 1)

def normalizedSum (w a : Nat → Rat) (y : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => normalizedSum w a y n + w n * (1 / a n - 1 / y)

theorem weighted_ramp_sum_rat (w a : Nat → Rat) (y : Rat) (hy : y ≠ 0)
    (N : Nat) : rampSum w a y N = y * normalizedSum w a y N := by
  induction N with
  | zero => simp [rampSum, normalizedSum]
  | succ n ih =>
    simp only [rampSum, normalizedSum, ih, weighted_ramp_term_rat (w n) (a n) y hy]
    grind

#print axioms weighted_ramp_term_rat
#print axioms weighted_ramp_sum_rat
end ACSPublicBridge
