# Structural Research-Program Review — ACS Framework

**Prepared for:** Bradley Wallace  
**Prepared by:** Monolithic LLC  
**Date:** 17 December 2026  
**Target:** [tensorrent/ACS-Framework](https://github.com/tensorrent/ACS-Framework)  
**Reviewed snapshot:** `main` at `76c744d94ceaad6e840b38ed6bcb2b069982bd58`  
**Review type:** Documentary and repository-architecture assessment; not a new mathematical proof review, experiment replay, or certification.

## Executive assessment

ACS contains substantial research activity and unusually visible preservation of corrections, negative results, historical records, and verification limits. The current repository already has many of the components needed for a coherent research program: a 35-manuscript canonical publication inventory, two current consolidations, dated amendments, a claim-to-code manifest, glossary, elimination ledger, evidence indexes, reproducibility instructions, code, Lean checks, and a documentary website.

The central structural problem is not that these components are absent. It is that **the reader is still required to assemble the program's hierarchy and current state from several overlapping navigation systems**.

The paper catalog offers useful thematic routes, while the documentation index routes by research question, the manifest organizes claims by paper and tier, the elimination ledger organizes kill targets, and the website presents a separate documentary interface. These are individually useful, but the repository does not yet make one authoritative, maintained path through them that answers, for every important claim:

1. What is the exact current claim?
2. Where is its canonical statement?
3. What assumptions and definitions does it depend on?
4. What earlier formulation did it replace?
5. What evidence supports it, and at what verification tier?
6. What has been falsified, withdrawn, or left unresolved?
7. What is the next decisive test?

This creates avoidable cognitive and editorial load. A technically interested reader can find papers and evidence, but cannot always tell quickly which item is foundational, which is a companion exploration, which is a historical process record, which is a current result, and which is a proposed interpretation.

**Recommendation:** do not begin by rewriting the manuscripts or collapsing the research into one grand narrative. Build a small, explicit research-program architecture above the existing corpus. Preserve the papers and evidence; improve the relationships, status vocabulary, and reading order between them.

## 1. What is already working

The following are strengths visible in the reviewed repository snapshot:

- **Canonical publication boundary:** the paper catalog identifies 35 canonical manuscripts, each with authoritative LaTeX and a PDF.
- **Dated amendment practice:** 33 earlier manuscripts have dated amendments, and the catalog tells readers to consult the publication record before relying on historical claims.
- **Current synthesis:** two current consolidation papers address scalar-action identifiability and condensate binding/particle-identification limits.
- **Research-question navigation:** the documentation index groups material into actions/condensates/particle identification; primes/zeta zeros/topology/observation; and historical claims/falsifications/editorial work.
- **Explicit falsification culture:** the elimination ledger preserves killed, split, survived, blocked, and queued claims, including methodological caveats where an old run is not rerunnable from committed artifacts.
- **Verification boundaries:** the reproduction guide distinguishes portable CI checks from optional research suites and warns that build success, numerical fit, and exact-root checks do not prove physical interpretation or replace incomplete source replays.
- **Formalization boundary:** selected Lean checks are separately identified rather than presented as a proof of the entire physical framework.

These should be retained. In particular, the dated amendment and elimination records are valuable scientific memory; they should not be flattened into a new summary that hides their chronology.

## 2. The structural problems to solve

### 2.1 No single program-level map

There are several entry points, but no single program map that explains the relationship between the major research threads. The paper catalog's four reading routes are useful, but they are navigation groupings rather than an explicit dependency architecture.

**Risk:** a new reader may mistake proximity in a catalog or a shared vocabulary for a demonstrated mathematical dependency.

**Change:** create one program map that distinguishes:
- foundational definitions and formal structures;
- primary derivations;
- companion or exploratory models;
- computational instruments and experiments;
- current consolidated findings;
- interpretations and physical identification claims;
- open conjectures and research queues.

For each connection, label it as one of: *proved dependency*, *definition*, *motivating analogy*, *shared method*, *empirical association*, or *open proposed bridge*. Do not use an undifferentiated arrow.

### 2.2 Canonical papers, supporting documents, and historical records are easy to conflate

The 35-paper catalog is an explicit canonical inventory. The documentation index also identifies supporting material outside that inventory, including the Yang–Mills comparison methodology document. Historical corpus maps and older indexes remain available for citation continuity, with warnings that their counts and status summaries predate the current publication.

**Risk:** readers may treat every linked document as having the same publication status, or use a historical status table as though it were current.

**Change:** label every document in the program index with a stable document class:
- `CANONICAL-PAPER`
- `SUPPORTING-NOTE`
- `METHOD / PROTOCOL`
- `EXPERIMENT / DATA`
- `FORMAL-CHECK`
- `HISTORICAL-RECORD`
- `EDITORIAL / NAVIGATION`

Add currentness metadata: current, amended, superseded, withdrawn, archived, or unresolved. The canonical inventory should remain a clearly delimited set.

### 2.3 Claim status is distributed across multiple systems

The repository uses a four-tier verification hierarchy (T1–T4) in the manifest, status tags in the elimination ledger, dated amendments, evidence receipts, and workflow results. These systems answer different questions, but their relationship is not sufficiently explicit at the program level.

A claim can be mathematically proved under assumptions, numerically supported, machine-checked as an implementation property, historically reported, or explicitly falsified. These are not interchangeable dimensions. A single tier label can obscure whether the claim's *derivation*, *implementation*, *data*, or *physical interpretation* is what has actually been checked.

**Change:** use a two-axis claim status model:
- **Epistemic disposition:** established under stated assumptions / supported numerically / conjectural / unresolved / contradicted / withdrawn.
- **Evidence mode:** paper proof / kernel-checked proof / reproducible computation / preserved historical output / external empirical evidence / argument only.

Keep the existing T1–T4 labels as legacy metadata during migration. Do not silently remap them. Add the scope of each check and the exact object checked.

### 2.4 The claim-to-code manifest is not yet a reader-facing claim registry

The manifest is extensive and valuable, but it is organized as a large bundle and paper-oriented inventory. The elimination ledger separately ranks kill targets. Neither alone gives a compact, stable, claim-by-claim view of current status, provenance, dependencies, and next decisive test.

**Change:** add a machine-readable claim registry, one row per load-bearing claim, with:
- stable claim ID;
- exact current statement and formal source location;
- claim class (definition, lemma, theorem, model result, empirical claim, interpretation, conjecture);
- assumptions and domain;
- upstream definitions and dependency claim IDs;
- canonical paper and amendment identifier;
- source code/data and immutable commit;
- command, environment, and input hashes;
- evidence receipt and artifact hashes;
- epistemic disposition and evidence mode;
- known counterexamples, falsifications, and limitations;
- supersedes/superseded-by/withdrawn-by links;
- next decisive test and its owner/status.

A claim registry should point to evidence, not duplicate whole derivations or replace the manuscripts.

### 2.5 Research sequence and dependency order are not explicit enough

The current reading routes group by topic. The repository would benefit from a sequence that distinguishes what a reader must understand first from what can be read independently.

**Change:** provide three short reading paths:
1. **Orientation (30 minutes):** what ACS is, what it is not, the current research questions, and the current limits.
2. **Technical entry (2–3 hours):** definitions, primary derivations, current consolidations, and the key evidence indexes.
3. **Audit/reproduction path:** claim registry, amendments, receipts, code, environment, formal checks, and elimination ledger.

For each path, specify prerequisites and what the reader should be able to verify at the end.

### 2.6 The current release state and the research-program state need separate dashboards

The publication workflow is a release-integrity and reproducibility mechanism. A green documentary-site workflow is not equivalent to a green scientific publication workflow. Likewise, a publication gate failure does not by itself refute a mathematical claim.

The separate Monolithic audit records ten manifest mismatches in the reviewed 16 December snapshot; the integrity gate failed before the science driver, canonical test suite, and manuscript rebuild could execute. The historical September baseline reports 58/58 scoped checks, 46 canonical tests, and 35/35 builds, but those historical results do not verify the changed December snapshot.

**Change:** maintain two distinct top-level status panels:
- **Publication/release health:** manifest integrity, receipt integrity, tests, scientific driver, manuscript builds, visual review, site deployment.
- **Research-claim health:** current load-bearing claims, their evidence tiers, unresolved dependencies, counterexamples, and next tests.

Never let one panel imply the status of the other.

## 3. Proposed target architecture

The following is a proposed organization for navigation and metadata. It does not require moving or renaming the existing corpus.

```text
ACS Framework
|
+-- 00_START_HERE
|   +-- What ACS claims / does not claim
|   +-- Research-program map
|   +-- Current status dashboard
|   +-- Reading paths
|
+-- 01_FOUNDATIONS
|   +-- Definitions and mathematical objects
|   +-- Foundational derivations
|   +-- Assumptions and domain restrictions
|
+-- 02_RESEARCH_THREADS
|   +-- Gauge structure and matter
|   +-- Spectral / primes / zeros
|   +-- Form-function / geometry
|   +-- Condensates / carriers / identification
|   +-- AI stack / engineering
|
+-- 03_CLAIM_REGISTRY
|   +-- claims.csv or claims.json
|   +-- dependency graph
|   +-- status and supersession index
|
+-- 04_EVIDENCE
|   +-- experiments and datasets
|   +-- reproducibility receipts
|   +-- Lean/kernel checks
|   +-- negative controls and counterexamples
|
+-- 05_PUBLICATION
|   +-- canonical paper catalog
|   +-- amendments
|   +-- release manifests
|   +-- build and visual-review reports
|
+-- 06_RESEARCH_QUEUE
|   +-- decisive next tests
|   +-- blocked prerequisites
|   +-- kill targets
|
+-- 07_ARCHIVE
    +-- historical corpus maps
    +-- process records
    +-- superseded documents
    +-- preserved raw evidence
```

This is a logical architecture. Existing paths can remain unchanged; the new start page and registry can link to them.

## 4. Recommended document roles

| Artifact | Primary job | Should not be asked to do |
|---|---|---|
| Start-here page | Explain the program and reading order | Prove claims |
| Research-program map | Show threads and typed dependencies | Imply unproved unification |
| Paper catalog | Identify canonical manuscripts and versions | Serve as the only claim-status system |
| Claim registry | State claims, assumptions, dependencies, status, evidence | Replace detailed proofs |
| Evidence index | Locate data, code, receipts, and reproduction commands | Convert output into interpretation |
| Elimination ledger | Preserve falsification targets and outcomes | Function as the only current status dashboard |
| Amendment index | Show what changed and which prior claim it qualifies | Require readers to diff dozens of papers manually |
| Release dashboard | Report current publication gate state | Assert scientific truth |
| Historical archive | Preserve provenance and chronology | Present stale counts as current |

## 5. A practical claim-to-evidence record

Use one consistent compact record for every load-bearing claim. Example schema (illustrative only; no ACS claim is being assigned a new status here):

| Field | Example content |
|---|---|
| Claim ID | ACS-CLAIM-0001 |
| Statement | Exact proposition, copied from its authoritative source |
| Type | Theorem / numerical result / model / physical interpretation / conjecture |
| Assumptions | Explicit conditions and domain |
| Dependencies | Claim IDs and definitions required |
| Canonical source | Paper, section, equation, version |
| Implementation | Source path and immutable commit |
| Evidence | Receipt, dataset, artifact hashes |
| Verification | Method, environment, command, scope |
| Disposition | Established / supported / conjectural / unresolved / contradicted / withdrawn |
| Limitations | Known counterexamples and excluded cases |
| History | Amendment and supersession links |
| Next test | One falsifiable, bounded action |

The first registry pass should cover only the load-bearing claims in the two current consolidations and the foundational papers. Do not attempt to index every sentence or every historical note before the schema has been tested.

## 6. Priority-ordered implementation plan

### P0 — Make the current state unambiguous

1. Resolve the ten publication-manifest mismatches through the dated successor-release process described in the technical audit. Preserve the September manifest as historical evidence.
2. Publish a one-page current-status dashboard distinguishing release health from research-claim status.
3. Add a prominent “current authoritative sources” notice to historical maps and indexes that remain useful for citation continuity.

**Exit condition:** a reader can identify the current release state and the current authoritative papers without interpreting stale counts.

### P1 — Give the program a navigable structure

4. Create the `00_START_HERE` page and typed research-program map.
5. Assign document classes and currentness labels to the canonical catalog and supporting documents.
6. Publish the three reading paths with explicit prerequisites.

**Exit condition:** a technically literate external reader can follow one research thread without guessing which documents are foundational, current, or historical.

### P2 — Make claims independently traceable

7. Define the claim-registry schema and populate a small pilot set of 10–15 load-bearing claims.
8. Link each pilot claim to assumptions, source location, dependencies, implementation, evidence, and next test.
9. Cross-link the elimination ledger and amendments by stable claim ID.

**Exit condition:** an independent reviewer can start from a claim and reach its supporting evidence and limitations without reconstructing the linkages manually.

### P3 — Consolidate the research workflow

10. Separate release gates from scientific-claim review gates in the dashboard.
11. Add a dependency-aware research queue: prerequisite, decisive test, expected output, stop condition, and status.
12. Require every new manuscript or experiment to register its claim IDs, evidence locations, and amendment/supersession effect before it is treated as part of the current program.

**Exit condition:** new work enters the existing architecture rather than creating another parallel index or status vocabulary.

## 7. What not to do

- Do not rewrite all 35 papers before the navigation and registry architecture exists.
- Do not delete or silently overwrite historical manuscripts, receipts, manifests, or failed experiments.
- Do not treat a shared vocabulary, visual similarity, or thematic adjacency as a proof of mathematical dependency.
- Do not promote numerical correlations, selected fits, or software tests into physical identification claims without the required bridge.
- Do not force every exploratory note into the canonical publication set.
- Do not collapse all statuses into a single PASS/FAIL label.
- Do not present a successful site build as a successful scientific release.
- Do not use the new architecture to conceal unresolved or falsified work; the preservation of those records is a strength.

## 8. Questions for the author

These are decisions for Bradley, not assumptions made by this review:

1. What is the smallest set of claims that constitutes the current core of ACS, as distinct from the full historical research corpus?
2. Which relationships between the foundational papers are actual derivations, and which are shared language, analogy, or research motivation?
3. Which current claims are intended as mathematical theorems, which are computational findings, and which are physical interpretations?
4. Which prior claims are definitively withdrawn, which are superseded, and which remain open?
5. What should an independent reviewer be able to reproduce in one working day?
6. Which single unresolved test would most change the overall research program if it succeeded or failed?

## 9. Scope and limitations of this report

This assessment is based on the repository documentation and indexes at the specified commit, including the root README, paper catalog, documentation index, claim-to-code manifest, elimination ledger, and reproduction guide, together with the separate 17 December Monolithic technical audit.

It is a structural review of how the research is organized and communicated. It does not establish that any particular mathematical claim is true or false, independently verify all 35 manuscripts, replay the archived experiments, or substitute for specialist peer review. The recommendations are proposed governance and navigation improvements, not claims that the author has accepted them.

## Final recommendation

ACS does not need another layer of prose explaining that the work is ambitious. It needs a **single, explicit architecture that makes the existing work legible**.

The highest-value next deliverable is a concise start-here page, a typed map of the research threads, and a pilot claim registry covering the two current consolidations and the foundational papers. Once those exist, the paper catalog, elimination ledger, evidence archive, and reproduction system can function as parts of one research program rather than as separate systems the reader must mentally reconcile.
