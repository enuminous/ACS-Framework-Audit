import Lean

/-!
Small, independent ACS checks. They are not a formalization of transfer entropy
for a dynamical system, of the BCH expansion itself, or of a whole manuscript.
-/

namespace ACS.DependencyAudit

/-- An integer 2 by 2 matrix in row-major order. -/
abbrev Mat2 := Int × Int × Int × Int

def mul : Mat2 → Mat2 → Mat2
  | (a, b, c, d), (e, f, g, h) => (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)

def add : Mat2 → Mat2 → Mat2
  | (a, b, c, d), (e, f, g, h) => (a+e, b+f, c+g, d+h)

def sub : Mat2 → Mat2 → Mat2
  | (a, b, c, d), (e, f, g, h) => (a-e, b-f, c-g, d-h)

def bracket (A B : Mat2) : Mat2 := sub (mul A B) (mul B A)

def X : Mat2 := (0, 1, 0, 0)
def Y : Mat2 := (0, 0, 1, 0)

/-- Concrete monograph proof audit. The symmetric expression displayed in the
BCH–TE derivation and the matrix commutator can differ, even exactly. -/
theorem symmetricExpression_not_commutator :
    sub (add (mul X Y) (mul Y X)) (mul (add X Y) (add X Y)) ≠ bracket X Y := by
  decide

/-- Concrete Paper D control: the bracket in the usual homogeneous degree-four
BCH term is nonzero. Here only the integer bracket is formalized; translating it
into a BCH coefficient uses the standard expansion and characteristic zero. -/
theorem fourthBracket_value :
    bracket Y (bracket X (bracket X Y)) = ((2, 0, 0, -2) : Mat2) := by
  decide

theorem fourthBracket_nonzero :
    bracket Y (bracket X (bracket X Y)) ≠ ((0, 0, 0, 0) : Mat2) := by
  decide

/-- Paper C's same-process relabeling subclaim. This integer-valued algebra
model proves no claim about a transition to an altered physical process. -/
theorem swappingDirectedReadouts (xy yx : Int) :
    yx - xy = -(xy - yx) :=
  (Int.neg_sub xy yx).symm

#print axioms symmetricExpression_not_commutator
#print axioms fourthBracket_value
#print axioms fourthBracket_nonzero
#print axioms swappingDirectedReadouts

end ACS.DependencyAudit
