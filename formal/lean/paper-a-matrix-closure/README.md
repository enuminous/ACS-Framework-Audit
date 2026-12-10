# Paper A algebra follow-up

Run `lean MatrixClosure.lean` with Lean v4.35.0 (no Mathlib).
`LEAN-RECEIPT.txt` records exact compiler, digest and axiom output.

- `trace_commutator`: for every finite square dimension and commutative coefficient ring, tr(AB−BA)=0. No tracelessness or skew-Hermitian assumption on inputs is needed.
- `skewHermitian_commutator`: let the scalar star preserve zero, sums and differences and reverse products; for matrices satisfying A†=−A and B†=−B, the commutator satisfies [A,B]†=−[A,B]. Here † means the entrywise scalar star after transposition. Ordinary complex conjugation is an instance of the stated identities; this core-only file does not import Mathlib's Complex type.
- The finite-sum interchange needed for trace cyclicity is proved by induction in the file rather than axiomatically assumed.

This certifies finite matrix closure, not that a proposed J necessarily maps an independent bracket homomorphically, not uniqueness of the Lie-algebra embedding or the assumptions that pick one, and not phenomenological claims.
