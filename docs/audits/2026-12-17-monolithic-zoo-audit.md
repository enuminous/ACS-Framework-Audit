# Monolithic Zoo Audit — ACS Framework

**Audit ID:** MZ-ACS-2026-12-17  
**Target:** [tensorrent/ACS-Framework](https://github.com/tensorrent/ACS-Framework)  
**Audit repository:** [enuminous/ACS-Framework-Audit](https://github.com/enuminous/ACS-Framework-Audit)  
**Audit date:** 17 December 2026  
**Target snapshot:** `main` at `76c744d94ceaad6e840b38ed6bcb2b069982bd58`  
**Method:** Read-only repository, source, evidence, manifest, workflow, and selected mathematical-claim review. Current CI was inspected through GitHub Actions run records and job logs.

> **Disposition: CONDITIONAL RESEARCH ACCEPTANCE.** The 24 September publication baseline has a strong documented verification record, but the latest 16 December target revision fails its publication-integrity gate. The latest workflow's integrity failure blocks fresh scientific checks, canonical tests, and manuscript rebuilding. Independent assurance of the latest release is therefore withheld.

## 1. Executive summary

The ACS Framework is a large research repository combining scientific manuscripts, computational experiments, formal proofs, historical evidence, reproducibility tooling, and an interactive documentary site. The project has made a serious effort to preserve falsified claims, failed attempts, input limitations, and the distinction between exact mathematics, numerical evidence, and physical interpretation.

This audit identifies one immediate release-blocking defect and several medium-priority controls to improve the reliability of the publication and research record.

The most consequential current finding is not a newly discovered mathematical contradiction. It is a **publication-integrity failure**: ten files in the 16 December `main` snapshot do not match their expected SHA-256 hashes in the frozen 24 September publication manifest. The current Actions workflow consequently stops before the science driver and canonical tests can run, and skips the manuscript build.

The underlying 24 September publication evidence reports 58/58 scoped scientific checks passed, 46 canonical tests, and 35/35 manuscript builds. Those are meaningful historical results, but they do not certify the changed 16 December revision.

## 2. Scope, evidence, and limitations

### In scope

- Repository structure, documentation and claim/evidence mapping.
- Publication manifests, hash integrity, provenance and receipt handling.
- CI workflows, test sequencing and manuscript compilation.
- Selected mathematical and computational claims from the current consolidated papers and evidence reports.
- Lean proof boundaries and numerical-data precision controls.
- External reference handling and selected supply-chain controls.
- Remediation requirements for a reproducible release.

### Snapshot and evidence

The target snapshot is the full commit:

```
76c744d94ceaad6e840b38ed6bcb2b069982bd58
```

The commit is titled “Publish the December 16 Zeta Moiré Line research note” and changes the site index and adds a dated Zeta Moiré Line PDF and landing page. The target's latest Actions history includes:

- Publication workflow run [#49820968464](https://github.com/tensorrent/ACS-Framework/actions/runs/49820968464): **failure**.
- Documentary-site workflow run [#49820968368](https://github.com/tensorrent/ACS-Framework/actions/runs/49820968368): **success**.

The audit used GitHub repository metadata, source files, the frozen manifest, evidence reports, workflow configuration and logs. No local checkout or complete independent execution of every repository experiment was performed in this audit. Findings below explicitly distinguish direct workflow evidence, source inspection, historical receipts, and unrerun mathematical assertions.

### Not claimed

This document is not a complete proof review of all 35 manuscripts, a reexecution of every PDE or stochastic experiment, a certification of external physical interpretations, or an independent proof of the Riemann Hypothesis. Passing software tests do not constitute experimental confirmation or establish that a mathematical model describes nature.

## 3. Overall disposition

| Area | Disposition | Reason |
|---|---|---|
| Repository architecture | PASS | Canonical papers, evidence, code, Lean and historical records are structurally separated. |
| Latest publication integrity | FAIL | Ten SHA-256 mismatches against the September frozen manifest. |
| Latest scientific verification | BLOCKED | The integrity gate fails before the science driver. |
| Latest canonical test suite | NOT RUN | Skipped following the integrity failure. |
| Latest manuscript build | NOT RUN | Skipped following the integrity failure. |
| Documentary site | PASS | Site workflow succeeded on the same snapshot. |
| Historical publication baseline | PASS, HISTORICAL | Preserved reports document 58/58 scoped checks and 35/35 builds. |
| Mathematical claim boundaries | QUALIFIED | Core papers generally state assumptions and limits; full independent proof review not performed. |
| Provenance and evidence retention | PARTIAL | Strong receipts and archives, but current release drift is unresolved. |
| Supply-chain security | PARTIAL | Several good controls; dedicated security gates not established in inspected workflow. |
| External citation reachability | PARTIAL | Navigation checker counts external URLs but does not fetch them. |

## 4. P0 finding — publication-integrity gate failure

**Finding ID:** MZ-001  
**Severity:** P0 — release-blocking  
**Status:** CONFIRMED

The latest publication run at commit `76c744d9` failed in both the manuscript and scientific-verification jobs. Both jobs execute the integrity checker before their substantive work.

The verifier reports:

| Metric | Latest logged result |
|---|---:|
| Manuscripts | 35 |
| Amended manuscripts | 33 |
| Manifest entries | 561 |
| Receipt references verified | 516 |
| Relocated references | 16 |
| Archive-only references | 0 |
| Manifest mismatches | 10 |

The ten mismatches are:

1. `papers/ACS_Deterministic_AI_Stack_PDR.tex`
2. `papers/Form_Function_and_Asymmetry.tex`
3. `papers/core_trilogy/Holographic_Spectral_Inversion.tex`
4. `papers/core_trilogy/Palatini_Gauge_Attractor.tex`
5. `papers/core_trilogy/Riemann_Spectral_Critical_Line.tex`
6. `papers/core_trilogy/Spectral_Witness_Refinement.tex`
7. `papers/methodology/Spectral_Rigidity_Shuffle_Knife.tex`
8. `papers/methodology/Spectral_Rigidity_Shuffle_Knife.pdf`
9. `papers/updates/ACS_Action_Identifiability.tex`
10. `papers/updates/ACS_Condensate_Carrier_Boundary.tex`

### Confirmed example of publication drift

Commit [`04dbfa3899174740a2a5d38de8975141b1a693a6`](https://github.com/tensorrent/ACS-Framework/commit/04dbfa3899174740a2a5d38de8975141b1a693a6), dated 11 December, modifies the Shuffle Knife LaTeX author line, adds an AI-use disclosure, and rebuilds its PDF. The September manifest still records the older hashes for these files.

This is a confirmed example of an intentional manuscript edit that was not reconciled with the frozen manifest. It does not establish the cause of every other mismatch. Each of the remaining mismatches needs its own change-history and provenance review.

### Workflow consequences

The December 16 run log demonstrates:

- Navigation check: passed.
- Publication integrity: failed.
- Science-driver execution: blocked.
- Canonical pytest suite: skipped.
- Manuscript build: skipped.
- Artifact upload: completed, but the uploaded artifact is not a successful verification result.

The separate documentary-site deployment succeeded. Site deployment is not a substitute for publication integrity or scientific verification.

### Required remediation

Do not automatically regenerate the old manifest and overwrite the historical record. Instead:

1. Preserve the 24 September publication manifest and its referenced bytes as the historical release boundary.
2. Trace every changed file to its introducing commit, author intent, associated PDF, and any relevant evidence receipt.
3. Decide whether each change is an authorized amendment, an accidental modification, or an unexplained mismatch.
4. Create a new dated publication revision with a new manifest and explicit supersession links, retaining the old publication unchanged.
5. Run integrity, science, canonical tests and builds on the new revision.
6. Compare rebuilt PDFs to committed PDFs and inspect visual/layout diagnostics.
7. Have a second reviewer verify the new manifest and release result.

**Acceptance criterion:** all manifest and receipt checks pass on the new publication revision; science and test suites execute rather than skip; all canonical manuscripts compile; artifact hashes and visual-review status are recorded.

Sources: [latest workflow](https://github.com/tensorrent/ACS-Framework/actions/runs/49820968464), [frozen manifest](https://github.com/tensorrent/ACS-Framework/blob/main/docs/publication/2026-09-24/publication-manifest.json), [integrity verifier](https://github.com/tensorrent/ACS-Framework/blob/main/scripts/verify_publication.py), [11 December manuscript change](https://github.com/tensorrent/ACS-Framework/commit/04dbfa3899174740a2a5d38de8975141b1a693a6).

## 5. Repository architecture and research governance

**Finding ID:** MZ-002  
**Severity:** Informational / improvement  
**Status:** PASS with recommendations

The repository has several commendable structural features:

- 35 canonical LaTeX manuscripts and committed PDFs.
- A paper catalog and a claim-to-code manifest.
- A research glossary and elimination ledger.
- Dedicated documentation and reproducibility guides.
- A large retained evidence tree with source snapshots and receipts.
- Separate code surfaces for canonical checks, historical research instruments, and frontier verification.
- A Lean source and dependency-lock surface.
- A documentary site distinct from the scientific build.

The repository explicitly separates historical evidence from fresh checks and says that not every archived experiment is part of portable CI. It also preserves incomplete and failed executions instead of silently replacing them with a passing derivative calculation.

### Improvement: authoritative claim registry

The claim-to-code manifest is extensive, but the corpus would benefit from a machine-readable registry with one record per externally relied-upon claim. Required fields should include:

- Stable claim ID and current statement.
- Source paper and exact section.
- Model assumptions and input domain.
- Source files and immutable commit.
- Test command and environment lock.
- Evidence receipt and artifact hashes.
- Verification tier and current status.
- Independent reviewer and scope.
- Failed attempts, counterexamples and falsification history.
- Superseding or withdrawn claim IDs.

The registry should distinguish a check that a source file is unchanged from a check that reruns the underlying mathematics.

## 6. Verification architecture and historical baseline

**Finding ID:** MZ-003  
**Severity:** Medium  
**Status:** PASS historically; latest run blocked

The September publication record documents a portable verification layer comprising:

| Layer | Historical reported result | Scope |
|---|---:|---|
| Publication integrity | 516 verified receipt references | Hash and inventory checks |
| Scientific driver | 58/58 passed | Scoped action, normalization, RG, exact-root and carrier checks |
| Canonical pytest | 46 tests | Curated canonical code suite |
| Manuscript build | 35/35 passed | Canonical LaTeX documents |
| Navigation | 7 pages, 225 local links in latest run | Maintained internal navigation surface |

The publication science driver includes checks for:

- 17 homogeneous quartics and four homogeneous quadratics.
- Neutral restrictions and invariant-basis rank.
- Six invisible quartic directions on the neutral family.
- Full stationary scalar spectra, tadpoles and Goldstone directions.
- Identical neutral Hessians with distinct transverse stability.
- Independent finite-difference derivatives.
- Complex noncommuting flavor witnesses.
- Action, gauge-mass and complex-flavor scale transformations.
- Conditional RG boundary sensitivity.
- Exact real-root analysis of the stated historical quartic proxy.
- Several negative controls concerning covering maps, capacitance, curvature, representation and carrier claims.

These checks are useful because they are tied to stated model boundaries and reproducible source code. Their meaning is limited to their tested statements and declared assumptions.

### Improvement: CI should preserve independent job visibility

At present, a single integrity failure prevents the science driver from executing. That is appropriate for a release gate, but it reduces diagnostic visibility. A separate non-release-gating diagnostic job could run safe, read-only tests and publish their reports even when the release manifest fails. It must clearly label such results as diagnostics and must not allow a failed integrity gate to become a release pass.

## 7. Scientific claim review

This section assesses the logic and documented limitations of selected current consolidated results. It is not a new peer review of every theorem.

### 7.1 Complete scalar action and identifiability

**Finding ID:** MZ-004  
**Status:** QUALIFIED — strong scoped result

The action-identifiability paper specifies 68 real scalar coordinates, 17 quartic invariants, four quadratic invariants, and a nontrivial kinetic metric.

Its key methodological strength is that it does not infer full stability from a restricted neutral background. The paper reports a counterfamily with identical neutral data and different physical transverse spectra:

| Counterfamily parameter | Positive modes | Flat modes | Negative modes |
|---:|---:|---:|---:|
| (k=1/5) | 56 | 0 | 0 |
| (k=0) | 44 | 12 | 0 |
| (k=-1/5) | 6 | 0 | 50 |

Twelve gauge Goldstone directions are excluded from those counts.

The paper also states a homogeneous action-scaling family. Quadratic and quartic homogeneity imply that an allowed rescaling of fields and dimensionful coefficients changes physical mass scales while retaining dimensionless structure. This is a valid identifiability boundary for the specified action; it does not prove that an augmented theory could not supply another selector.

The September science report records fresh checks of the invariant counts, neutral restriction, counterfamily spectra, coordinate invariance, derivatives, and scaling. Those checks are currently historical, not confirmed on the December 16 snapshot because the latest integrity gate blocks execution.

**Disposition:** retain as a central scoped mathematical result. Require fresh validation after manifest recovery and an independent review of the invariant basis, kinetic metric, gauge-orbit rank and stability certificate.

Source: [action-identifiability paper](https://github.com/tensorrent/ACS-Framework/blob/main/papers/updates/ACS_Action_Identifiability.tex).

### 7.2 Condensate binding and carrier identification

**Finding ID:** MZ-005  
**Status:** CONDITIONAL — physical identification unresolved

The carrier paper usefully separates:

1. Existence of a localized bound solution in a specified classical scalar model.
2. Stability of that solution when charge-breaking and additional gauge carriers are considered.
3. Identification of the configuration with an actual elementary particle.

The paper does not treat a conditional classical binding result as proof of physical particle identity. It retains missing microscopic mapping, physical coefficient selection, vacuum choice, charge-sector interpretation and quantum-state inputs.

The historical endpoint record reports 95 passing checks and one incomplete Phase-6 source replay. A later exact root calculation resolves a subproblem of the historical source equations but does not turn the incomplete full source replay into a successful execution. This distinction is essential and is correctly preserved in the documentation.

**Disposition:** retain binding results at their stated model-specific scope. Do not claim physical particle identification or a complete particle prediction.

Sources: [carrier-boundary paper](https://github.com/tensorrent/ACS-Framework/blob/main/papers/updates/ACS_Condensate_Carrier_Boundary.tex), [endpoint audit](https://github.com/tensorrent/ACS-Framework/blob/main/docs/condensate_energy/endpoint_audit/README.md).

### 7.3 Prime and zero research

**Finding ID:** MZ-006  
**Status:** CONDITIONAL — finite and scoped results only

The prime/zero program includes finite spectral and spacing analysis, shuffle/surrogate experiments, explicit-formula comparisons, ordinate-based computations and selected formalizations.

The September source/data delta addresses a genuine numerical hazard: rounded ordinates can yield an incorrect endpoint count when their uncertainty interval straddles the chosen endpoint. The repository also records a finite normalized-sum overflow correction and separate high-precision checks.

The source/data report says that five selected ordinates were independently recomputed with Arb and mpmath, while the full 100,000-ordinate data remain tied to the primary table and its uncertainty statements. It does not claim that these five recalculations independently recertify every ordinate.

The following boundaries must remain explicit:

- Finite spectral agreement does not construct a natural Hilbert–Pólya operator.
- A finite-sum inequality does not prove the corresponding infinite arithmetic bound.
- Finite-sample statistics do not prove RH.
- A finite-data enclosure does not discharge the omitted infinite tail.
- Two numerical implementations may share algorithms, inputs, libraries or assumptions and therefore are not automatically independent.

**Disposition:** retain finite mathematical and numerical findings. No RH proof or natural spectral operator is established by these checks.

Sources: [frontier source/data audit](https://github.com/tensorrent/ACS-Framework/blob/main/docs/frontier/2026-09-12-source-delta/README.md), [dataset audit artifact](https://github.com/tensorrent/ACS-Framework/blob/main/docs/frontier/2026-09-12-source-delta/Dataset_Audit.json).

### 7.4 Lean formalization

**Finding ID:** MZ-007  
**Status:** QUALIFIED — selected propositions only

The repository maintains a standalone Lean core file and a separate frontier project with a pinned Lean/Mathlib environment, dependency lock, source hashes, axiom output and mutation tests.

The frontier guide documents checks of selected files, explicit theorem axiom dependencies, rejection of `sorryAx` dependencies in the audited output, and negative controls that alter mathematical statements.

This is valuable formalization practice. It does not certify every numerical routine, physical premise, paper derivation or archived experiment.

Cross-version checking is reproducibility against two Lean versions, not necessarily an independently implemented proof kernel. The standard Lean axioms and declared dependency trust base also remain part of the proof's foundation.

**Disposition:** preserve formal proofs at their exact theorem and hypothesis scope; introduce a claim-to-Lean-theorem index for statements publicly described as formally verified.

Source: [frontier Lean reproduction guide](https://github.com/tensorrent/ACS-Framework/blob/main/code/frontier_verification/README.md).

## 8. Reproducibility, provenance and archival integrity

**Finding ID:** MZ-008  
**Severity:** High for release control  
**Status:** PARTIAL

Strong practices include:

- A versioned 561-entry publication manifest.
- Receipt references and explicit relocation maps.
- Source snapshots for historical calculations.
- Retained failed runs and error logs.
- Pinned direct Python dependencies.
- A declared Python 3.12 runtime.
- Single-threaded BLAS/OpenMP settings for relevant workflows.
- A pinned Tectonic release with a verified SHA-256.
- Separate integrity-only and fresh-science entry points.

The current ten hash mismatches show that the original preservation strategy is not yet being applied consistently to later source edits. A frozen manifest should represent an immutable release, not a mutable target that contributors regenerate without review.

### Required release protocol

1. Freeze source, papers, evidence receipts, dependency locks and outputs.
2. Verify the old release against its original manifest.
3. Prepare a new revision without editing the old release record.
4. Record every intended change with author, reason, related claim IDs and evidence.
5. Rebuild PDFs and compare them to committed artifacts.
6. Run fresh science and canonical tests.
7. Perform the visual/layout and reference review.
8. Generate a new manifest and supersession record.
9. Obtain an independent review of the release evidence.

Direct pins in a requirements file are useful, but a fully reproducible environment should also lock transitive dependencies and their hashes.

## 9. Security and software supply chain

**Finding ID:** MZ-009  
**Severity:** Medium  
**Status:** PARTIAL — no comprehensive security gate established in inspected workflow

Positive controls in the inspected publication workflow include:

- `contents: read` permissions.
- GitHub Actions pinned to commit SHAs.
- A checksum-verified official Tectonic release.
- GitHub-hosted execution environments.
- Explicit timeouts and concurrency handling.

The inspected workflow does not show a dedicated, comprehensive security stage for dependency vulnerability scanning, secret detection, general static analysis, workflow linting or SBOM generation.

This is an absence of demonstrated pipeline coverage, not evidence that the repository contains an exploitable vulnerability or leaked credential.

### Recommended controls

| Control | Suggested implementation |
|---|---|
| Dependency vulnerability audit | pip-audit |
| Python security lint | Bandit or equivalent |
| Actions workflow security | zizmor |
| Secret detection | Gitleaks |
| Static analysis | CodeQL |
| Dependency inventory | SBOM, such as CycloneDX |
| Reproducible environment | Hash-locked direct and transitive dependencies |

The latest observed workflow also emits Node 20 deprecation warnings for actions pinned to older releases while GitHub runners force Node 24. Review and update those action pins to maintained compatible releases.

## 10. Documentation and external references

**Finding ID:** MZ-010  
**Severity:** Low/Medium  
**Status:** PARTIAL

The latest navigation job reports seven maintained pages, 225 local links, 35 canonical papers, 21 evidence reports, and zero local-link failures.

The navigation checker expressly counts external URLs without fetching them. The latest run reports 25 external links not fetched.

Consequently, the navigation pass establishes local link integrity, not external-source availability or citation correctness.

Recommended separate reference validation:

- HTTP(S) reachability and redirect records.
- DOI resolution and metadata.
- arXiv identifier and version checks.
- Primary-versus-secondary source classification.
- Publication date and correction/retraction checks.
- Claim-to-reference relevance review.

A reachable URL is not proof that the cited work supports the claim.

## 11. Consolidated findings register

| ID | Area | Status | Severity | Disposition |
|---|---|---|---|---|
| MZ-001 | Publication integrity | FAIL | P0 | Reconcile ten hash mismatches and issue a new immutable publication revision. |
| MZ-002 | Repository architecture | PASS with improvement | Informational | Add authoritative claim registry. |
| MZ-003 | Verification architecture | Historical pass; current blocked | High | Rerun full gate on corrected release. |
| MZ-004 | Scalar action/identifiability | QUALIFIED | Research | Preserve; fresh rerun and independent mathematical review. |
| MZ-005 | Condensate binding | CONDITIONAL | Research | Preserve model boundary; physical identification unresolved. |
| MZ-006 | Prime/zero | CONDITIONAL | Research | Preserve finite-data scope; no RH claim. |
| MZ-007 | Lean proofs | QUALIFIED | Research | Map individual claims to checked theorem statements. |
| MZ-008 | Provenance | PARTIAL | High | Preserve frozen history; version release manifests. |
| MZ-009 | Supply chain | PARTIAL | Medium | Add security and dependency controls. |
| MZ-010 | External references | PARTIAL | Low/Medium | Add external bibliography validation. |

## 12. Remediation plan and acceptance gates

### P0 — Publication integrity recovery

- Trace all ten mismatches individually.
- Establish the intended or accidental status of every change.
- Preserve the September release unchanged.
- Produce a dated successor manifest and explicit supersession record.

**Acceptance:** zero manifest failures; no unexplained hash changes.

### P1 — Fresh full verification

- Run the navigation job.
- Run integrity verification.
- Execute all 58 scoped scientific checks.
- Execute all 46 canonical tests.
- Build all 35 manuscripts.
- Compare rebuilt artifacts against the intended committed versions.
- Inspect PDF layout and citation diagnostics.

**Acceptance:** all required jobs execute and pass; none are skipped because of an earlier integrity failure.

### P2 — Security and dependency hygiene

- Add dependency, secret, static-code and workflow security gates.
- Add full dependency hash locking and SBOM generation.
- Update deprecated workflow action runtimes after compatibility review.

**Acceptance:** reports retained in the release artifact and no unresolved high-severity supply-chain findings.

### P3 — Research evidence registry

- Create stable claim IDs.
- Map claims to hypotheses, exact source revisions, tests, receipts and reviewers.
- Record failures and supersessions.
- Prevent verification-tier promotion without an explicit review and new evidence.

**Acceptance:** every central published claim has a traceable evidence and limitation record.

### P4 — Independent review

Prioritize the full scalar invariant basis and stability counterfamily, the condensate binding and carrier boundary, and selected frontier/Lean propositions. Reviewers should receive frozen inputs, exact commands, source hashes and the claimed conclusion, not only a narrative summary.

**Acceptance:** review reports identify reproduced results, failed replications, shared trust assumptions and unresolved external inputs.

## 13. Final disposition

The ACS Framework has a credible and unusually extensive research-preservation architecture. It has documented scoped mathematical and computational checks, maintains an elimination ledger, and has shown a willingness to correct prior overstatements and preserve incomplete work.

The September 24 publication record provides substantial historical evidence of scoped reproducibility: 58 scientific checks, 46 canonical tests, and 35 manuscript builds. The December 16 revision, however, fails the frozen-manifest gate, preventing the current workflow from confirming that same record for the current repository state.

**Monolithic disposition: CONDITIONAL RESEARCH ACCEPTANCE; CURRENT PUBLICATION INTEGRITY FAIL; INDEPENDENT ASSURANCE WITHHELD PENDING REMEDIATION AND FRESH EXECUTION.**

This is a software, evidence-governance and scoped mathematical audit. It is not a claim that every ACS scientific proposition is false, nor an endorsement of physical claims beyond their stated assumptions.

---

## Primary repository records

- [Upstream repository](https://github.com/tensorrent/ACS-Framework)
- [Exact audited commit](https://github.com/tensorrent/ACS-Framework/commit/76c744d94ceaad6e840b38ed6bcb2b069982bd58)
- [Latest publication workflow](https://github.com/tensorrent/ACS-Framework/actions/runs/49820968464)
- [Latest documentary-site workflow](https://github.com/tensorrent/ACS-Framework/actions/runs/49820968368)
- [Publication manifest](https://github.com/tensorrent/ACS-Framework/blob/main/docs/publication/2026-09-24/publication-manifest.json)
- [Publication integrity verifier](https://github.com/tensorrent/ACS-Framework/blob/main/scripts/verify_publication.py)
- [Scientific verification driver](https://github.com/tensorrent/ACS-Framework/blob/main/code/publication_20260924/verify_science.py)
- [Publication record](https://github.com/tensorrent/ACS-Framework/blob/main/docs/publication/2026-09-24/README.md)
- [Condensate endpoint audit](https://github.com/tensorrent/ACS-Framework/blob/main/docs/condensate_energy/endpoint_audit/README.md)
- [Frontier source/data audit](https://github.com/tensorrent/ACS-Framework/blob/main/docs/frontier/2026-09-12-source-delta/README.md)
- [Frontier Lean guide](https://github.com/tensorrent/ACS-Framework/blob/main/code/frontier_verification/README.md)
