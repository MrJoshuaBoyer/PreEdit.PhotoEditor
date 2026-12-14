# PreEdit — Phase-Ordered, Dependency-Aware Implementation Plan

## 1. Document Information

| Field | Details |
|---|---|
| Project | PreEdit |
| Document Version | 1.0.0 |
| Reference Document | PreEdit PRD v1.0.0 |
| Product Owner | Joshua Boyer |
| Date | December 13, 2026 |
| Status | Pending Product Owner Approval |
| Initial Platform | Windows |
| Implementation Approach | Incremental, dependency-aware development |
| Development Model | AI-assisted software development |

---

## 2. Purpose

This implementation plan translates the PreEdit Product Requirements Document into an ordered sequence of development phases.

Each phase establishes capabilities required by subsequent phases while minimizing unnecessary complexity, technical uncertainty, and risk.

The implementation plan is designed to:

- Establish a reliable technical foundation.
- Resolve high-risk technical uncertainties early.
- Protect original photographic assets throughout development.
- Prevent dependent functionality from being built on unverified components.
- Maintain a functional and testable application throughout development.
- Establish measurable completion criteria.
- Support incremental AI-assisted implementation.
- Reduce unnecessary rework.
- Maintain traceability to the PRD.
- Provide a clear path toward production readiness.

This document defines implementation sequencing and dependencies. Detailed architecture, technology selection, and task decomposition shall be established during technical planning.

---

## 3. Implementation Principles

### 3.1 Dependency-First Development

A component shall not depend on another component whose required behavior has not been established and verified.

Dependencies must be explicitly identified before implementation begins.

### 3.2 Safety Before Functionality

Original-file protection, safe filesystem operations, and appropriate error handling shall be established before introducing functionality that processes or exports photographs.

### 3.3 Validate High-Risk Assumptions Early

Technically uncertain capabilities shall be investigated before substantial dependent functionality is developed.

Particular attention shall be given to:

- Canon CR2 decoding.
- RAW/JPEG asset pairing.
- Image-clarity measurement.
- Near-duplicate detection.
- Low-light photography analysis.
- Large-collection processing.
- Safe export operations.

### 3.4 Incremental Implementation

Each phase shall introduce a limited, coherent set of capabilities.

New functionality shall be implemented, tested, and documented before unrelated functionality is introduced.

### 3.5 Continuous Verification

Testing shall occur throughout implementation rather than being deferred until the final development phase.

### 3.6 Conservative Automation

Automated analysis shall favor preservation and human review when results are uncertain.

### 3.7 Technology-Neutral Planning

Technology selections shall be based on validated technical requirements rather than assumed preferences.

### 3.8 Controlled Scope

Future enhancements shall not delay completion of the initial production release unless they become necessary to satisfy essential product requirements.

---

## 4. Phase Overview

| Phase | Name | Primary Deliverable | Dependencies |
|---|---|---|---|
| 00 | Project Initialization | Documented project foundation | None |
| 01 | Technical Feasibility | Validated technical approach | 00 |
| 02 | Safety and Core Foundations | Safe filesystem and application foundations | 01 |
| 03 | Image Discovery and Asset Management | Reliable photographic asset inventory | 02 |
| 04 | Image Analysis Engine | Validated technical clarity measurements | 03 |
| 05 | Duplicate and Similarity Engine | Duplicate identification and grouping | 03, 04 |
| 06 | Recommendation and Selection Engine | Reliable recommendation and user decision state | 04, 05 |
| 07 | Graphical Review Interface | Functional photography review workspace | 03, 04, 05, 06 |
| 08 | Safe Export Engine | Verified copy-only export workflow | 02, 03, 06 |
| 09 | End-to-End Workflow Integration | Complete usable application | 07, 08 |
| 10 | Persistence and Configuration | Saved settings and session management | 06, 09 |
| 11 | Performance and Reliability | Scalable, resilient application | 09, 10 |
| 12 | Accuracy Calibration and User Validation | Validated real-world recommendations | 11 |
| 13 | Production Readiness | Installable initial production release | 12 |
| 14 | Future Enhancements | Separately approved improvements | 13 |

Testing, documentation, security review, and requirements traceability are continuous activities across all phases.

---

## 5. Dependency Map

```mermaid
flowchart TD
    P00["00 - Project Initialization"]
    P01["01 - Technical Feasibility"]
    P02["02 - Safety and Core Foundations"]
    P03["03 - Image Discovery and Asset Management"]
    P04["04 - Image Analysis Engine"]
    P05["05 - Duplicate and Similarity Engine"]
    P06["06 - Recommendation and Selection Engine"]
    P07["07 - Graphical Review Interface"]
    P08["08 - Safe Export Engine"]
    P09["09 - End-to-End Integration"]
    P10["10 - Persistence and Configuration"]
    P11["11 - Performance and Reliability"]
    P12["12 - Accuracy Calibration and User Validation"]
    P13["13 - Production Readiness"]
    P14["14 - Future Enhancements"]

    P00 --> P01
    P01 --> P02
    P02 --> P03
    P03 --> P04
    P03 --> P05
    P04 --> P05
    P04 --> P06
    P05 --> P06
    P03 --> P07
    P04 --> P07
    P05 --> P07
    P06 --> P07
    P02 --> P08
    P03 --> P08
    P06 --> P08
    P07 --> P09
    P08 --> P09
    P06 --> P10
    P09 --> P10
    P09 --> P11
    P10 --> P11
    P11 --> P12
    P12 --> P13
    P13 --> P14
```

The dependency map represents required capability relationships rather than mandatory calendar scheduling.

Independent components may be developed concurrently when their prerequisite contracts are stable and verified.

For the initial development effort, sequential implementation is preferred where it reduces complexity and improves understanding.

---

# Phase 00 — Project Initialization

## 00.1 Objective

Establish the project environment, documentation, development standards, and requirements baseline before implementing application functionality.

## 00.2 Dependencies

None.

## 00.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 00-01 | Review and approve the PRD. | None |
| 00-02 | Review and approve the implementation plan. | 00-01 |
| 00-03 | Establish the development workflow. | 00-02 |
| 00-04 | Identify development hardware and Windows environment. | None |
| 00-05 | Establish the project repository. | 00-03 |
| 00-06 | Establish source-control conventions. | 00-05 |
| 00-07 | Establish project documentation structure. | 00-05 |
| 00-08 | Establish repository exclusions for photographs, caches, secrets, and generated files. | 00-05 |
| 00-09 | Establish an initial requirements traceability register. | 00-01, 00-07 |
| 00-10 | Establish testing and verification conventions. | 00-03 |
| 00-11 | Prepare an authorized, isolated photography test dataset. | 00-08 |
| 00-12 | Establish defect tracking and requirement-change procedures. | 00-07 |

## 00.4 Deliverables

- Approved PRD.
- Approved implementation plan.
- Initialized project repository.
- Development workflow documentation.
- Development environment inventory.
- Repository exclusion rules.
- Requirements traceability register.
- Initial test dataset.
- Testing conventions.
- Defect and change-management procedures.

## 00.5 PRD Alignment

- NFR-047 through NFR-052.
- NFR-026.
- NFR-056.
- PRD Sections 15.4, 21, 22, and 23.

## 00.6 Phase Gate

Phase 00 is complete when:

- The product owner approves the requirements and implementation plan.
- The development workflow is established.
- The project repository is operational.
- Private photographs are excluded from source control.
- Development hardware is documented.
- An isolated test dataset is available.
- Project documentation and testing conventions are established.

## 00.7 Restrictions

Do not begin production application implementation before the project foundation is established.

---

# Phase 01 — Technical Feasibility and Architecture

## 01.1 Objective

Resolve major technical uncertainties and establish an evidence-based architecture before implementing dependent production components.

## 01.2 Dependencies

Phase 00.

## 01.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 01-01 | Evaluate candidate programming languages and desktop frameworks. | Phase 00 |
| 01-02 | Evaluate image-decoding libraries. | 01-01 |
| 01-03 | Validate representative JPEG decoding. | 01-02 |
| 01-04 | Validate Canon EOS Rebel T7 CR2 decoding. | 01-02 |
| 01-05 | Evaluate RAW embedded previews and full decoding approaches. | 01-04 |
| 01-06 | Evaluate image metadata and orientation handling. | 01-03, 01-04 |
| 01-07 | Prototype candidate clarity-analysis methods. | 01-03 |
| 01-08 | Evaluate clarity behavior on noisy, dark, and intentionally blurred photographs. | 01-07 |
| 01-09 | Prototype exact duplicate identification. | Phase 00 |
| 01-10 | Prototype near-duplicate similarity measurements. | 01-03 |
| 01-11 | Evaluate RAW/JPEG pairing evidence and ambiguity handling. | 01-06 |
| 01-12 | Evaluate background-processing and memory-management approaches. | 01-03, 01-04 |
| 01-13 | Evaluate local persistence options. | 01-01 |
| 01-14 | Review candidate dependencies for security, compatibility, maintenance, and licensing. | 01-01 through 01-13 |
| 01-15 | Establish preliminary performance benchmarks. | 01-07, 01-10, 01-12 |
| 01-16 | Produce the application architecture. | 01-01 through 01-15 |
| 01-17 | Define component boundaries and interface contracts. | 01-16 |
| 01-18 | Produce the initial technical test plan. | 01-16, 01-17 |
| 01-19 | Obtain approval for consequential technical decisions. | 01-16 through 01-18 |

## 01.4 Deliverables

- Technical feasibility report.
- Technology-selection rationale.
- JPEG and CR2 decoding proof of concept.
- Preliminary clarity-analysis results.
- Preliminary similarity-analysis results.
- RAW/JPEG pairing strategy.
- Dependency and licensing review.
- Preliminary performance measurements.
- Architecture document.
- Component interface contracts.
- Technical test plan.
- Documented technical decisions.

## 01.5 PRD Alignment

- FR-013 through FR-049.
- NFR-011 through NFR-019.
- NFR-043 through NFR-052.
- NFR-058.
- PRD Sections 11, 16, and 21.

## 01.6 Phase Gate

Phase 01 is complete when:

- Representative JPEG files can be decoded.
- Representative Canon CR2 files can be decoded or a viable supported decoding approach is demonstrated.
- Candidate clarity measurements distinguish representative sharp and blurry photographs sufficiently to justify further development.
- Major analysis limitations are documented.
- Exact duplicate detection is demonstrated.
- Near-duplicate detection has a viable technical approach.
- RAW/JPEG pairing has a documented strategy.
- Architecture and component boundaries are established.
- Required dependencies have been evaluated.
- Consequential technical decisions have been approved.

## 01.7 Failure Handling

If a critical capability cannot be demonstrated:

1. Document the limitation.
2. Evaluate alternative approaches.
3. Determine affected requirements.
4. Revise technical planning if necessary.
5. Obtain approval before materially changing product scope.

Do not conceal unresolved technical limitations by proceeding with dependent functionality.

## 01.8 Restrictions

Feasibility prototypes are experimental.

They shall not automatically become production components without appropriate review, testing, and architectural alignment.

---

# Phase 02 — Safety and Core Application Foundations

## 02.1 Objective

Establish reusable application foundations that enforce original-file protection, safe filesystem behavior, error handling, and testability.

## 02.2 Dependencies

Phase 01.

## 02.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 02-01 | Establish the application project structure. | Phase 01 |
| 02-02 | Establish dependency management and reproducible setup. | 02-01 |
| 02-03 | Establish automated testing infrastructure. | 02-01 |
| 02-04 | Define shared application data contracts. | 02-01 |
| 02-05 | Implement read-only source-file access boundaries. | 02-04 |
| 02-06 | Implement filesystem path normalization and validation. | 02-05 |
| 02-07 | Implement safe handling of filesystem links and junctions. | 02-06 |
| 02-08 | Establish separate application-generated data locations. | 02-06 |
| 02-09 | Implement shared error and warning structures. | 02-04 |
| 02-10 | Implement privacy-conscious diagnostic logging. | 02-09 |
| 02-11 | Implement shared operation status and cancellation contracts. | 02-04 |
| 02-12 | Implement configuration validation foundations. | 02-04 |
| 02-13 | Implement safe test-fixture management. | 02-03 |
| 02-14 | Implement original-file integrity verification tests. | 02-05, 02-13 |
| 02-15 | Establish safe destination-write boundaries for future export operations. | 02-06, 02-07 |
| 02-16 | Test source-file protection and filesystem safety. | 02-05 through 02-15 |

## 02.4 Deliverables

- Core application structure.
- Reproducible development setup.
- Automated testing infrastructure.
- Shared data contracts.
- Source-file protection mechanisms.
- Safe path-handling utilities.
- Separate application-data storage.
- Error and warning infrastructure.
- Privacy-conscious logging.
- Cancellation contracts.
- Configuration-validation foundations.
- Original-file integrity tests.

## 02.5 PRD Alignment

- FR-006 through FR-012.
- FR-072, FR-073, FR-098.
- NFR-001 through NFR-010.
- NFR-024 through NFR-027.
- NFR-028 through NFR-033.
- NFR-043 through NFR-058.

## 02.6 Phase Gate

Phase 02 is complete when:

- Source-file operations are constrained to approved read-only behavior.
- Application-generated data is stored separately.
- Unsafe paths are rejected.
- Filesystem links cannot bypass source-file protection.
- Errors can be reported consistently.
- Cancellation contracts are available.
- Automated original-file integrity tests pass.
- Development setup is reproducible.

## 02.7 Restrictions

No component shall introduce direct source-file modification, movement, or deletion capabilities.

---

# Phase 03 — Image Discovery and Photographic Asset Management

## 03.1 Objective

Create a reliable inventory of photographic assets and associated image files.

## 03.2 Dependencies

Phase 02.

## 03.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 03-01 | Implement source-directory validation. | Phase 02 |
| 03-02 | Implement supported-file discovery. | 03-01 |
| 03-03 | Implement optional subdirectory traversal. | 03-02 |
| 03-04 | Implement traversal exclusions and loop prevention. | 03-03 |
| 03-05 | Implement image-format validation. | 03-02 |
| 03-06 | Implement JPEG decoding. | 03-05 |
| 03-07 | Implement image metadata extraction. | 03-06 |
| 03-08 | Implement orientation normalization. | 03-07 |
| 03-09 | Implement photographic asset and file records. | 03-05 |
| 03-10 | Implement stable asset and file identification. | 03-09 |
| 03-11 | Implement CR2 decoding using the validated technical approach. | 03-05 |
| 03-12 | Extend metadata handling to RAW files. | 03-07, 03-11 |
| 03-13 | Implement RAW/JPEG pairing. | 03-10, 03-12 |
| 03-14 | Implement ambiguous-pairing handling. | 03-13 |
| 03-15 | Implement RAW-only and JPEG-only asset handling. | 03-13 |
| 03-16 | Implement source-file change detection. | 03-10 |
| 03-17 | Implement bounded image-preview generation. | 03-06, 03-08, 03-11 |
| 03-18 | Implement collection inventory summaries. | 03-09, 03-15 |
| 03-19 | Test malformed files, unsupported formats, missing metadata, and inaccessible paths. | 03-01 through 03-18 |
| 03-20 | Verify original-file integrity after discovery and decoding. | 03-19 |

## 03.4 Internal Checkpoints

### Checkpoint A — JPEG Inventory

Tasks 03-01 through 03-10 establish a working JPEG-based inventory.

### Checkpoint B — RAW Asset Support

Tasks 03-11 through 03-15 extend the inventory to the intended RAW/JPEG workflow.

### Checkpoint C — Complete Asset Inventory

Remaining tasks establish previews, source-file validation, error handling, and collection summaries.

## 03.5 Deliverables

- Supported-image discovery engine.
- JPEG and CR2 decoding components.
- Metadata and orientation handling.
- Photographic asset model.
- RAW/JPEG pairing.
- Ambiguous-pairing handling.
- Image-preview generation.
- Collection summaries.
- Source-file change detection.
- Discovery and decoding tests.

## 03.6 PRD Alignment

- FR-001 through FR-022.
- FR-061 through FR-063.
- FR-070.
- NFR-011, NFR-012, NFR-014.
- NFR-028 through NFR-033.
- NFR-053, NFR-054, NFR-057.

## 03.7 Phase Gate

Phase 03 is complete when:

- Supported photographs are discovered correctly.
- Representative JPEG and CR2 files can be decoded.
- Orientation is handled correctly.
- Unambiguous RAW/JPEG pairs form one logical photographic asset.
- Ambiguous pairs are identified.
- Unpaired photographs remain accessible.
- Corrupted or unsupported files do not unnecessarily terminate discovery.
- Source-file changes can be detected.
- Original-file integrity tests pass.

---

# Phase 04 — Image Analysis Engine

## 04.1 Objective

Implement reliable technical image-clarity measurements and establish a consistent analysis-result contract.

## 04.2 Dependencies

Phase 03.

## 04.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 04-01 | Define image-analysis input and output contracts. | Phase 03 |
| 04-02 | Implement consistent image preparation for analysis. | 04-01 |
| 04-03 | Implement resolution and scale handling. | 04-02 |
| 04-04 | Implement the validated baseline sharpness-analysis method. | 04-03 |
| 04-05 | Implement probable blur measurements. | 04-04 |
| 04-06 | Implement practical noise-aware analysis improvements. | 04-04 |
| 04-07 | Implement a consistent RAW/JPEG analysis strategy. | 04-02, 04-04 |
| 04-08 | Implement understandable clarity-score presentation. | 04-04 through 04-07 |
| 04-09 | Implement uncertain and unscored analysis states. | 04-08 |
| 04-10 | Implement analysis explanations and limitations. | 04-08, 04-09 |
| 04-11 | Implement analysis-version tracking. | 04-01 |
| 04-12 | Implement configurable analysis parameters. | 04-04 |
| 04-13 | Implement batch processing with bounded memory. | 04-04 through 04-12 |
| 04-14 | Implement progress reporting and safe cancellation. | 04-13 |
| 04-15 | Test representative sharp, blurry, noisy, dark, and intentionally blurred photographs. | 04-04 through 04-14 |
| 04-16 | Document known analysis limitations. | 04-15 |
| 04-17 | Verify original-file integrity after analysis. | 04-15 |

## 04.4 Deliverables

- Image-analysis engine.
- Technical clarity measurements.
- Probable blur indicators.
- RAW/JPEG analysis consistency.
- Noise-aware analysis improvements.
- Configurable analysis parameters.
- Uncertain and unscored states.
- Analysis explanations.
- Analysis-version tracking.
- Batch-processing capability.
- Analysis test results.

## 04.5 PRD Alignment

- FR-024 through FR-031.
- FR-034 through FR-036.
- FR-055.
- FR-071, FR-072.
- FR-093, FR-096, FR-098.
- NFR-011 through NFR-019.
- NFR-031, NFR-032, NFR-034.

## 04.6 Phase Gate

Phase 04 is complete when:

- Supported photographic assets can be analyzed.
- Clarity measurements are produced consistently.
- Unreliable analysis results are explicitly identified.
- Analysis failures do not become suggested exclusions.
- Relevant settings can be validated and applied.
- Batch processing supports progress and cancellation.
- Representative test results demonstrate sufficient technical usefulness.
- Known limitations are documented.
- Original-file integrity tests pass.

## 04.7 Restrictions

Do not treat a clarity score as a final photographic selection.

Recommendation policy is implemented separately in Phase 06.

---

# Phase 05 — Duplicate and Similarity Engine

## 05.1 Objective

Identify exact duplicates, detect near-duplicate photographs, and establish reliable similarity groups.

## 05.2 Dependencies

- Phase 03 for photographic asset management.
- Phase 04 for technical quality measurements used in ranking.

Exact duplicate detection may begin once Phase 03 contracts are verified.

Quality-based similarity-group ranking requires Phase 04.

## 05.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 05-01 | Define duplicate and similarity result contracts. | Phase 03 |
| 05-02 | Implement exact file-content fingerprinting. | 05-01 |
| 05-03 | Implement exact duplicate identification. | 05-02 |
| 05-04 | Distinguish duplicate files from associated RAW/JPEG representations. | 05-03 |
| 05-05 | Implement validated visual similarity measurements. | 05-01 |
| 05-06 | Implement configurable similarity sensitivity. | 05-05 |
| 05-07 | Implement efficient candidate comparison strategies. | 05-05 |
| 05-08 | Implement near-duplicate grouping. | 05-06, 05-07 |
| 05-09 | Prevent uncontrolled transitive grouping. | 05-08 |
| 05-10 | Implement ambiguous similarity handling. | 05-08 |
| 05-11 | Implement quality-based group ranking. | 05-08, Phase 04 |
| 05-12 | Implement stable handling of equal rankings. | 05-11 |
| 05-13 | Implement manual group-adjustment operations. | 05-08 |
| 05-14 | Test exact duplicates and distinct files with matching filenames. | 05-03 |
| 05-15 | Test burst sequences, repeated backgrounds, and related compositions. | 05-08 through 05-13 |
| 05-16 | Test RAW/JPEG relationships within duplicate analysis. | 05-04, 05-15 |
| 05-17 | Benchmark representative similarity-analysis workloads. | 05-07, 05-15 |
| 05-18 | Verify original-file integrity after duplicate analysis. | 05-14 through 05-17 |

## 05.4 Deliverables

- Exact duplicate detection.
- Visual similarity analysis.
- Configurable similarity sensitivity.
- Near-duplicate grouping.
- Quality-based group ranking.
- Manual group-adjustment capabilities.
- Ambiguous similarity handling.
- Similarity performance measurements.
- Duplicate and similarity tests.

## 05.5 PRD Alignment

- FR-037 through FR-049.
- FR-094.
- NFR-015.
- NFR-032.
- PRD Sections 11.5 and 11.6.

## 05.6 Phase Gate

Phase 05 is complete when:

- Exact duplicates are correctly identified in controlled tests.
- RAW/JPEG pairs are not incorrectly treated as redundant captures.
- Representative near-duplicate sequences can be grouped.
- Distinct but related photographs remain distinguishable within documented limitations.
- Similarity groups do not expand uncontrollably through weak relationships.
- Group rankings are available.
- Manual group corrections are supported.
- Original-file integrity tests pass.

## 05.7 Restrictions

Similarity grouping shall not delete, move, or automatically exclude photographs.

---

# Phase 06 — Recommendation and Selection Engine

## 06.1 Objective

Translate technical analysis results into conservative recommendations while maintaining independent user-approved selection state.

## 06.2 Dependencies

- Phase 04.
- Phase 05.

## 06.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 06-01 | Define recommendation categories and state transitions. | Phase 04 |
| 06-02 | Implement configurable clarity-based recommendation rules. | 06-01 |
| 06-03 | Implement exact duplicate recommendation rules. | 06-01, Phase 05 |
| 06-04 | Implement similarity-group recommendation rules. | 06-03 |
| 06-05 | Implement conservative uncertainty handling. | 06-02 through 06-04 |
| 06-06 | Implement recommendation explanations. | 06-05 |
| 06-07 | Implement independent user-approved selection state. | 06-01 |
| 06-08 | Implement individual recommendation overrides. | 06-07 |
| 06-09 | Implement bulk selection operations. | 06-07 |
| 06-10 | Implement multiple selections within similarity groups. | 06-07, Phase 05 |
| 06-11 | Implement recommendation recalculation. | 06-02 through 06-06 |
| 06-12 | Preserve manual decisions during recalculation. | 06-08, 06-11 |
| 06-13 | Implement manual selection undo behavior. | 06-08, 06-09 |
| 06-14 | Implement recommendation and selection summaries. | 06-06 through 06-13 |
| 06-15 | Test uncertain, failed, and unprocessed analysis states. | 06-05 |
| 06-16 | Test selection overrides and recalculation behavior. | 06-08 through 06-14 |
| 06-17 | Test conservative treatment of context-sensitive photographs. | 06-05, 06-15 |

## 06.4 Deliverables

- Recommendation engine.
- Recommendation explanations.
- Conservative decision policy.
- Independent selection-state management.
- Manual overrides.
- Bulk selection.
- Multiple group selections.
- Recommendation recalculation.
- Manual decision preservation.
- Selection undo behavior.
- Recommendation and selection tests.

## 06.5 PRD Alignment

- FR-050 through FR-058.
- FR-068, FR-070, FR-075, FR-076.
- FR-101.
- NFR-031, NFR-039.
- PRD Sections 11.7 and 15.2.

## 06.6 Phase Gate

Phase 06 is complete when:

- Automated recommendations are generated consistently.
- Uncertain photographs remain available for review.
- Analysis errors are not silently treated as exclusions.
- Automated recommendations remain separate from approved selections.
- Every recommendation can be overridden.
- Multiple photographs can be retained within a similarity group.
- Reanalysis preserves manual decisions.
- Selection-state tests pass.

## 06.7 Restrictions

No automated recommendation shall constitute authorization to export, modify, move, or delete a photograph.

---

# Phase 07 — Graphical Review Interface

## 07.1 Objective

Provide a responsive and understandable interface for discovering, analyzing, comparing, and selecting photographs.

## 07.2 Dependencies

- Phase 03.
- Phase 04.
- Phase 05.
- Phase 06.

Basic interface scaffolding may begin earlier using stable contracts or clearly identified mock data.

Production review functionality requires verified underlying components.

## 07.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 07-01 | Establish graphical application structure. | Approved architecture |
| 07-02 | Implement source-directory selection. | 07-01, Phase 03 |
| 07-03 | Implement collection summaries. | 07-02 |
| 07-04 | Implement analysis-settings controls. | 07-01, Phase 04 |
| 07-05 | Implement analysis initiation. | 07-03, 07-04 |
| 07-06 | Implement background-operation coordination. | 07-05 |
| 07-07 | Implement processing progress and cancellation controls. | 07-06 |
| 07-08 | Implement thumbnail-based review workspace. | 07-03 |
| 07-09 | Implement enlarged previews and focus inspection. | 07-08 |
| 07-10 | Implement recommendation indicators and explanations. | 07-08, Phase 06 |
| 07-11 | Implement recommendation filtering. | 07-10 |
| 07-12 | Implement sorting controls. | 07-08 |
| 07-13 | Implement individual and bulk selection controls. | 07-10, Phase 06 |
| 07-14 | Implement similarity-group navigation. | 07-08, Phase 05 |
| 07-15 | Implement side-by-side photograph comparison. | 07-09, 07-14 |
| 07-16 | Implement manual group-adjustment controls. | 07-14 |
| 07-17 | Implement selection undo controls. | 07-13 |
| 07-18 | Implement keyboard navigation and shortcuts. | 07-08 through 07-17 |
| 07-19 | Implement accessible status indicators. | 07-10 |
| 07-20 | Implement actionable error presentation. | 07-02 through 07-19 |
| 07-21 | Implement unsaved-decision warnings. | 07-13 |
| 07-22 | Test responsiveness and Windows display scaling. | 07-01 through 07-21 |
| 07-23 | Conduct initial product-owner usability review. | 07-22 |

## 07.4 Deliverables

- Functional graphical desktop interface.
- Source selection.
- Analysis configuration.
- Processing progress and cancellation.
- Thumbnail workspace.
- Enlarged previews.
- Recommendation filtering and sorting.
- Manual selection controls.
- Similarity comparison workspace.
- Keyboard shortcuts.
- Accessible status communication.
- Error presentation.
- Initial usability feedback.

## 07.5 PRD Alignment

- FR-001.
- FR-055.
- FR-060 through FR-077.
- FR-093 through FR-098.
- FR-102.
- NFR-013, NFR-016, NFR-017.
- NFR-035 through NFR-042.

## 07.6 Phase Gate

Phase 07 is complete when:

- Users can select and analyze a photography collection through the interface.
- Processing does not unnecessarily freeze the interface.
- Photographs can be inspected at useful magnification.
- Recommendations and user selections are visually distinguishable.
- Similar photographs can be compared.
- Manual selections and group adjustments work.
- Errors are understandable.
- Cancellation is available.
- The product owner can perform the review workflow without programming knowledge.

## 07.7 Restrictions

Visual polish shall not take priority over functional correctness, responsiveness, or review efficiency.

---

# Phase 08 — Safe Export Engine

## 08.1 Objective

Implement verified copy-only export of explicitly approved photographic assets.

## 08.2 Dependencies

- Phase 02 for filesystem safety.
- Phase 03 for photographic asset relationships.
- Phase 06 for approved selection state.

This phase may proceed independently of Phase 07 once the required contracts are verified.

## 08.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 08-01 | Define export request and result contracts. | Phase 06 |
| 08-02 | Implement approved-asset export planning. | 08-01 |
| 08-03 | Include associated RAW/JPEG files in export plans. | 08-02, Phase 03 |
| 08-04 | Implement destination validation. | 08-01, Phase 02 |
| 08-05 | Reject unsafe source-equivalent destinations. | 08-04 |
| 08-06 | Implement deterministic filename collision handling. | 08-04 |
| 08-07 | Implement storage-capacity estimation. | 08-02, 08-04 |
| 08-08 | Revalidate source files before copying. | 08-02, Phase 03 |
| 08-09 | Implement safe copy-only file operations. | 08-05 through 08-08 |
| 08-10 | Implement temporary or otherwise safely staged destination writes. | 08-09 |
| 08-11 | Implement exported file-content verification. | 08-10 |
| 08-12 | Implement safe completion of verified destination files. | 08-11 |
| 08-13 | Implement cancellation and interruption handling. | 08-09 through 08-12 |
| 08-14 | Implement partial-asset export reporting. | 08-03, 08-13 |
| 08-15 | Implement successful, skipped, failed, and incomplete file reporting. | 08-11 through 08-14 |
| 08-16 | Test existing files and destination collisions. | 08-06, 08-12 |
| 08-17 | Test insufficient storage and unavailable destinations. | 08-07, 08-13 |
| 08-18 | Test interrupted copies and verification failures. | 08-10 through 08-15 |
| 08-19 | Test source changes and missing source files. | 08-08 |
| 08-20 | Verify original-file integrity across all export scenarios. | 08-16 through 08-19 |

## 08.4 Deliverables

- Export-planning component.
- Approved-asset export.
- RAW/JPEG preservation.
- Safe destination validation.
- Collision-safe filenames.
- Storage-capacity validation.
- Copy-only file operations.
- File-content verification.
- Cancellation and interruption handling.
- Export result summaries.
- Export safety tests.

## 08.5 PRD Alignment

- FR-078 through FR-092.
- NFR-001 through NFR-010.
- NFR-030, NFR-033.
- NFR-057.
- PRD Sections 13.3 and 15.1.

## 08.6 Phase Gate

Phase 08 is complete when:

- Only explicitly approved assets are exported.
- Associated RAW/JPEG files are preserved by default.
- Source-equivalent destinations are rejected.
- Existing files cannot be silently overwritten.
- Successful exports pass integrity verification.
- Incomplete files are not reported as successful.
- Interrupted exports are handled safely.
- Original photographs remain unchanged in every tested scenario.

## 08.7 Restrictions

Export shall not use source-file movement as an optimization.

Existing destination files shall not be overwritten without a separately approved future requirement.

---

# Phase 09 — End-to-End Workflow Integration

## 09.1 Objective

Combine verified application components into a complete, usable photography culling workflow.

## 09.2 Dependencies

- Phase 07.
- Phase 08.

## 09.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 09-01 | Integrate source selection with asset discovery. | Phase 07 |
| 09-02 | Integrate discovery with image analysis. | 09-01 |
| 09-03 | Integrate image analysis with duplicate detection. | 09-02 |
| 09-04 | Integrate analysis results with recommendation generation. | 09-03 |
| 09-05 | Integrate recommendations with the review workspace. | 09-04 |
| 09-06 | Integrate manual selection with export planning. | 09-05, Phase 08 |
| 09-07 | Implement export destination selection. | 09-06 |
| 09-08 | Implement export preview and explicit approval. | 09-07 |
| 09-09 | Implement export progress and cancellation interface. | 09-08 |
| 09-10 | Implement export completion and verification summaries. | 09-09 |
| 09-11 | Validate operation sequencing and state transitions. | 09-01 through 09-10 |
| 09-12 | Test complete JPEG-only workflow. | 09-11 |
| 09-13 | Test complete RAW/JPEG workflow. | 09-11 |
| 09-14 | Test complete workflow with errors and uncertain photographs. | 09-11 |
| 09-15 | Conduct end-to-end original-file integrity verification. | 09-12 through 09-14 |
| 09-16 | Conduct product-owner workflow demonstration. | 09-15 |

## 09.4 Deliverables

- Complete integrated application.
- End-to-end JPEG workflow.
- End-to-end RAW/JPEG workflow.
- Export approval interface.
- Export progress and completion reporting.
- Integration test results.
- Product-owner demonstration.

## 09.5 PRD Alignment

- PRD Section 8.
- FR-001 through FR-092, as applicable to the integrated workflow.
- PRD Section 16.2.
- PRD Section 25.

## 09.6 Phase Gate

Phase 09 is complete when the product owner can:

1. Launch the application.
2. Select a test photography directory.
3. Discover photographic assets.
4. Analyze photographs.
5. Review clarity recommendations.
6. Compare similar photographs.
7. Override automated recommendations.
8. Approve final selections.
9. Export approved assets.
10. Verify successful export results.

All original photographs must remain unchanged.

## 09.7 Release Checkpoint

Completion of Phase 09 establishes the first complete functional alpha.

It is not yet a production-ready release.

---

# Phase 10 — Persistence and Configuration

## 10.1 Objective

Preserve user preferences, analysis results, and manual decisions between application sessions.

## 10.2 Dependencies

- Phase 06.
- Phase 09.

## 10.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 10-01 | Finalize persistent data contracts. | Phase 09 |
| 10-02 | Implement validated settings storage. | 10-01 |
| 10-03 | Implement settings restoration and default reset. | 10-02 |
| 10-04 | Implement session creation and persistence. | 10-01 |
| 10-05 | Implement session reopening. | 10-04 |
| 10-06 | Preserve manual selections and overrides. | 10-04, Phase 06 |
| 10-07 | Preserve manual similarity-group adjustments. | 10-04 |
| 10-08 | Store analysis versions and relevant settings. | 10-04 |
| 10-09 | Validate source files when reopening sessions. | 10-05 |
| 10-10 | Invalidate incompatible or stale analysis results. | 10-08, 10-09 |
| 10-11 | Implement safe handling of interrupted or corrupted session writes. | 10-04 |
| 10-12 | Implement session-write conflict prevention. | 10-11 |
| 10-13 | Implement safe application-data and cache cleanup. | 10-04 |
| 10-14 | Integrate persistence into the graphical workflow. | 10-02 through 10-13 |
| 10-15 | Test application restart and session restoration. | 10-14 |
| 10-16 | Test changed source files and incompatible analysis versions. | 10-09, 10-10 |
| 10-17 | Test corrupted session data and conflicting application instances. | 10-11, 10-12 |
| 10-18 | Verify cleanup cannot affect original photographs. | 10-13 |

## 10.4 Deliverables

- Persistent settings.
- Session storage.
- Session reopening.
- Preserved manual decisions.
- Analysis-version tracking.
- Stale-result detection.
- Session conflict prevention.
- Safe application-data cleanup.
- Persistence tests.

## 10.5 PRD Alignment

- FR-097, FR-099.
- FR-101 through FR-104.
- FR-106, FR-108.
- NFR-005, NFR-009.
- NFR-025.
- NFR-034.
- PRD Section 12.

## 10.6 Phase Gate

Phase 10 is complete when:

- User preferences persist between launches.
- Saved sessions can be reopened.
- Manual selections and group adjustments are preserved.
- Stale analysis results are identified.
- Corrupted session data is handled safely.
- Conflicting writes are prevented.
- Application-data cleanup cannot affect original photographs.

## 10.7 Deferred Capabilities

Advanced analysis caching and interrupted-analysis resumption may remain deferred if they are not required for initial production readiness.

Their deferral must be documented.

---

# Phase 11 — Performance, Reliability, and Security Hardening

## 11.1 Objective

Ensure the integrated application operates reliably with representative photography collections and foreseeable failure conditions.

## 11.2 Dependencies

- Phase 09.
- Phase 10.

## 11.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 11-01 | Establish representative performance benchmarks. | Phase 10 |
| 11-02 | Measure directory discovery and decoding performance. | 11-01 |
| 11-03 | Measure image-analysis performance. | 11-01 |
| 11-04 | Measure similarity-analysis performance. | 11-01 |
| 11-05 | Measure preview and interface responsiveness. | 11-01 |
| 11-06 | Measure memory and CPU utilization. | 11-01 |
| 11-07 | Identify measured performance bottlenecks. | 11-02 through 11-06 |
| 11-08 | Optimize demonstrated bottlenecks. | 11-07 |
| 11-09 | Validate collections of 10, 100, 500, and 1,000 assets. | 11-08 |
| 11-10 | Conduct additional 3,000-asset scalability testing. | 11-09 |
| 11-11 | Test application cancellation under load. | 11-09 |
| 11-12 | Test disconnected drives and unavailable directories. | Phase 10 |
| 11-13 | Test malformed and oversized image inputs. | Phase 10 |
| 11-14 | Test insufficient memory and storage scenarios. | Phase 10 |
| 11-15 | Test unexpected application termination. | Phase 10 |
| 11-16 | Test repeated analysis and repeated export. | Phase 10 |
| 11-17 | Review dependency security and licensing. | Phase 10 |
| 11-18 | Review filesystem safety boundaries. | 11-12 through 11-16 |
| 11-19 | Verify core functionality without internet access. | Phase 10 |
| 11-20 | Verify privacy-conscious logs and local data handling. | Phase 10 |
| 11-21 | Resolve identified critical and high-severity defects. | 11-01 through 11-20 |
| 11-22 | Execute complete regression testing. | 11-21 |

## 11.4 Deliverables

- Performance benchmark report.
- Measured optimization results.
- Large-collection validation.
- Failure and recovery test results.
- Security and privacy review.
- Updated dependency review.
- Regression test results.
- Resolved release-blocking defects.

## 11.5 PRD Alignment

- NFR-011 through NFR-034.
- NFR-053 through NFR-058.
- PRD Sections 13, 16.7, 16.8, and 16.9.
- PRD Section 19.

## 11.6 Phase Gate

Phase 11 is complete when:

- Representative 1,000-asset collections can be processed reliably.
- Resource consumption remains within documented acceptable limits.
- Interface responsiveness is acceptable.
- Cancellation operates safely under load.
- Foreseeable failure conditions are handled.
- Core functionality operates offline.
- No unauthorized photograph transfers occur.
- Critical and high-severity security and data-integrity defects are resolved.
- Regression tests pass.

## 11.7 Restrictions

Optimization shall be driven by measured bottlenecks.

Do not introduce unnecessary complexity solely to achieve theoretical performance improvements.

---

# Phase 12 — Accuracy Calibration and Product-Owner Validation

## 12.1 Objective

Determine whether PreEdit delivers meaningful real-world value while maintaining conservative photographic selection behavior.

## 12.2 Dependencies

Phase 11.

## 12.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 12-01 | Establish representative development and validation datasets. | Phase 11 |
| 12-02 | Record product-owner reference retention decisions. | 12-01 |
| 12-03 | Establish baseline manual pre-editing time. | 12-02 |
| 12-04 | Measure clarity-analysis usefulness. | 12-02 |
| 12-05 | Measure exact duplicate detection accuracy. | 12-02 |
| 12-06 | Measure near-duplicate grouping accuracy. | 12-02 |
| 12-07 | Measure RAW/JPEG pairing accuracy. | 12-02 |
| 12-08 | Measure false exclusion rates. | 12-02, 12-04 |
| 12-09 | Measure manual review rates. | 12-02 |
| 12-10 | Calibrate conservative default thresholds using development data. | 12-04 through 12-09 |
| 12-11 | Validate calibrated settings using separate validation data. | 12-10 |
| 12-12 | Conduct representative application-assisted pre-editing sessions. | 12-11 |
| 12-13 | Measure active review time and total elapsed workflow time. | 12-12 |
| 12-14 | Compare application-assisted results against the manual baseline. | 12-03, 12-13 |
| 12-15 | Identify recurring recommendation failure patterns. | 12-11, 12-12 |
| 12-16 | Implement justified corrections and repeat relevant tests. | 12-15 |
| 12-17 | Finalize approved default analysis settings. | 12-16 |
| 12-18 | Finalize documented accuracy and performance acceptance thresholds. | 12-14, 12-17 |
| 12-19 | Obtain product-owner acceptance of measured workflow results. | 12-18 |

## 12.4 Deliverables

- Representative validation dataset.
- Manual reference selections.
- Baseline manual workflow measurements.
- Analysis accuracy report.
- False exclusion measurements.
- Duplicate and pairing accuracy results.
- Calibrated default settings.
- Active review time measurements.
- Total elapsed workflow measurements.
- Documented limitations.
- Product-owner validation results.

## 12.5 PRD Alignment

- PRD Section 11.
- PRD Sections 16.4 through 16.7.
- PRD Section 17.
- PRD Section 25.

## 12.6 Proposed Acceptance Targets

| Metric | Target |
|---|---|
| Unintended original-file deletion | 0 |
| Unintended original-file modification | 0 |
| Unintended original-file movement | 0 |
| Silent export overwrites | 0 |
| Unauthorized external photograph transfers | 0 |
| Manual override availability | 100% |
| Exact duplicate detection on controlled cases | 100% |
| Unambiguous RAW/JPEG pairing on controlled cases | 100% |
| Successful export file-content integrity | 100% |
| False exclusion rate | Proposed maximum of 5% |
| Active manual pre-editing time reduction | Proposed minimum of 50% |
| Core offline functionality | 100% |

Numerical accuracy and time-saving targets remain provisional until validated and approved.

Safety requirements are mandatory and shall not be relaxed to achieve performance or accuracy targets.

## 12.7 Phase Gate

Phase 12 is complete when:

- Representative photography collections have been evaluated.
- Actual accuracy and time savings have been measured.
- Conservative default settings have been established.
- Independent validation results are documented.
- Known failure patterns are understood.
- Mandatory safety requirements remain satisfied.
- The product owner approves the application's demonstrated value.

## 12.8 Failure Handling

If accuracy or time-saving targets are not met:

1. Identify the underlying causes.
2. Determine whether improvements are technically feasible.
3. Implement justified corrections.
4. Repeat affected validation tests.
5. Obtain product-owner approval for any revised acceptance targets.

Do not report unachieved targets as completed requirements.

---

# Phase 13 — Production Readiness and Initial Release

## 13.1 Objective

Prepare a verified, installable application suitable for the product owner's real-world photography workflow.

## 13.2 Dependencies

Phase 12.

## 13.3 Implementation Tasks

| Task ID | Task | Depends On |
|---|---|---|
| 13-01 | Review all P0 requirements. | Phase 12 |
| 13-02 | Review all required P1 requirements. | Phase 12 |
| 13-03 | Identify and document deferred requirements. | 13-01, 13-02 |
| 13-04 | Review all release-blocking conditions. | 13-01, 13-02 |
| 13-05 | Resolve outstanding release-blocking defects. | 13-04 |
| 13-06 | Finalize dependency and licensing documentation. | Phase 12 |
| 13-07 | Establish application versioning. | Phase 12 |
| 13-08 | Implement reproducible Windows packaging. | 13-06, 13-07 |
| 13-09 | Test installation on a clean supported Windows environment. | 13-08 |
| 13-10 | Test ordinary operation without administrative privileges. | 13-09 |
| 13-11 | Test packaged application offline functionality. | 13-09 |
| 13-12 | Test packaged application export integrity. | 13-09 |
| 13-13 | Test safe uninstall and application-data handling. | 13-09 |
| 13-14 | Produce installation and user documentation. | 13-09 |
| 13-15 | Document known limitations and supported formats. | 13-03 |
| 13-16 | Execute final regression testing against the packaged application. | 13-05 through 13-15 |
| 13-17 | Conduct final original-file integrity verification. | 13-16 |
| 13-18 | Obtain product-owner release approval. | 13-16, 13-17 |
| 13-19 | Create the initial release and version-control checkpoint. | 13-18 |

## 13.4 Deliverables

- Installable Windows application.
- Versioned release.
- Reproducible packaging instructions.
- Installation documentation.
- User documentation.
- Supported-format documentation.
- Known-limitations documentation.
- Final requirements traceability report.
- Final test report.
- Product-owner release approval.

## 13.5 PRD Alignment

- PRD Sections 18, 20, 25, and 26.
- NFR-043 through NFR-058.
- All applicable initial-release requirements.

## 13.6 Phase Gate

Phase 13 is complete when:

- All P0 requirements are verified.
- All P1 requirements necessary for the intended RAW/JPEG workflow are verified.
- Deferred requirements are explicitly documented.
- All release-blocking conditions are resolved.
- The packaged application installs and operates successfully.
- Core functionality operates offline.
- Export integrity is verified.
- Original-file integrity is verified.
- Installation and usage documentation are available.
- The product owner approves the release.

## 13.7 Release Checkpoint

Completion of Phase 13 establishes the initial production release of PreEdit.

---

# Phase 14 — Future Enhancements

## 14.1 Objective

Introduce separately approved improvements after the initial production release has demonstrated reliability and usefulness.

## 14.2 Dependencies

Phase 13.

Individual enhancements may have additional dependencies.

## 14.3 Candidate Enhancement Backlog

| Enhancement ID | Enhancement | Prerequisites |
|---|---|---|
| 14-01 | Advanced subject-aware clarity analysis | Validated baseline analysis and suitable test dataset |
| 14-02 | Face-region sharpness analysis | Subject-region analysis and privacy review |
| 14-03 | Optional closed-eye detection | Face-region analysis and context-sensitive validation |
| 14-04 | Multi-subject quality evaluation | Subject-region analysis |
| 14-05 | Advanced exposure assessment | Representative lighting validation dataset |
| 14-06 | Advanced noise-aware analysis | Baseline clarity benchmarks |
| 14-07 | Persistent analysis caching | Stable session persistence and cache invalidation |
| 14-08 | Interrupted-analysis resumption | Persistent operation state and recovery validation |
| 14-09 | Additional RAW formats | Format-specific decoding and pairing validation |
| 14-10 | Hardware acceleration | Measured performance bottlenecks |
| 14-11 | Photography-specific profiles | Validated configurable analysis settings |
| 14-12 | Personalized recommendation preferences | Reliable user-decision history and privacy review |
| 14-13 | External editing-software integrations | Stable export workflow and integration feasibility |
| 14-14 | Additional operating systems | Platform compatibility and filesystem safety validation |
| 14-15 | Associated sidecar-file preservation | Validated asset relationships and export handling |
| 14-16 | Public distribution | Licensing, support, security, and distribution planning |

## 14.4 Enhancement Requirements

Each enhancement shall receive:

- A defined problem statement.
- Product-owner approval.
- Updated requirements where necessary.
- Dependency analysis.
- Technical feasibility evaluation.
- Risk assessment.
- Implementation tasks.
- Acceptance criteria.
- Automated and manual tests.
- Regression testing.

## 14.5 Restrictions

Future enhancements shall not weaken:

- Original-file protection.
- Photographer control.
- Privacy.
- Export integrity.
- Existing validated functionality.

---

# 6. Cross-Phase Activities

The following activities shall continue throughout development.

## 6.1 Testing

Every implemented component shall receive appropriate verification.

Testing categories include:

- Unit testing.
- Integration testing.
- Regression testing.
- Filesystem safety testing.
- Error-handling testing.
- Performance testing.
- Security testing.
- User acceptance testing.

Testing shall begin when the relevant capability is introduced.

## 6.2 Documentation

Maintain current documentation for:

- Architecture.
- Technical decisions.
- Component contracts.
- Development setup.
- Dependencies.
- Testing procedures.
- Known limitations.
- Implementation progress.
- Requirements traceability.

Documentation shall reflect actual implementation rather than planned behavior presented as completed functionality.

## 6.3 Version Control

Development changes shall be recorded through version control.

Each meaningful implementation unit should produce a reviewable change.

Verified phase completions should establish identifiable checkpoints.

Private photographs, credentials, caches, and generated user data shall remain excluded from source control.

## 6.4 Security and Privacy

Security and privacy requirements shall be evaluated whenever implementation introduces:

- File access.
- Image decoding.
- External dependencies.
- Persistent data.
- Logging.
- Filesystem writes.
- Packaging.
- Potential network communication.

## 6.5 Original-File Integrity

Original-file integrity tests shall be executed whenever changes affect:

- Directory traversal.
- Image decoding.
- Metadata extraction.
- Image analysis.
- Duplicate detection.
- Export.
- Session cleanup.
- Cache cleanup.
- Application installation or uninstallation.

## 6.6 Requirements Traceability

Each implementation task shall identify its associated PRD requirements.

The traceability register shall record:

| Field | Description |
|---|---|
| Requirement ID | Stable PRD identifier |
| Implementation Phase | Phase responsible for delivery |
| Task IDs | Associated implementation tasks |
| Dependencies | Required preceding capabilities |
| Implementation Status | Current completion state |
| Test References | Associated verification procedures |
| Verification Status | Actual verification outcome |
| Notes | Limitations, decisions, or unresolved issues |

Phase-level PRD mappings are preliminary.

Detailed task-level traceability shall be finalized during technical task decomposition.

---

# 7. Task Execution Standards

## 7.1 Required Task Information

Each detailed implementation task should include:

- Unique task identifier.
- Task title.
- Objective.
- Associated PRD requirements.
- Prerequisite tasks.
- Expected inputs.
- Expected outputs.
- Relevant component boundaries.
- Implementation constraints.
- Required tests.
- Acceptance criteria.
- Completion status.

## 7.2 Task Readiness Criteria

A task is ready for implementation when:

1. Its objective is understood.
2. Associated requirements are identified.
3. Required dependencies are complete or sufficiently verified.
4. Relevant interface contracts are established.
5. Material ambiguities are resolved.
6. Acceptance criteria are defined.
7. Required test data is available.
8. Implementation scope is bounded.

## 7.3 Task Completion Criteria

A task is complete when:

1. Required functionality is implemented.
2. Applicable tests pass.
3. Relevant documentation is updated.
4. Known limitations are recorded.
5. Existing functionality remains intact.
6. Safety and privacy requirements remain satisfied.
7. Implementation results are accurately reported.

## 7.4 Task Status Definitions

| Status | Meaning |
|---|---|
| Not Started | Implementation has not begun. |
| Blocked | Required dependencies or decisions remain unresolved. |
| Ready | Prerequisites and acceptance criteria are established. |
| In Progress | Implementation is underway. |
| Implemented | Code exists but verification is incomplete. |
| In Verification | Testing and review are underway. |
| Verified | Required verification has passed. |
| Complete | Implementation, verification, and documentation are complete. |
| Deferred | Work has been explicitly postponed with documented justification. |

Implemented and complete are not equivalent states.

---

# 8. Phase Gate Management

## 8.1 Gate Requirements

A phase gate shall evaluate:

- Required deliverables.
- Associated PRD requirements.
- Automated test results.
- Manual validation results.
- Known defects.
- Original-file integrity.
- Privacy and security implications.
- Dependency readiness.
- Documentation completeness.
- Outstanding decisions.

## 8.2 Gate Outcomes

| Outcome | Meaning |
|---|---|
| Pass | Required completion criteria are satisfied. |
| Conditional Pass | Limited non-blocking issues remain and are explicitly documented. |
| Fail | Required criteria are not satisfied. |

## 8.3 Conditional Pass Restrictions

A conditional pass shall not be used to bypass:

- Original-file protection failures.
- Privacy violations.
- Export integrity failures.
- Unresolved critical security defects.
- Unverified capabilities required by dependent components.
- Other PRD release-blocking conditions.

## 8.4 Failed Gate Procedure

When a phase gate fails:

1. Record the failed criteria.
2. Identify affected requirements.
3. Identify affected dependent tasks.
4. Investigate the underlying cause.
5. Implement corrective work.
6. Repeat affected verification.
7. Reevaluate the gate.

Dependent implementation shall remain blocked until its prerequisites are satisfied.

---

# 9. Critical Dependency Chain

The primary capability chain is:

```text
Approved Requirements
        |
Technical Feasibility
        |
Verified Architecture
        |
Safety Foundations
        |
Photographic Asset Management
        |
Image Analysis
        |
Duplicate and Similarity Ranking
        |
Recommendation and Selection State
        |
        +----------------------+
        |                      |
Graphical Review          Safe Export
        |                      |
        +----------+-----------+
                   |
         End-to-End Integration
                   |
          Persistent Sessions
                   |
       Reliability and Performance
                   |
          Real-World Validation
                   |
          Production Readiness
                   |
            Initial Release
```

This represents the primary logical dependency chain.

The actual scheduling critical path cannot be determined until implementation effort estimates, available resources, and scheduling constraints are established.

---

# 10. Release Checkpoints

| Checkpoint | Completion Point | Description |
|---|---|---|
| C0 | Phase 00 | Approved project foundation |
| C1 | Phase 01 | Validated technical feasibility |
| C2 | Phase 02 | Verified safety foundations |
| C3 | Phase 03 | Reliable photographic asset inventory |
| C4 | Phase 04 | Functional image-analysis engine |
| C5 | Phase 05 | Functional duplicate and similarity engine |
| C6 | Phase 06 | Functional recommendation and selection engine |
| C7 | Phase 07 | Functional review interface |
| C8 | Phase 08 | Verified safe export |
| C9 | Phase 09 | Complete functional alpha |
| C10 | Phase 10 | Persistent application workflow |
| C11 | Phase 11 | Reliability-tested beta candidate |
| C12 | Phase 12 | Product-owner-validated release candidate |
| C13 | Phase 13 | Initial production release |

A checkpoint does not independently establish production readiness unless all applicable release criteria are satisfied.

---

# 11. Change Management

## 11.1 Requirement Changes

When a proposed change affects product behavior:

1. Identify the affected PRD requirements.
2. Describe the proposed change.
3. Explain the reason for the change.
4. Identify affected components.
5. Identify affected implementation phases.
6. Evaluate safety, privacy, performance, and complexity implications.
7. Determine required additional tests.
8. Obtain product-owner approval when material.
9. Update affected documentation and implementation tasks.

## 11.2 Dependency Changes

When implementation reveals a previously unidentified dependency:

- Update the dependency map.
- Identify blocked tasks.
- Reorder affected work where necessary.
- Reevaluate phase completion criteria.
- Document the reason for the change.

## 11.3 Technical Decision Changes

A previously approved technical decision may be reconsidered when supported by:

- Failed feasibility testing.
- Demonstrated incompatibility.
- Measured performance limitations.
- Security concerns.
- Licensing concerns.
- Maintainability problems.
- Evidence of a materially simpler or more reliable approach.

Technical changes shall not silently alter product requirements.

---

# 12. Defect Management

## 12.1 Severity Classification

| Severity | Definition |
|---|---|
| Critical | Causes or threatens original-file loss, unauthorized disclosure, severe security compromise, or fundamental application failure. |
| High | Prevents essential functionality, compromises export integrity, loses important user decisions, or significantly undermines reliable operation. |
| Medium | Degrades functionality or usability but has a reasonable workaround. |
| Low | Minor usability, visual, documentation, or nonessential behavior issue. |

## 12.2 Defect Handling

Each defect should record:

- Unique identifier.
- Description.
- Reproduction steps.
- Expected behavior.
- Actual behavior.
- Severity.
- Affected requirements.
- Affected components.
- Relevant test evidence.
- Resolution status.
- Verification results.

## 12.3 Blocking Policy

Critical defects shall block affected implementation and release activities.

High-severity defects shall block dependent work when they compromise required component behavior.

Critical and high-severity security or data-integrity defects shall block production release.

---

# 13. AI-Assisted Implementation Guardrails

AI development agents shall:

1. Review relevant requirements before implementation.
2. Identify required dependencies.
3. Avoid implementing unrelated features.
4. Respect established component boundaries.
5. Avoid unnecessary dependency additions.
6. Preserve original-file protection.
7. Preserve existing verified functionality.
8. Treat private photographic data appropriately.
9. Verify third-party API and library behavior.
10. Implement required tests.
11. Report actual verification outcomes.
12. Identify untested assumptions.
13. Document consequential decisions.
14. Report newly discovered dependencies.
15. Avoid marking unverified work complete.
16. Request approval for material scope changes.

AI development agents shall not:

- Claim tests passed when they were not executed.
- Conceal implementation errors.
- Silently weaken safety requirements.
- Modify unrelated components without justification.
- Introduce cloud processing without approval.
- Use private photographs as repository fixtures.
- Treat experimental prototypes as verified production code.
- Implement future enhancements without appropriate authorization.

The specific prompting, agent coordination, review, and execution methodology shall follow the product owner's separately established development workflow.

---

# 14. Implementation Risk Controls

| Risk | Control |
|---|---|
| Original-file loss | Establish safety foundations before image processing. |
| Incorrect technical assumptions | Conduct feasibility validation before production architecture. |
| RAW incompatibility | Validate representative CR2 files during Phase 01. |
| Incorrect asset pairing | Establish asset relationships before dependent analysis and export. |
| Misleading clarity scores | Validate measurements before recommendation generation. |
| Incorrect duplicate grouping | Separate similarity detection from user-approved selection. |
| Loss of manual decisions | Establish independent selection state before persistence. |
| Unsafe export | Implement isolated export safety tests before integration. |
| Poor scalability | Establish early benchmarks and optimize measured bottlenecks. |
| Privacy exposure | Apply local-processing and repository-data restrictions throughout development. |
| AI-generated regressions | Require scoped tasks and continuous regression testing. |
| Feature creep | Maintain phase boundaries and approved requirements. |
| Premature release | Require production-readiness gates and product-owner approval. |

---

# 15. Requirements Coverage Summary

| PRD Requirement Area | Primary Implementation Phase | Supporting Phases |
|---|---|---|
| Directory and file management | 03 | 02, 11 |
| Image-format support | 03 | 01, 04 |
| Image clarity analysis | 04 | 01, 12 |
| Duplicate and similarity detection | 05 | 01, 12 |
| Recommendation and classification | 06 | 04, 05, 12 |
| User interface and review | 07 | 09, 11 |
| Export management | 08 | 02, 09, 11 |
| Settings and configuration | 10 | 02, 04, 05, 07 |
| Session management | 10 | 06, 09, 11 |
| Data integrity and safety | 02 | All subsequent phases |
| Performance | 11 | 01, 03, 04, 05, 07 |
| Privacy | All phases | 02, 11, 13 |
| Reliability | 11 | All implementation phases |
| Usability and accessibility | 07 | 09, 12 |
| Maintainability | All phases | 00, 01, 02, 13 |
| Security | All phases | 01, 02, 11, 13 |
| Advanced P2 and P3 capabilities | 14 | As separately approved |

This summary does not replace individual requirement-level traceability.

Every requirement must receive an explicit implementation, verification, or approved deferral disposition before release.

---

# 16. Implementation Boundaries

The initial production release shall not include:

- Comprehensive creative image editing.
- Generative image manipulation.
- Automatic permanent deletion.
- Automatic source-file movement.
- Cloud-based photograph processing.
- Identity-based facial recognition.
- Mobile application support.
- Unapproved public distribution.
- Unnecessary external service dependencies.

These boundaries shall remain consistent with the approved PRD.

---

# 17. Final Definition of Implementation Completion

The implementation plan is complete when:

- All required development phases through Phase 13 are completed.
- Applicable phase gates are satisfied.
- Required PRD functionality is implemented.
- Required functionality is verified.
- Deferred requirements are documented.
- Original-file protection is verified.
- Privacy requirements are verified.
- Export integrity is verified.
- Representative photography collections are successfully processed.
- Accuracy and time savings are measured.
- Release-blocking defects are resolved.
- Installation and user documentation are available.
- The product owner approves the initial production release.

Completion of Phase 14 is not required for initial production release.

---

# 18. Final Implementation Statement

PreEdit shall be developed through a controlled progression of verified capabilities.

Technical feasibility shall precede architectural commitment.

Safety foundations shall precede photographic processing.

Photographic asset management shall precede dependent analysis.

Analysis shall precede automated recommendations.

Recommendations shall remain separate from user-approved decisions.

Export shall be independently verified before integration.

Real-world validation shall precede production release.

No phase shall be considered complete solely because code has been generated.

The project shall prioritize correctness, preservation, privacy, maintainability, and measurable user value throughout implementation.

---

**End of Implementation Plan**

**Version:** 1.0.0

**Status:** Pending Product Owner Approval

**Reference:** PreEdit PRD v1.0.0