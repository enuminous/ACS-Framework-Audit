# ACS and the active GRH work: first checked Lean lemmas

This is an independently checked source bundle, not a reproduction of an entire paper, an assertion of novelty, or an RH/GRH proof. It uses the official Lean 4.35.0 core toolchain and no Mathlib dependency.

- **ACSProofs.lean:** exact first-slot Leibniz defect for the Wronskian convention used here; a formal counterexample to ordinary Leibniz; N1’s exponent-coordinate parity restriction and omitted octave.
- **DependencyAudit.lean:** the displayed symmetric operator expression in the monograph’s BCH–transfer-entropy argument differs from a commutator for concrete 2×2 matrices. The nested bracket in Paper D’s fourth-order BCH control is nonzero. Paper C’s sign flips under a literal exchange of the same two readouts; no change-of-dynamics theorem is asserted.
- **WeightedRampCore.lean** checks the finite weighted identity over a field, with nonzero endpoint. **WeightedRampRat.lean** separately checks its rational specialization. It checks the normalization algebra connecting the uncentered Paper B addendum ramp to the weighted inert-prime ramp described in Michael Rubinstein’s *An Outline of the Shortened Proof of the Riemann Hypothesis*, Definition 2.1, and Olga Holtz’s *The Riemann Hypothesis for humans*, §2, (1). Rational specialization does not certify real log weights, a prime error bound, sampling/pole survival, or a new proof. The analytic kernel itself is classical.

With Lean 4.35.0 installed, run from this directory:

    lean ACSProofs.lean
    lean DependencyAudit.lean
    lean WeightedRampCore.lean
    lean WeightedRampRat.lean

LEAN-CHECKS.txt records the version, compiler output and axiom checks. Standard Lean axioms (propext, choice and quotient soundness where shown) are distinguished from unproved placeholders; no theorem depends on sorryAx.

Sources: [ACS Framework](https://github.com/tensorrent/ACS-Framework), [Rubinstein outline](https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/rh-outline.pdf), [Holtz preprint](https://arxiv.org/abs/2612.03144), and [Sernau’s existing Lean development](https://github.com/lsernau/grh-lean).

## Paper A matrix closure follow-up

[Two further Lean checks](paper-a-matrix-closure/README.md) prove that a finite matrix commutator is traceless over a commutative ring, and that skew-Hermitian matrices are closed under commutation given the stated scalar conjugation laws. These checks do not assert uniqueness of the embedding, compatibility of a proposed map with an independent bracket, or a physics claim.
