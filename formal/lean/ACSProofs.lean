import Lean

namespace ACS

section Wronskian

variable {R : Type u} [Lean.Grind.CommRing R]

def wronskian (D : R → R) (f g : R) : R := f * D g - D f * g

theorem wronskian_first_slot_defect (D : R → R)
    (leibniz : ∀ x y, D (x * y) = x * D y + D x * y)
    (f g h : R) :
    wronskian D (f * g) h =
      f * wronskian D g h + g * wronskian D f h - f * g * D h := by
  unfold wronskian
  rw [leibniz f g]
  grind

theorem wronskian_not_first_slot_leibniz (D : R → R)
    (leibniz : ∀ x y, D (x * y) = x * D y + D x * y)
    (h : R) (hn : D h ≠ 0) :
    ¬ ∀ f g : R,
      wronskian D (f * g) h = f * wronskian D g h + g * wronskian D f h := by
  intro ordinary
  have corrected := wronskian_first_slot_defect D leibniz 1 1 h
  have plain := ordinary 1 1
  grind

end Wronskian

def firstJetProduct (x y : Int × Int) : Int × Int :=
  (x.1 * y.1, x.1 * y.2 + x.2 * y.1)

def firstJetWronskian (x y : Int × Int) : Int := x.1 * y.2 - x.2 * y.1

theorem firstJet_counterexample :
    firstJetWronskian (firstJetProduct (1, 0) (1, 0)) (0, 1) ≠
      firstJetWronskian (1, 0) (0, 1) + firstJetWronskian (1, 0) (0, 1) := by
  decide

/-- First and second coordinates record the exponents of 2 and 3. -/
theorem ps_exponent_subgroup (a b : Int) :
    (∃ j k : Int, a = 2 * j ∧ b = k - j) ↔ a % 2 = 0 := by
  constructor
  · intro h
    rcases h with ⟨j, k, hj, hk⟩
    omega
  · intro ha
    refine ⟨a / 2, b + a / 2, ?_, ?_⟩ <;> omega

theorem octave_omitted : ¬ ∃ j k : Int, (1 : Int) = 2*j ∧ (0 : Int) = k-j := by
  rw [ps_exponent_subgroup]
  decide

#print axioms wronskian_first_slot_defect
#print axioms wronskian_not_first_slot_leibniz
#print axioms firstJet_counterexample
#print axioms ps_exponent_subgroup
#print axioms octave_omitted

end ACS
