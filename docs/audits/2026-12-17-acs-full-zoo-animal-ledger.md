# Monolithic Zoo — Full Animal-by-Animal Audit Record: ACS Framework

**Audit ID:** MZ-ACS-FULL-2026-12-17  
**Target:** [tensorrent/ACS-Framework](https://github.com/tensorrent/ACS-Framework)  
**Audit record:** [enuminous/ACS-Framework-Audit](https://github.com/enuminous/ACS-Framework-Audit)  
**Date:** 17 December 2026  
**ACS snapshot:** `76c744d94ceaad6e840b38ed6bcb2b069982bd58`  
**Zoo registry source:** [Monolithic-Zoo-Lean4](https://github.com/enuminous/Monolithic-Zoo-Lean4), 46-animal registry  
**Zoo source snapshot inspected:** `main` at `1bc8e595a4ae5a9e57a29ccd199309143b920865`  
**Method:** full roster accounting and animal-by-animal documentary applicability assessment against the ACS audit evidence. This is not a claim that 53 independent animal pipelines were executed against ACS.

## 1. Executive disposition

**Overall: UNRESOLVED for full Zoo certification. No animal-level PASS or FAIL is assigned in this desk assessment.**

The audit accounts for all 46 canonical animals, all five formalized extension decision procedures, standalone PEGASUS, and the previously named HUMMINGBIRD contract lookup: **53 accounted-for entries**. The 46 core animals remain the canonical Zoo registry. The five extensions, PEGASUS, and HUMMINGBIRD are separately accounted for and are not silently added to that core count.

| Disposition | Core 46 | Extensions / standalone | Total |
|---|---:|---:|---:|
| PASS | 0 | 0 | 0 |
| FAIL | 0 | 0 | 0 |
| UNRESOLVED | 15 | 4 | 19 |
| NOT_APPLICABLE | 31 | 3 | 34 |
| **Accounted for** | **46** | **7** | **53** |

These are audit-scope dispositions, not a tally of executed experiments. UNRESOLVED means that a potentially relevant question lacks the target-specific input, frozen adapter, or completed replay needed for a verdict. NOT_APPLICABLE means the animal's defined operation has no demonstrated target domain in this ACS repository snapshot. Neither is a pass.

The earlier repository-level audit remains controlling: conditional research acceptance; ACS publication integrity FAIL; independent assurance withheld pending remediation and fresh full execution.

## 2. Status definitions and evidence discipline

- **PASS:** the animal's fixed operation was applied to target-specific inputs and its bounded criterion passed with a reproducible receipt.
- **FAIL:** a reproducible contradiction or violation of the animal's declared criterion was demonstrated on applicable target inputs.
- **UNRESOLVED:** the operation may apply, but required target inputs, adapters, provenance, definitions, or replay are missing or incomplete.
- **NOT_APPLICABLE:** the target snapshot does not contain the domain event or data type required by that animal's fixed operation.

No animal receives PASS merely because its Lean module compiles, a synthetic fixture passes, a paper asserts a result, or a different animal's check succeeds. No animal receives FAIL merely because ACS has an unresolved scientific claim or a failed publication gate; the failure must be within that animal's own declared criterion.

## 3. Core registry — 46 animals

The names and order below follow `Registry.lean` and `coverage.json`. Scope descriptions follow the Zoo's published [COVERAGE.md](https://github.com/enuminous/Monolithic-Zoo-Lean4/blob/main/COVERAGE.md). The assessment column concerns applicability to the ACS target, not whether the Zoo's own Lean model is valid.

| # | Animal | Fixed operation / scope | ACS disposition | Target-specific reason and next evidence |
|---:|---|---|---|---|
| 15 | ANT | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 45 | AXOLOTL | Recovery, efficiency, and resilience; transformation/invariants supplied. | **UNRESOLVED** | A remediation path exists for the publication-integrity failure, but no completed recovery transformation and post-recovery invariant set are available in the target snapshot. |
| 19 | BAT | Verdict kernel with source-placebo precedence; fitting excluded. | **UNRESOLVED** | ACS has provenance manifests, historical records, and integrity gates, but no target-specific BAT input was assembled to test source-placebo precedence against its actual fitting/evaluation record. |
| 29 | BEAVER | Acceptance contract including bounds and rollback flags; external repair not certified. | **UNRESOLVED** | The ACS publication workflow has a concrete release-gate failure and a documented remediation plan. The target's acceptance bounds, rollback flags, and repair execution have not been encoded and replayed as a Beaver case. |
| 31 | BISON | Single-component queue transition; exact natural-number capacity bound. | **NOT_APPLICABLE** | No ACS queue transition or capacity-bound event record was identified. |
| 44 | BONOBO | Gain, exploitation, and cooperation score; dispersion supplied. | **NOT_APPLICABLE** | No target-specific cooperation/gain/exploitation score and dispersion record was identified. |
| 46 | BUTTERFLY | Layer update, amplification, and bounded trajectory; graph comparison excluded. | **NOT_APPLICABLE** | No target-specific layered update/trajectory input was identified for Butterfly. |
| 10 | CAT | Ablation penalty and sign classifier; exact-integer sign reference. | **UNRESOLVED** | ACS contains ablation, counterfamily, and negative-control work, but this audit did not freeze a CAT-native component-removal case with the required baseline, ablated value, metric direction, and tolerance. Map one published ablation to the native schema before scoring. |
| 27 | CHAMELEON | Unexplained/noise-adjusted excess; centroid distances supplied. | **NOT_APPLICABLE** | No target-specific centroid-distance and noise-adjusted excess record was identified. |
| 40 | COBRA | Persistent/proxy divergence and risk kernels; deltas supplied. | **UNRESOLVED** | ACS contains claims with model-specific versus physical interpretations, but no paired persistent/proxy deltas and risk record were mapped to Cobra. |
| 7 | CRAB | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 21 | CROCODILE | Difference-in-differences kernel and conditional identification contract. | **NOT_APPLICABLE** | No ACS causal treatment/control time-series design with a difference-in-differences estimand was identified in the audited scope. |
| 14 | DOLPHIN | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 22 | DRAGON | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 6 | EAGLE | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 26 | ELEPHANT | Active-event filter and fuel-bounded lineage abstraction; full memory API excluded. | **NOT_APPLICABLE** | ACS is a research repository and publication workflow in this audit, not a target with the active-event/memory API input domain required by Elephant. |
| 42 | FALCON | Latency, missed-event, and reaction-margin kernel; streaming monitor excluded. | **NOT_APPLICABLE** | No ACS streaming threshold-monitor event series or latency/missed-event measurements were identified. |
| 11 | FOX | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 4 | GECKO | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 20 | HEDGEHOG | Generalization verdict and environment-separation obligation; training excluded. | **UNRESOLVED** | ACS contains numerical and computational claims, but no frozen training/evaluation environment pair and target-specific generalization record were mapped to this contract. |
| 5 | HIVE | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 37 | HORSE | Trust, workload, joint-effectiveness kernels, and handoff contract. | **NOT_APPLICABLE** | No ACS multi-agent workload/trust/handoff measurements were identified for this operation. |
| 28 | JELLYFISH | Dynamic edge weight, flow, next health, and harm; graph aggregation supplied. | **NOT_APPLICABLE** | No ACS target graph with the required dynamic edge/flow/health/harm measurements was identified. |
| 36 | LYNX | Novelty, yield, and emergence contract; reference distances supplied. | **NOT_APPLICABLE** | No target-specific novelty/yield reference-distance data were identified. |
| 24 | MAGPIE | Groundedness and history-dependent alarm; entropy/storage excluded. | **UNRESOLVED** | The ACS corpus preserves historical claims, amendments, and evidence, but no Magpie-native sequence of groundedness observations and history-dependent alarm inputs was frozen. |
| 30 | MANTIS | Calibrated z-score aggregation and state decision; baseline fitting supplied. | **NOT_APPLICABLE** | No target-specific calibrated z-score vector and frozen baseline were identified for Mantis. |
| 35 | MOLE | Observability gap and coverage-gated hidden-failure flag; indicators supplied. | **UNRESOLVED** | The failed ACS integrity gate prevented science, canonical tests, and builds from running. That gap is visible in CI, but a Mole-native indicator set and coverage-gated hidden-failure evaluation were not supplied. |
| 16 | MOTH | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 3 | OCTOPUS | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 34 | ORCA | Handoff checks and aggregate coordination formula; pairwise metrics supplied. | **NOT_APPLICABLE** | No multi-agent handoff event set with pairwise coordination metrics was identified as an ACS target output. |
| 2 | OWL | Rank aggregation over supplied component columns; feature extraction and training excluded. | **NOT_APPLICABLE** | No ACS target result was identified that uses OWL's specified precomputed component-column rank aggregation as its decision operation. AI-assisted authorship or model use is not that input domain. |
| 18 | PENGUIN | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 39 | PHOENIX | Recovery completeness and hold-window predicate; fidelity inputs supplied. | **UNRESOLVED** | ACS has a defined recovery plan for the release-integrity defect, but the repair, hold window, and post-repair fidelity evidence are not yet present in the audited snapshot. |
| 9 | PULSE | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 13 | RAVEN | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 43 | RHINO | Retention, amplification, and graceful-failure kernels; invariants supplied. | **UNRESOLVED** | ACS retains historical evidence and reports skipped jobs, but no Rhino-native retention/amplification invariants and graceful-failure record were supplied. |
| 33 | SALMON | Unresolved-mass kernel and fuel-bounded trace abstraction; weighted tracing excluded. | **UNRESOLVED** | ACS distinguishes unresolved claims and incomplete replay, but no Salmon-native unresolved-mass values and bounded trace inputs were supplied. |
| 17 | SHARK | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 8 | SHEPHERD | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 12 | SPIDER | Rank aggregation over supplied component columns. | **NOT_APPLICABLE** | No matching ACS component-rank matrix and fixed aggregation invocation were identified. |
| 38 | TERMITE | Agent update and synchronous mapping; graph-weighted inputs supplied. | **NOT_APPLICABLE** | No target agent-update stream with graph-weighted synchronous inputs was identified. |
| 1 | TORTOISE | Ordered split; temporal separation; Brier-gain contract. | **UNRESOLVED** | ACS contains dated research and historical experiment records, but this audit did not establish a frozen row-level dataset with an ordered train/test split and leakage-safe Brier comparison. Supply the exact dataset, split boundary, and replay. |
| 23 | TURTLE | Summary verdict and veto precedence; group normalization supplied. | **UNRESOLVED** | ACS has a publication-integrity gate and distinct downstream workflow outcomes. A full native Turtle report with normalized groups, veto inputs, and expected summary was not supplied or replayed. |
| 32 | WEASEL | Bounded finding filter; target search/enumeration remains external. | **UNRESOLVED** | The audit has a finite list of concrete findings, but no Weasel-native target-search result set, enumeration boundary, and bounded-filter invocation was frozen. |
| 41 | WHALE | Cumulative deviation, history gap, and stability formula; slope supplied. | **UNRESOLVED** | Manifest drift is a concrete history/provenance issue, but the required cumulative deviation series, slope, and stability inputs were not assembled. |
| 25 | WOLF | Local channel contribution, weight, EMA, and alarm contract; graph aggregation supplied. | **NOT_APPLICABLE** | No ACS target evidence was identified with the required per-channel contribution/weight/EMA event stream. |

### Core-roster interpretation

The 17 rank-aggregation animals (OWL, OCTOPUS, GECKO, HIVE, EAGLE, CRAB, SHEPHERD, PULSE, FOX, SPIDER, RAVEN, DOLPHIN, ANT, MOTH, SHARK, PENGUIN, DRAGON) are not treated as applicable merely because ACS used AI tools or has many papers. Their fixed formalized operation is rank aggregation over supplied component columns; the audited ACS evidence did not establish that input contract.

Several other animals are potentially relevant to research governance and release assurance (TORTOISE, CAT, BAT, HEDGEHOG, TURTLE, MAGPIE, BEAVER, WEASEL, SALMON, MOLE, PHOENIX, COBRA, WHALE, RHINO, AXOLOTL). They remain UNRESOLVED because a target-specific native input and replay have not been assembled. This is a concrete next-work list, not a finding that ACS failed all of those criteria.

## 4. Five formalized extension procedures

These are separately registered decision procedures; they do not change the historical 46-animal core roster. Their actual formalized scopes and exclusions are documented in [EXTENSION_COVERAGE.md](https://github.com/enuminous/Monolithic-Zoo-Lean4/blob/main/EXTENSION_COVERAGE.md) and [SOURCE_RECORD_COVERAGE.md](https://github.com/enuminous/Monolithic-Zoo-Lean4/blob/main/SOURCE_RECORD_COVERAGE.md).

| Extension | ACS disposition | Reason and required next step |
|---|---|---|
| CHIMERA | **NOT_APPLICABLE** | No ACS target case was supplied with Chimera's ordered failure-mode tags, fallback U, K requirements, and typed metadata/notes/warning contract. |
| CIRCUS | **UNRESOLVED** | The ACS report has a clear release-gate outcome, but no complete native Circus report lists for pipeline, dependencies, risks, and checks were supplied. Encode the actual CI report and verify FAIL precedence, check completeness, and provenance fields. |
| ZOO-MONSTER | **NOT_APPLICABLE** | No ACS preregistered robustness report with Monster's registered conditions, matched baseline, violation list, missing cells, and threshold intervals was identified. |
| WOODPECKER | **UNRESOLVED** | ACS includes ablations and negative controls, but no single case was shown to satisfy Woodpecker's frozen preregistration, proxy-leakage, preserved-condition, metric-direction, and exact-threshold requirements. Select one ablation and supply the complete source-linked record. |
| NIGHTINGALE / NIGHTENGALE | **NOT_APPLICABLE** | No ACS ALE/recursive effect-tree analysis was identified. The extension's formalized branch-control projection does not make it a general-purpose audit of all numerical research. |

The Zoo documentation states that the extension checks cover bounded decision stages, not full implementations: arbitrary JSON decoding/coercion, floating-point behavior, numerical ALE/bootstrap pipelines, and scientific adequacy remain outside the corresponding formalized scopes.

## 5. Standalone PEGASUS

**Disposition: UNRESOLVED for ACS.**

PEGASUS is a separately registered mathematical-hybrid audit procedure, not a seventh core animal. Its specification requires frozen source bytes, a versioned claim manifest, typed mathematical objects, explicit maps and invariants, declared dependencies, required root claims, and a closed checker registry. It rejects circular support and propagates failed or unresolved premises.

PEGASUS's own specification reports a bounded positive control for the standard finite action (C_4 \times C_2), and explicitly says that this does not validate its speculative source construction. The specification also says no independent review, empirical test, external custody, or Lean kernel check has yet been recorded for PEGASUS itself.

For ACS, PEGASUS is relevant to claims that bridge geometric, algebraic, spectral, or physical structures. The current ACS audit did not freeze one such claim as a PEGASUS root with all objects, maps, preserved structures, and dependency edges. Therefore no ACS PEGASUS PASS or FAIL is justified.

**Required next evidence:** select one consequential ACS bridge claim; freeze its exact statement and source; specify domain/codomain objects and maps; list preserved structures and all dependencies; provide a finite witness or replayable proof; choose the root and checker before scoring. Keep physical interpretation separate from the algebraic construction.

Source: [PEGASUS specification](https://github.com/enuminous/Pegasus/blob/41d57615f16c43ea8858e35cd1250d44c3c7df97/SPEC.md).

## 6. HUMMINGBIRD lookup

**Disposition: UNRESOLVED — contract not located.**

The prior Zoo accounting records a previously named HUMMINGBIRD, but the exact repository/contract was not located by the recorded exact-repository lookup and scoped search. No operation, inputs, or verdict criteria are invented here. This entry remains in the accounting ledger solely to preserve the unresolved historical name. It is not a 54th or 47th canonical core animal.

## 7. Zoo implementation and current CI status

The Zoo's own README describes the 46 core modules as **selected operational kernels and contracts**, not complete translations of all upstream Python pipelines. It specifically says 17 rank animals aggregate supplied feature columns and that feature extraction/model training remain unported. Several other animals similarly rely on caller-supplied graph metrics, centroids, baselines, invariants, or other measurements.

The five extensions add bounded decision-stage formalizations and source-generated finite certificates. The published coverage documentation explicitly excludes important parts of the full implementations, including arbitrary JSON/coercion, floating-point behavior, empirical adequacy, and numerical pipelines.

The latest inspected Zoo workflow is [run 49364957977](https://github.com/enuminous/Monolithic-Zoo-Lean4/actions/runs/49364957977), on commit `1bc8e595a4ae5a9e57a29ccd199309143b920865`, dated 14 December 2026. The following steps succeeded: Lean build, strict project axiom audit, axiom-audit rejection tests, extension decision certificates, structured-report certificates, and exact-threshold arithmetic certificates. The run then **failed at “Check static provenance and bundle integrity”**; the alternative limiter, finite reference regressions, module roster, and final verification record steps were skipped. Consequently, the Zoo repository itself did not have a fully green latest run at the time of this audit.

This Zoo-infrastructure failure is not an ACS scientific FAIL. It is a limitation on claiming a fresh complete Zoo verification run for this record. The earlier Zoo build-status document records a successful 15 October run, but that historical run does not supersede the 14 December failure.

## 8. ACS findings carried forward from the repository audit

The following are the target-specific findings already established in [MZ-ACS-2026-12-17](../audits/2026-12-17-monolithic-zoo-audit.md); this roster record does not silently convert them into animal verdicts:

1. The audited ACS snapshot is `76c744d94ceaad6e840b38ed6bcb2b069982bd58`.
2. Ten files mismatch the frozen 24 September publication manifest.
3. The publication workflow fails its integrity gate; the science driver is blocked, canonical pytest is skipped, and manuscript builds are skipped.
4. The separate documentary-site workflow succeeds; this does not repair publication integrity.
5. Historical September evidence records 58/58 scoped scientific checks, 46 canonical tests, and 35/35 manuscript builds. These are historical results, not fresh checks of the December snapshot.
6. The scalar-action identifiability analysis is a promising scoped mathematical result; the condensate carrier interpretation remains conditional; prime/zero computations do not establish RH or a natural Hilbert–Pólya operator.

The ten manifest mismatches and their detailed evidence remain in the linked primary audit. This report does not duplicate or alter that finding.

## 9. Prioritized completion plan

1. **Resolve target integrity first.** Preserve the September manifest; trace all ten mismatches; create a dated successor publication manifest; rerun integrity, science, tests, and builds. Do not claim animal-level publication assurance while the target's own integrity gate blocks execution.
2. **Run the applicable native cases.** Start with the unresolved governance/release animals: TORTOISE, CAT, BAT, HEDGEHOG, TURTLE, MAGPIE, BEAVER, WEASEL, SALMON, MOLE, PHOENIX, COBRA, WHALE, RHINO, AXOLOTL. Freeze each animal's actual adapter and acceptance contract before evaluating.
3. **Use native report formats.** Encode the actual ACS publication workflow report for CIRCUS; choose a preregistered, matched ablation for WOODPECKER; do not translate prose into invented measurements.
4. **Choose one PEGASUS root claim.** Prefer one consequential mathematical bridge with explicit maps and a finite witness, not a broad claim such as “ACS is unified.”
5. **Preserve all NOT_APPLICABLE decisions.** Reopen them only if target evidence supplies the animal's actual input domain. Do not force every animal onto every repository.
6. **Rerun Zoo infrastructure.** Repair the 14 December static provenance/bundle-integrity failure and obtain a new complete green run before describing the Zoo framework as currently verified end-to-end.

## 10. Final disposition

**ACS: CONDITIONAL RESEARCH ACCEPTANCE. Full animal-by-animal Zoo certification: UNRESOLVED.**

This record accounts for every canonical core animal and separately listed extension/standalone name. It does not claim 53 executed experiments. The current evidence supports a selective, staged follow-up: first restore ACS publication integrity; then execute the 15 potentially relevant core animal cases and the two potentially relevant formalized extensions; then apply PEGASUS to one frozen mathematical bridge claim. The remaining operations are not applicable on the current target evidence, not passed.

The controlling technical disposition remains: **publication integrity FAIL; independent assurance withheld pending remediation and fresh full execution.**
