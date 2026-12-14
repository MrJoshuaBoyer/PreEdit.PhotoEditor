# Product Requirements Document (PRD)

## PreEdit — Intelligent Photography Culling Application

| Document Information | Details |
|---|---|
| Project Name | PreEdit (Working Title) |
| Document Version | 1.0.0 |
| Document Status | Initial Draft |
| Date | December 13, 2026 |
| Product Owner | Joshua Boyer |
| Product Type | Desktop Application |
| Initial Platform | Windows |
| Processing Model | Local-first, offline-capable |
| Development Approach | AI-assisted software development |

---

## 1. Executive Summary

PreEdit is a desktop photography culling and pre-editing application designed to reduce the time photographers spend manually reviewing, sorting, and selecting photographs before performing creative image editing.

The application will analyze photographs within a user-selected directory, evaluate image clarity and technical quality, identify exact and near-duplicate photographs, group related photographic assets, and recommend the strongest photographs for further editing.

PreEdit will prioritize the preservation of original photographs, user privacy, processing efficiency, transparency, and photographer control.

The application is initially intended to support church and event photography workflows but should be designed with sufficient flexibility to accommodate other photography environments in the future.

PreEdit is not intended to replace the photographer's creative judgment or existing professional image-editing software.

Its purpose is to eliminate unnecessary manual work before creative editing begins.

---

## 2. Problem Statement

Photographers frequently capture hundreds or thousands of photographs during a single event.

Before creative editing can begin, photographers must manually:

- Review individual photographs.
- Identify blurry or poorly focused images.
- Identify exact and near-duplicate photographs.
- Compare similar photographs.
- Select the strongest photographs from repeated captures.
- Organize photographs for subsequent editing.
- Separate undesirable photographs from selected photographs.
- Manage associated RAW and JPEG files.

This process, referred to throughout this project as **pre-editing**, consumes considerable time and effort.

The problem is particularly significant for volunteer photographers who provide photography services without financial compensation.

Existing manual workflows require photographers to spend time performing repetitive technical evaluations rather than concentrating on creative editing and delivering meaningful photographs.

PreEdit seeks to reduce this burden through automated analysis, intelligent recommendations, and efficient human review.

---

## 3. Product Vision

Enable photographers to spend less time sorting photographs and more time creating meaningful images.

PreEdit should function as a reliable photography assistant that performs repetitive technical analysis while preserving the photographer's authority over creative and contextual decisions.

### 3.1 Core Product Principles

1. Preserve original photographs.
2. Prioritize photographer control.
3. Automate repetitive tasks.
4. Protect user and photographic subject privacy.
5. Provide understandable recommendations.
6. Favor preservation when analysis is uncertain.
7. Remain efficient and approachable.
8. Avoid unnecessary complexity.
9. Support incremental improvement.
10. Never present automated judgments as infallible.

---

## 4. Product Goals

### 4.1 Primary Goals

- Reduce manual photography culling time.
- Automatically identify photographs with poor technical clarity.
- Identify exact duplicate photographs.
- Identify and group near-duplicate photographs.
- Recommend the strongest photographs within similar-image groups.
- Preserve RAW and JPEG relationships.
- Provide an efficient visual review experience.
- Allow users to override all automated recommendations.
- Export selected photographs for subsequent creative editing.
- Protect original photographs from accidental modification or deletion.
- Perform core functionality locally without requiring internet access.

### 4.2 Secondary Goals

- Support large photography collections.
- Provide configurable image-quality criteria.
- Explain why photographs receive particular recommendations.
- Support cancellation and recovery from interrupted processing.
- Avoid unnecessarily repeating completed analysis.
- Establish a foundation for future improvements.
- Minimize ongoing operating costs.

### 4.3 Non-Goals

The initial product will not attempt to:

- Replace Photoshop, Lightroom, or other professional editing software.
- Perform comprehensive creative image editing.
- Automatically retouch photographs.
- Generate or manipulate photographic content using generative AI.
- Automatically publish photographs.
- Provide cloud-based photo storage.
- Provide facial recognition or identify individuals by name.
- Permanently delete original photographs.
- Automatically determine the emotional, artistic, or spiritual significance of a photograph.
- Require paid external AI services.
- Support mobile operating systems.
- Support every existing camera or image format.

---

## 5. Target Users

### 5.1 Primary User

The initial primary user is a volunteer church and event photographer who:

- Captures approximately 1,000 photographs per event.
- Uses a Canon EOS Rebel T7 camera.
- Captures photographs in RAW and JPEG formats.
- Performs creative editing using external image-editing software.
- Operates within a Windows environment.
- Wants to minimize time spent manually sorting photographs.
- Requires complete control over final photographic selections.
- Values the preservation and privacy of original photographs.

### 5.2 Potential Future Users

- Professional event photographers.
- Wedding photographers.
- Sports photographers.
- Wildlife photographers.
- Portrait photographers.
- Photojournalists.
- Volunteer photographers.
- Photography enthusiasts.

Future user groups should not unnecessarily expand the initial development scope.

---

## 6. Terminology

| Term | Definition |
|---|---|
| Pre-editing | Reviewing, evaluating, sorting, and selecting photographs before creative editing. |
| Culling | Selecting desirable photographs and identifying undesirable or redundant photographs. |
| Source Directory | The user-selected directory containing original photographs. |
| Export Directory | A separate directory containing copies of approved photographs. |
| Photographic Asset | A logical photograph represented by one or more associated image files. |
| RAW/JPEG Pair | RAW and JPEG files representing the same photographic capture. |
| Exact Duplicate | A file with identical binary content to another file. |
| Near Duplicate | A photograph with substantial visual similarity to another photograph. |
| Related Photograph | A photograph sharing a subject or context with another photograph while representing a potentially distinct composition or moment. |
| Clarity Score | An application-generated measurement of technical image clarity. |
| Recommendation | An automated classification that may be overridden by the user. |
| Confidence | The application's estimated certainty in an analysis result, where a meaningful confidence measure is available. |
| Session | A collection of photographs, analysis results, settings, and user decisions associated with a particular review workflow. |
| MVP | Minimum Viable Product: the smallest functional release that provides meaningful user value. |

---

## 7. Product Scope

### 7.1 Initial Development Scope

The initial product shall provide:

- A Windows desktop interface.
- Source-directory selection.
- Image discovery and validation.
- JPEG image support.
- Canon CR2 RAW support.
- RAW/JPEG asset pairing.
- Technical image-clarity analysis.
- Exact duplicate detection.
- Near-duplicate detection.
- Similar-image grouping.
- Image-quality recommendations.
- Visual image previews.
- Manual recommendation overrides.
- Selection management.
- Safe export of approved photographs.
- Processing progress indicators.
- Error reporting.
- Configurable analysis settings.
- Local image processing.

### 7.2 Subsequent Enhancements

The following capabilities may be introduced after the core workflow is functional and validated:

- Advanced subject-aware clarity analysis.
- Face-region sharpness evaluation.
- Multi-subject quality evaluation.
- Optional closed-eye detection.
- Advanced exposure assessment.
- Improved noise-aware image analysis.
- Persistent analysis caching.
- Interrupted-session recovery.
- Additional camera RAW formats.
- Additional operating systems.
- Hardware acceleration.
- External photo-editor integrations.
- User-defined photography profiles.
- Personalized recommendation preferences.

These enhancements must not compromise the reliability or completion of the initial product.

---

## 8. User Workflow

### 8.1 Standard Workflow

1. The user launches PreEdit.
2. The user selects a source directory containing photographs.
3. The application discovers supported image files.
4. The application validates discovered files.
5. The application identifies associated RAW/JPEG assets.
6. The application presents an initial collection summary.
7. The user reviews or adjusts analysis settings.
8. The user initiates image analysis.
9. The application evaluates image clarity and technical quality.
10. The application identifies exact duplicates.
11. The application identifies and groups near-duplicate photographs.
12. The application generates recommendations.
13. The application presents results through a visual review interface.
14. The user reviews recommended selections, uncertain photographs, and suggested exclusions.
15. The user overrides recommendations as desired.
16. The user approves a final selection.
17. The user selects an export directory.
18. The application validates export conditions.
19. The application copies approved photographic assets into the export directory.
20. The application verifies exported files and presents a completion summary.
21. The user opens exported photographs in their preferred external editing software.

### 8.2 Workflow Requirements

- Users must remain in control of when analysis begins.
- Users must be able to cancel long-running operations.
- Automated recommendations must not constitute irreversible actions.
- Users must be able to inspect all photographs, regardless of recommendation.
- Users must explicitly initiate export.
- Original photographs must remain unchanged throughout the workflow.

---

## 9. Functional Requirements

Requirement identifiers shall remain stable to support technical planning, implementation tracking, and testing.

Priority definitions:

- **P0:** Essential for the initial usable product.
- **P1:** Important for the intended production workflow.
- **P2:** Subsequent enhancement.
- **P3:** Optional future capability.

### 9.1 Directory and File Management

| ID | Requirement | Priority |
|---|---|---|
| FR-001 | Allow users to select a source directory through a graphical interface. | P0 |
| FR-002 | Discover supported image files within the selected directory. | P0 |
| FR-003 | Allow users to optionally include nested subdirectories. | P1 |
| FR-004 | Identify unsupported file types without interrupting processing. | P0 |
| FR-005 | Identify unreadable or corrupted files and report them individually. | P0 |
| FR-006 | Support filenames containing spaces, Unicode characters, and valid special characters. | P0 |
| FR-007 | Handle empty directories gracefully. | P0 |
| FR-008 | Handle inaccessible directories and permission restrictions. | P0 |
| FR-009 | Prevent recursive directory traversal caused by filesystem links or junctions. | P0 |
| FR-010 | Exclude application-generated files and designated export directories from unintended analysis. | P0 |
| FR-011 | Support case-insensitive recognition of supported image extensions. | P0 |
| FR-012 | Detect relevant source-file changes during processing and prevent stale results from being treated as current. | P1 |

### 9.2 Image Format Support

| ID | Requirement | Priority |
|---|---|---|
| FR-013 | Support JPEG and JPG image files. | P0 |
| FR-014 | Support Canon CR2 RAW files produced by the Canon EOS Rebel T7. | P1 |
| FR-015 | Identify valid RAW/JPEG relationships. | P1 |
| FR-016 | Represent associated RAW and JPEG files as one logical photographic asset. | P1 |
| FR-017 | Support RAW-only and JPEG-only photographic assets. | P1 |
| FR-018 | Preserve associated RAW and JPEG files during export by default. | P1 |
| FR-019 | Respect valid image-orientation metadata when displaying and analyzing photographs. | P0 |
| FR-020 | Continue processing when nonessential image metadata is missing. | P0 |
| FR-021 | Avoid incorrectly pairing unrelated photographs solely because their filenames match. | P1 |
| FR-022 | Flag ambiguous asset relationships for user review. | P1 |
| FR-023 | Preserve recognized associated sidecar files when applicable and requested. | P2 |

### 9.3 Image Clarity Analysis

| ID | Requirement | Priority |
|---|---|---|
| FR-024 | Analyze supported photographs for technical sharpness. | P0 |
| FR-025 | Produce a numerical clarity score or equivalent understandable measurement. | P0 |
| FR-026 | Identify photographs exhibiting probable unintended blur. | P0 |
| FR-027 | Provide configurable clarity thresholds. | P0 |
| FR-028 | Distinguish uncertain results from high-confidence results where supported. | P1 |
| FR-029 | Provide a human-readable explanation of relevant analysis results. | P1 |
| FR-030 | Account for differences in image resolution and analysis scale. | P1 |
| FR-031 | Reduce the influence of digital noise on clarity measurements. | P1 |
| FR-032 | Support future subject-aware clarity analysis. | P2 |
| FR-033 | Support future facial-region sharpness analysis. | P2 |
| FR-034 | Avoid presenting technical clarity as a definitive measure of artistic quality. | P0 |
| FR-035 | Avoid automatically excluding photographs solely because of low exposure. | P0 |
| FR-036 | Provide an uncertain or unscored state when analysis cannot be completed reliably. | P0 |

### 9.4 Duplicate and Similarity Detection

| ID | Requirement | Priority |
|---|---|---|
| FR-037 | Identify exact duplicates through file-content comparison or an appropriately reliable equivalent. | P0 |
| FR-038 | Identify visually similar photographs. | P1 |
| FR-039 | Group probable near-duplicate photographs. | P1 |
| FR-040 | Rank photographs within similarity groups using available quality measurements. | P1 |
| FR-041 | Recommend one or more photographs within each group. | P1 |
| FR-042 | Allow users to retain multiple photographs from any group. | P1 |
| FR-043 | Allow users to modify incorrect similarity-group assignments. | P1 |
| FR-044 | Provide configurable similarity sensitivity. | P1 |
| FR-045 | Distinguish exact duplicates from probable near duplicates. | P1 |
| FR-046 | Avoid classifying RAW/JPEG pairs as redundant photographic captures. | P1 |
| FR-047 | Preserve distinct photographs when similarity is uncertain. | P1 |
| FR-048 | Avoid grouping photographs solely because they share a common background. | P1 |
| FR-049 | Avoid treating similarity as necessarily transitive when grouping photographs. | P1 |

### 9.5 Recommendation and Classification

The application shall support the following primary recommendation categories:

| Category | Description |
|---|---|
| Recommended | Photographs identified as strong candidates for retention. |
| Needs Review | Photographs requiring additional human judgment. |
| Suggested Exclusion | Photographs identified as potentially undesirable or redundant. |
| Unprocessed | Photographs not yet analyzed. |
| Analysis Error | Photographs that could not be successfully analyzed. |

| ID | Requirement | Priority |
|---|---|---|
| FR-050 | Assign recommendations using available analysis results. | P0 |
| FR-051 | Allow users to override every automated recommendation. | P0 |
| FR-052 | Keep automated recommendations separate from user-approved selections. | P0 |
| FR-053 | Preserve access to all photographs regardless of recommendation. | P0 |
| FR-054 | Route ambiguous or insufficiently supported results to review. | P0 |
| FR-055 | Allow users to adjust analysis thresholds. | P0 |
| FR-056 | Recalculate recommendations when relevant settings change. | P1 |
| FR-057 | Preserve manual decisions when recommendations are recalculated unless the user explicitly resets them. | P0 |
| FR-058 | Avoid interpreting closed eyes as an automatic quality failure. | P0 |
| FR-059 | Support optional advanced facial-quality criteria in future releases. | P2 |

### 9.6 User Interface and Review

| ID | Requirement | Priority |
|---|---|---|
| FR-060 | Provide a graphical desktop interface. | P0 |
| FR-061 | Display image thumbnails. | P0 |
| FR-062 | Provide enlarged image previews. | P0 |
| FR-063 | Allow users to inspect photographs at sufficient magnification to evaluate focus. | P0 |
| FR-064 | Display image recommendations and available quality measurements. | P0 |
| FR-065 | Allow filtering by recommendation category. | P0 |
| FR-066 | Allow sorting by clarity score, filename, and capture time where available. | P1 |
| FR-067 | Provide side-by-side comparison of similar photographs. | P1 |
| FR-068 | Support individual and bulk selection. | P0 |
| FR-069 | Provide efficient keyboard navigation and selection shortcuts. | P1 |
| FR-070 | Display collection and selection counts. | P0 |
| FR-071 | Display processing progress and current operation status. | P0 |
| FR-072 | Allow users to cancel long-running operations. | P0 |
| FR-073 | Display clear, actionable error messages. | P0 |
| FR-074 | Maintain a responsive interface during background processing. | P0 |
| FR-075 | Display the difference between automated recommendations and user-approved selections. | P0 |
| FR-076 | Provide an undo mechanism for manual selection changes. | P1 |
| FR-077 | Avoid relying exclusively on color to communicate image status. | P0 |

### 9.7 Export Management

| ID | Requirement | Priority |
|---|---|---|
| FR-078 | Allow users to select an export directory. | P0 |
| FR-079 | Export only user-approved photographic assets. | P0 |
| FR-080 | Copy original image files rather than modifying or moving them. | P0 |
| FR-081 | Preserve original image contents and embedded metadata during export. | P0 |
| FR-082 | Preserve associated RAW/JPEG files by default. | P1 |
| FR-083 | Prevent accidental overwriting of existing files. | P0 |
| FR-084 | Identify insufficient storage capacity before export where reasonably possible. | P0 |
| FR-085 | Handle insufficient storage arising during export. | P0 |
| FR-086 | Handle interrupted or failed exports without damaging source files. | P0 |
| FR-087 | Verify exported file integrity. | P0 |
| FR-088 | Present an export summary identifying successful, skipped, and failed files. | P0 |
| FR-089 | Preserve original filenames where possible. | P0 |
| FR-090 | Provide deterministic, collision-safe handling of conflicting filenames. | P0 |
| FR-091 | Prevent unsafe export destinations that could overwrite source photographs. | P0 |
| FR-092 | Identify incomplete export files and prevent them from being reported as successful. | P0 |

### 9.8 Settings and Configuration

| ID | Requirement | Priority |
|---|---|---|
| FR-093 | Provide adjustable clarity thresholds. | P0 |
| FR-094 | Provide adjustable similarity thresholds. | P1 |
| FR-095 | Allow users to enable or disable supported analysis features. | P1 |
| FR-096 | Provide conservative default settings. | P0 |
| FR-097 | Allow users to restore default settings. | P1 |
| FR-098 | Validate configuration values before applying them. | P0 |
| FR-099 | Preserve user preferences between application launches. | P1 |
| FR-100 | Support future photography-specific analysis profiles. | P2 |

### 9.9 Session Management

| ID | Requirement | Priority |
|---|---|---|
| FR-101 | Maintain analysis results and user decisions during an active session. | P0 |
| FR-102 | Warn users before discarding unsaved manual decisions. | P0 |
| FR-103 | Support persistent session storage. | P1 |
| FR-104 | Support reopening previously saved sessions. | P1 |
| FR-105 | Avoid unnecessary reanalysis of unchanged photographs. | P2 |
| FR-106 | Detect changes that invalidate previously stored analysis results. | P1 |
| FR-107 | Support recovery from interrupted analysis sessions. | P2 |
| FR-108 | Provide a mechanism for clearing application-generated session data and caches. | P1 |

---

## 10. Non-Functional Requirements

### 10.1 Data Integrity and Safety

| ID | Requirement |
|---|---|
| NFR-001 | Original photographs shall never be permanently deleted by the application. |
| NFR-002 | Original photographs shall never be overwritten or modified during analysis. |
| NFR-003 | Original photographs shall never be automatically moved. |
| NFR-004 | Analysis shall not alter original image contents or embedded metadata. |
| NFR-005 | Application-generated data shall be stored separately from original photographs. |
| NFR-006 | Failed operations shall not compromise original photographic assets. |
| NFR-007 | Exported photographs shall be verified for integrity. |
| NFR-008 | Cancellation shall leave source photographs unchanged. |
| NFR-009 | Destructive operations involving application-generated data shall be clearly distinguished from photographic file operations. |
| NFR-010 | Filesystem path validation shall prevent unintended writes to source photographs. |

### 10.2 Performance

| ID | Requirement |
|---|---|
| NFR-011 | The application shall support collections of approximately 1,000 photographic assets. |
| NFR-012 | Image processing shall use bounded memory rather than loading an entire collection into memory simultaneously. |
| NFR-013 | Long-running operations shall not unnecessarily block the user interface. |
| NFR-014 | Image previews shall be generated and managed efficiently. |
| NFR-015 | Similarity analysis shall avoid unnecessarily expensive comparisons where practical. |
| NFR-016 | Processing shall provide meaningful progress feedback. |
| NFR-017 | Processing shall support safe cancellation. |
| NFR-018 | Performance shall be measured using representative photography collections. |
| NFR-019 | Hardware-dependent performance targets shall be established during technical validation. |

### 10.3 Privacy

| ID | Requirement |
|---|---|
| NFR-020 | Core image-analysis functionality shall operate locally. |
| NFR-021 | Core functionality shall not require internet connectivity. |
| NFR-022 | Photographs shall not be transmitted to external services. |
| NFR-023 | Facial analysis, if implemented, shall not require identification of individuals. |
| NFR-024 | Diagnostic logs shall avoid unnecessary personal or photographic information. |
| NFR-025 | Application-generated thumbnails and caches shall be treated as potentially sensitive data. |
| NFR-026 | Private photographs shall not be included in source-code repositories or distributed test fixtures. |
| NFR-027 | Any future external processing capability shall require explicit user authorization and separate requirements approval. |

### 10.4 Reliability

| ID | Requirement |
|---|---|
| NFR-028 | Failure to process an individual photograph shall not unnecessarily terminate an entire session. |
| NFR-029 | Errors shall be handled gracefully and communicated clearly. |
| NFR-030 | The application shall distinguish completed, incomplete, and failed operations. |
| NFR-031 | Analysis failures shall not silently classify photographs as undesirable. |
| NFR-032 | Equivalent inputs, settings, and analysis versions should produce consistent results. |
| NFR-033 | Application crashes shall not damage original photographs. |
| NFR-034 | Stored analysis results shall include sufficient version information to detect incompatibility with future analysis changes. |

### 10.5 Usability and Accessibility

| ID | Requirement |
|---|---|
| NFR-035 | The application shall be usable without programming knowledge. |
| NFR-036 | Common photography tasks shall require minimal unnecessary interaction. |
| NFR-037 | Interface terminology shall be understandable to photographers. |
| NFR-038 | Technical measurements shall be presented with understandable context. |
| NFR-039 | Users shall be able to distinguish recommendations from confirmed decisions. |
| NFR-040 | Important interface functions shall support keyboard navigation. |
| NFR-041 | Visual status indicators shall include textual or equivalent non-color cues. |
| NFR-042 | The interface shall accommodate common Windows display resolutions and scaling settings. |

### 10.6 Maintainability

| ID | Requirement |
|---|---|
| NFR-043 | Application components shall have clearly defined responsibilities. |
| NFR-044 | Image analysis shall be independently testable. |
| NFR-045 | Filesystem and export operations shall be independently testable. |
| NFR-046 | Changes to analysis methods should not require unnecessary changes to unrelated components. |
| NFR-047 | Dependencies shall be documented and version-controlled appropriately. |
| NFR-048 | Development shall use source-code version control. |
| NFR-049 | Significant technical decisions shall be documented. |
| NFR-050 | Automated regression tests shall protect established functionality. |
| NFR-051 | Third-party dependencies shall be evaluated for compatibility, security, maintenance status, and licensing. |
| NFR-052 | The project shall include reproducible setup and execution instructions. |

### 10.7 Security

| ID | Requirement |
|---|---|
| NFR-053 | Image files and associated metadata shall be treated as untrusted input. |
| NFR-054 | Malformed files shall not be permitted to cause uncontrolled resource consumption where preventable. |
| NFR-055 | The application shall not require unnecessary administrative privileges. |
| NFR-056 | Secrets, credentials, and private user files shall not be committed to source-code repositories. |
| NFR-057 | Filesystem links, junctions, and unexpected paths shall be handled safely. |
| NFR-058 | Third-party dependencies shall be reviewed for known security concerns before release. |

---

## 11. Image Analysis Requirements

### 11.1 Technical Quality Versus Artistic Quality

The application must distinguish technical image measurements from artistic judgments.

A photograph may possess low overall sharpness while remaining artistically or contextually valuable.

Examples include:

- Intentional background blur.
- Shallow depth of field.
- Artistic motion blur.
- Silhouettes.
- Dramatic stage lighting.
- Low-light worship photography.
- Emotional candid photographs.
- Photographs of individuals praying.
- Photographs capturing unique or irreplaceable moments.

Technical measurements shall inform recommendations but shall not determine absolute photographic value.

### 11.2 Clarity Evaluation

Image clarity analysis should consider, where technically feasible:

- Overall sharpness.
- Probable focus quality.
- Motion blur.
- Image resolution.
- Image scaling.
- Digital noise.
- Compression artifacts.
- Relevant subject-region detail.

Advanced subject-region analysis may be deferred until the core analysis system has been validated.

### 11.3 Clarity Score Interpretation

If a normalized clarity score is implemented, a range of 0–100 is preferred for user accessibility.

However:

- A clarity score shall not be represented as a probability of photographic quality.
- A score of 80 shall not imply that a photograph is objectively 80% good.
- Scores shall be calibrated against representative photographs.
- Thresholds shall remain configurable.
- Unreliable measurements shall be identified appropriately.
- Score interpretation shall account for the limitations of the underlying analysis method.

### 11.4 RAW and JPEG Analysis

RAW and JPEG representations of the same photographic capture may differ due to:

- Camera-applied sharpening.
- Noise reduction.
- Color processing.
- Exposure adjustments.
- Compression.
- Embedded preview resolution.
- RAW decoding behavior.

The application shall establish a consistent analysis strategy for paired and unpaired photographic assets.

The selected strategy shall be documented and validated before production use.

RAW/JPEG pairing shall not be based solely on matching filenames when other evidence indicates ambiguity.

### 11.5 Duplicate Analysis

Duplicate detection shall distinguish between:

1. Exact file duplicates.
2. Near-duplicate photographic captures.
3. Related but distinct photographs.
4. Multiple file representations of the same photographic capture.

Exact duplicates may be identified with substantially greater certainty than visually similar photographs.

Near-duplicate recommendations shall remain subject to human review.

### 11.6 Similarity Group Ranking

Ranking within similarity groups should consider available quality measurements.

Potential factors include:

- Image clarity.
- Probable focus quality.
- Technical exposure quality.
- Noise.
- Resolution.
- Subject-region clarity.
- Other validated quality indicators.

The application shall not assume that the highest-scoring photograph is always the photograph the user wishes to retain.

Users must be able to retain any number of photographs from a similarity group.

### 11.7 Conservative Decision Policy

When the application cannot confidently distinguish between a desirable and undesirable photograph, it shall favor review rather than exclusion.

The product shall prioritize reducing false exclusions of valuable photographs over maximizing automated rejection rates.

---

## 12. Data and State Management

The following conceptual data entities should be supported.

These entities describe product-level information requirements and do not prescribe a particular database technology or implementation.

### 12.1 Photographic Asset

Potential attributes include:

- Unique asset identifier.
- Associated file identifiers.
- Source location.
- Capture timestamp.
- Available camera metadata.
- Associated RAW file.
- Associated JPEG file.
- Preview reference.
- Analysis status.
- Quality measurements.
- Similarity-group membership.
- Automated recommendation.
- User-approved selection state.
- Manual override state.
- Error information.

### 12.2 Image File

Potential attributes include:

- Unique file identifier.
- Filename.
- Source path.
- File format.
- File size.
- Image dimensions.
- File modification timestamp.
- Content fingerprint.
- Available orientation metadata.
- Readability status.
- Associated photographic asset.

### 12.3 Analysis Result

Potential attributes include:

- Associated asset identifier.
- Analysis version.
- Relevant configuration.
- Clarity measurement.
- Available quality indicators.
- Available confidence indicators.
- Recommendation.
- Recommendation explanation.
- Processing timestamp.
- Analysis errors or warnings.

### 12.4 Similarity Group

Potential attributes include:

- Unique group identifier.
- Associated photographic assets.
- Similarity measurements.
- Group classification.
- Recommended assets.
- User-selected assets.
- Manual grouping adjustments.

### 12.5 Session

Potential attributes include:

- Unique session identifier.
- Source directory.
- Creation timestamp.
- Last modification timestamp.
- Analysis settings.
- Associated photographic assets.
- Analysis results.
- User decisions.
- Processing state.
- Export history.

### 12.6 Export Record

Potential attributes include:

- Export identifier.
- Session identifier.
- Export directory.
- Export timestamp.
- Approved assets.
- Successfully copied files.
- Skipped files.
- Failed files.
- Integrity-verification results.

---

## 13. Edge Cases and Required Handling

### 13.1 Photography-Specific Edge Cases

| Edge Case | Required Handling |
|---|---|
| Intentional background blur | Avoid treating background blur as definitive evidence of poor subject focus. |
| Incorrect focal point | Recognize limitations of global sharpness analysis and support future subject-aware evaluation. |
| High ISO noise | Avoid interpreting noise as reliable photographic detail. |
| Intentional motion blur | Permit user retention and route uncertain results to review. |
| Dark photographs | Avoid exclusion based solely on darkness. |
| Silhouettes | Preserve access and permit manual approval. |
| Closed eyes during prayer | Do not automatically exclude. |
| Multiple subjects | Avoid assuming a single subject determines photographic quality. |
| Unique emotional moments | Preserve photographer authority. |
| Exposure bracketing | Preserve distinct exposures unless the user chooses otherwise. |
| Similar backgrounds | Avoid grouping solely by background similarity. |
| Burst sequences | Group and rank while permitting multiple selections. |
| Different image resolutions | Apply consistent or appropriately normalized analysis. |
| Portrait and landscape orientations | Respect orientation metadata. |
| Previously edited photographs | Avoid assuming that editing artifacts indicate poor photographic quality. |

### 13.2 File and Directory Edge Cases

| Edge Case | Required Handling |
|---|---|
| Empty directory | Display an informative message. |
| Unsupported files | Skip and report. |
| Corrupted photographs | Skip or flag without terminating unrelated processing. |
| Missing metadata | Continue where possible. |
| Duplicate filenames | Distinguish files by content and location. |
| Missing RAW counterpart | Process the available photograph independently. |
| Missing JPEG counterpart | Process the available RAW photograph when supported. |
| Ambiguous RAW/JPEG pairing | Flag for review. |
| Very large images | Apply resource limits and safe decoding. |
| Read-only source directory | Permit analysis without requiring write access. |
| Inaccessible files | Report the affected files. |
| Disconnected external drive | Stop or suspend affected operations safely. |
| Files modified during analysis | Invalidate affected results. |
| Files deleted externally | Report missing files and update session state. |
| Nested directories | Respect configured traversal behavior. |
| Circular filesystem links | Prevent infinite traversal. |
| Unicode filenames | Process valid filenames correctly. |
| Long Windows paths | Handle supported paths or provide actionable errors. |
| Cloud-placeholder files | Identify unavailable local content without silently assuming successful processing. |
| Misleading file extensions | Validate actual file readability and format. |
| Output directory inside source directory | Prevent unintended reanalysis of exported photographs. |

### 13.3 Export Edge Cases

| Edge Case | Required Handling |
|---|---|
| Existing destination file | Prevent silent overwriting. |
| Insufficient storage | Warn and stop affected operations safely. |
| Destination becomes unavailable | Preserve source photographs and report incomplete export. |
| Interrupted file copy | Identify incomplete files. |
| Filename collisions | Apply deterministic collision-safe handling. |
| Source file changes before export | Revalidate or request user review. |
| Source file disappears | Report failure without affecting other approved files unnecessarily. |
| Destination equals source | Reject unsafe export configuration. |
| Destination aliases source through filesystem links | Reject unsafe export configuration. |
| Export cancellation | Stop safely and report completed and incomplete files. |
| Repeated export | Avoid unintended duplication or overwriting. |
| Verification failure | Report the affected file as unsuccessful. |

### 13.4 Application Edge Cases

| Edge Case | Required Handling |
|---|---|
| Application crash | Preserve original photographs. |
| Computer shutdown | Avoid source-file damage. |
| Insufficient memory | Handle failure gracefully. |
| Analysis cancellation | Preserve valid completed results where supported. |
| Settings changed during processing | Prevent inconsistent application of settings. |
| Invalid settings | Reject invalid values with explanation. |
| Corrupted session data | Report failure and allow safe recovery or reset. |
| Outdated analysis cache | Invalidate incompatible results. |
| No photographs recommended | Permit full review and threshold adjustment. |
| All photographs recommended | Permit normal review and export. |
| Equal clarity scores | Apply a stable ranking or display equivalent rankings. |
| Repeated analysis | Avoid inconsistent or duplicated session state. |
| Manual selection followed by reanalysis | Preserve explicit user decisions. |
| Multiple application instances | Prevent conflicting session or export writes. |

---

## 14. User Interface Requirements

### 14.1 Primary Interface Areas

The application should provide the following logical interface areas:

#### Source Selection

- Source-directory selection.
- Optional subdirectory inclusion.
- Collection summary.
- Supported and unsupported file counts.
- Analysis initiation.

#### Analysis Settings

- Clarity threshold.
- Similarity sensitivity.
- Supported analysis-feature controls.
- Default-settings restoration.

#### Processing Status

- Current operation.
- Number of processed assets.
- Total assets.
- Progress indication.
- Error and warning counts.
- Cancellation control.

#### Review Workspace

- Photograph thumbnails.
- Enlarged photograph previews.
- Recommendation filters.
- Sorting controls.
- Similarity-group navigation.
- Quality measurements.
- Recommendation explanations.
- Manual selection controls.

#### Comparison Workspace

- Side-by-side photograph previews.
- Available quality measurements.
- Group ranking.
- Individual retention controls.

#### Export Workspace

- Approved asset count.
- Associated file count.
- Destination selection.
- Estimated storage requirements where available.
- Export initiation.
- Progress indication.
- Verification results.
- Completion summary.

### 14.2 Interface Design Principles

The interface should be:

- Clean.
- Responsive.
- Intuitive.
- Consistent.
- Accessible.
- Efficient for repetitive photography workflows.
- Focused on photographs rather than unnecessary interface elements.

Aesthetic refinement shall remain secondary to functional correctness and usability.

### 14.3 Status Communication

The interface shall clearly distinguish:

- Automated recommendations.
- User-approved selections.
- Suggested exclusions.
- Uncertain photographs.
- Unprocessed photographs.
- Processing errors.
- Successfully exported files.
- Failed or incomplete exports.

No interface element shall imply that a suggested exclusion results in permanent deletion.

---

## 15. Safety and Privacy Policies

### 15.1 Original Photograph Protection Policy

Original photographic assets are read-only from the application's operational perspective.

The application shall not:

- Permanently delete original photographs.
- Move original photographs.
- Overwrite original photographs.
- Modify original image contents.
- Modify original embedded metadata.
- Automatically alter source-directory organization.

These restrictions apply regardless of:

- Analysis results.
- User-configured thresholds.
- Duplicate classifications.
- Application errors.
- Export failures.
- Processing interruptions.

### 15.2 Human Approval Policy

Automated recommendations shall remain advisory.

The photographer shall retain final authority over which photographs are exported.

### 15.3 Privacy Policy

Photographs may contain:

- Children.
- Families.
- Private gatherings.
- Sensitive emotional moments.
- Personal information.
- Embedded location metadata.
- Religious activities.

The application shall perform its core operations locally.

Photographs, previews, and associated metadata shall not be transmitted to external services.

### 15.4 Development Data Policy

Development and testing shall use:

- Synthetic test images.
- Appropriately licensed photographs.
- Explicitly authorized test photographs.
- Dedicated copies of representative photography collections.

Private production photographs shall not be committed to source-code repositories.

Initial filesystem testing shall not be performed against the user's only copy of important photographs.

### 15.5 Backup Policy

PreEdit shall not be represented as a substitute for a proper photography backup strategy.

Users should maintain independent backups of irreplaceable original photographs.

---

## 16. Testing and Validation Requirements

### 16.1 Unit Testing

Independently test:

- Image-file discovery.
- File-format validation.
- Image decoding.
- Orientation handling.
- RAW/JPEG pairing.
- Clarity measurements.
- Exact duplicate detection.
- Similarity measurements.
- Similarity grouping.
- Recommendation logic.
- Configuration validation.
- Selection-state management.
- Export path validation.
- Filename collision handling.
- File-integrity verification.

### 16.2 Integration Testing

Verify interactions between:

- File discovery and image decoding.
- RAW/JPEG pairing and asset management.
- Image analysis and recommendation generation.
- Duplicate detection and similarity grouping.
- Analysis results and interface presentation.
- User decisions and recommendation recalculation.
- Approved selections and export operations.
- Export operations and integrity verification.
- Session storage and application recovery.

### 16.3 Regression Testing

Previously functioning features shall be retested when relevant changes are introduced.

Particular emphasis shall be placed on:

- Original-file protection.
- Manual selection preservation.
- Export integrity.
- Duplicate detection.
- RAW/JPEG pairing.
- Error handling.
- Processing cancellation.

### 16.4 Representative Photography Dataset

A manually reviewed validation dataset should include:

- Sharp photographs.
- Blurry photographs.
- Motion-blurred photographs.
- Intentional background blur.
- Low-light photographs.
- High ISO photographs.
- Portraits.
- Group photographs.
- Worship photography.
- Individuals praying.
- Burst sequences.
- Exact duplicates.
- Near duplicates.
- Distinct photographs with similar backgrounds.
- RAW/JPEG pairs.
- RAW-only photographs.
- JPEG-only photographs.
- Corrupted and unsupported files.
- Photographs with missing metadata.
- Photographs with different orientations and resolutions.

The product owner shall establish reference retention decisions for a representative subset of photographs.

### 16.5 Accuracy Evaluation

Analysis quality should be measured using:

- Correctly recommended photographs.
- Correctly identified undesirable photographs.
- Desirable photographs incorrectly suggested for exclusion.
- Undesirable photographs incorrectly recommended.
- Photographs routed to manual review.
- Exact duplicate detection accuracy.
- Near-duplicate grouping accuracy.
- RAW/JPEG pairing accuracy.

Manual review shall be measured separately from incorrect exclusion.

A photograph requiring review shall not automatically be considered an analysis failure.

### 16.6 False Exclusion Policy

A false exclusion occurs when a photograph the photographer would retain is incorrectly classified as a suggested exclusion.

False exclusions shall receive particular attention because the cost of overlooking an irreplaceable photograph may exceed the cost of manually reviewing an undesirable photograph.

### 16.7 Performance Testing

Evaluate representative collections of approximately:

- 10 photographic assets.
- 100 photographic assets.
- 500 photographic assets.
- 1,000 photographic assets.
- 3,000 photographic assets as an additional scalability test.

Measure:

- Directory discovery time.
- Image-analysis time.
- Duplicate-analysis time.
- Total processing time.
- Memory consumption.
- CPU utilization.
- Interface responsiveness.
- Preview loading time.
- Export duration.
- Cancellation responsiveness.
- Application-generated storage consumption.

Performance measurements shall document the hardware and dataset used.

### 16.8 Failure and Recovery Testing

Simulate:

- Corrupted image files.
- Insufficient disk space.
- Unavailable source directories.
- Unavailable export directories.
- Permission restrictions.
- Interrupted processing.
- Interrupted exports.
- Unexpected application termination.
- Invalid settings.
- Corrupted session data.
- Source-file changes.
- Filename collisions.

Verify that original photographs remain unchanged.

### 16.9 Original-File Integrity Testing

Before and after representative analysis and export operations:

1. Record original file-content fingerprints.
2. Perform the relevant application operation.
3. Recalculate original file-content fingerprints.
4. Compare results.
5. Verify that original image contents remain identical.
6. Verify that original files remain present in their expected locations.

Any unintended modification, deletion, or movement of an original photograph shall constitute a release-blocking defect.

---

## 17. Success Metrics

The following metrics define how product value and reliability should be evaluated.

Proposed numerical targets are preliminary and shall be validated with representative datasets and actual hardware.

| Metric | Initial Target |
|---|---|
| Original photographs unintentionally deleted | 0 |
| Original photographs unintentionally modified | 0 |
| Original photographs unintentionally moved | 0 |
| Silent export overwrites | 0 |
| Unauthorized external photograph transfers | 0 |
| Manual recommendation override availability | 100% |
| Exact duplicate detection on controlled test cases | 100% |
| Unambiguous RAW/JPEG pairing on controlled test cases | 100% |
| Exported file-content integrity | 100% of successful exports |
| Initial supported collection size | 1,000 photographic assets |
| False exclusion rate | Proposed target of 5% or less on representative validation data |
| Manual pre-editing time reduction | Proposed target of at least 50% |
| Core offline functionality | 100% |

### 17.1 Metric Definitions

**False exclusion rate:**

Number of reference-retained photographs incorrectly suggested for exclusion divided by the total number of reference-retained photographs.

**Manual pre-editing time reduction:**

The difference between baseline manual pre-editing time and application-assisted active review time, expressed as a percentage of baseline manual pre-editing time.

Total elapsed workflow time, including automated processing, shall also be measured separately.

### 17.2 Metric Limitations

Accuracy and performance targets shall not be presented as achieved until verified.

The validation dataset shall not be used exclusively to tune the analysis system and subsequently claim independent accuracy.

Where practical, separate development and validation datasets shall be maintained.

The product owner shall approve meaningful accuracy and performance thresholds before production use.

---

## 18. Development Milestones

These milestones describe product capability progression rather than prescribing a particular software development methodology.

### Milestone 1 — Technical Feasibility

Objectives:

- Validate local image-processing capabilities.
- Discover supported JPEG photographs.
- Generate initial clarity measurements.
- Identify exact duplicates.
- Confirm original-file protection.
- Evaluate representative test photographs.

Completion criteria:

- JPEG photographs can be analyzed reliably.
- Initial clarity measurements are understandable.
- Original photographs remain unchanged.
- Technical limitations are documented.

### Milestone 2 — Core JPEG Culling Workflow

Objectives:

- Implement the graphical review interface.
- Display image previews.
- Present recommendations.
- Support manual selection.
- Implement safe export.
- Establish core automated tests.

Completion criteria:

- Users can complete an end-to-end JPEG culling workflow.
- Users can override recommendations.
- Approved photographs can be exported safely.
- Original-file protection tests pass.

### Milestone 3 — RAW and JPEG Asset Management

Objectives:

- Support Canon CR2 photographs.
- Identify RAW/JPEG relationships.
- Support unpaired photographic assets.
- Establish a consistent analysis strategy.
- Preserve associated files during export.

Completion criteria:

- Representative Canon EOS Rebel T7 RAW files are supported.
- Unambiguous RAW/JPEG pairs are handled correctly.
- Ambiguous relationships are identified.
- Associated files are preserved during export.

### Milestone 4 — Intelligent Similarity Analysis

Objectives:

- Identify near-duplicate photographs.
- Group similar photographs.
- Rank photographs within groups.
- Provide comparison tools.
- Support manual grouping adjustments.

Completion criteria:

- Representative burst sequences can be grouped.
- Users can compare similar photographs.
- Users can retain multiple photographs.
- Incorrect grouping can be corrected.

### Milestone 5 — Reliability and Workflow Optimization

Objectives:

- Improve error handling.
- Optimize large-collection processing.
- Improve interface responsiveness.
- Validate cancellation.
- Refine conservative recommendation settings.
- Establish persistent settings and session support.

Completion criteria:

- Representative 1,000-asset collections can be processed.
- Failure scenarios are handled safely.
- Manual decisions are preserved appropriately.
- Relevant performance measurements are documented.

### Milestone 6 — Production Readiness

Objectives:

- Complete representative workflow validation.
- Evaluate time savings.
- Validate recommendation accuracy.
- Review dependencies and licensing.
- Prepare installation and user documentation.
- Resolve release-blocking defects.

Completion criteria:

- All P0 and required P1 functionality is implemented and tested.
- Original-file protection requirements pass.
- Export integrity requirements pass.
- Product owner approves the application for real-world use.
- Known limitations are documented.

### Milestone 7 — Future Enhancements

Potential objectives:

- Subject-aware clarity analysis.
- Advanced noise handling.
- Optional facial-quality evaluation.
- Personalized photography profiles.
- Additional RAW formats.
- Additional operating systems.
- Advanced session recovery.
- Additional performance optimization.

Future enhancements require separate prioritization and validation.

---

## 19. Risk Register

| Risk ID | Risk | Severity | Mitigation |
|---|---|---|---|
| R-001 | Accidental loss of original photographs | Critical | Read-only source operations, integrity testing, and independent backups. |
| R-002 | Accidental modification of original photographs | Critical | Separate analysis storage and copy-only export. |
| R-003 | Incorrect exclusion of valuable photographs | High | Conservative recommendations and manual review. |
| R-004 | Incorrect near-duplicate grouping | High | Adjustable thresholds and manual group correction. |
| R-005 | Incorrect RAW/JPEG pairing | High | Metadata-aware pairing and ambiguity handling. |
| R-006 | Exposure of private photographs | High | Local processing and development-data restrictions. |
| R-007 | AI-generated implementation errors | High | Scoped development tasks, code review, and automated testing. |
| R-008 | Export corruption or incomplete copies | High | File verification and explicit completion states. |
| R-009 | Inadequate image-analysis accuracy | High | Representative datasets and iterative validation. |
| R-010 | Feature creep | Medium | Defined product scope and controlled requirement changes. |
| R-011 | Excessive processing time | Medium | Performance measurement and scalable processing. |
| R-012 | Excessive memory consumption | Medium | Bounded processing and resource management. |
| R-013 | RAW-decoding incompatibility | Medium | Early technical validation using representative camera files. |
| R-014 | Dependency incompatibility | Medium | Documented and controlled dependencies. |
| R-015 | Application crashes | Medium | Error handling, testing, and recovery planning. |
| R-016 | Loss of manual selection decisions | Medium | Separate user decision state and session persistence. |
| R-017 | Misleading quality measurements | Medium | Transparent score interpretation and calibration. |
| R-018 | Insufficient storage capacity | Medium | Storage validation and safe export handling. |
| R-019 | Third-party licensing restrictions | Medium | Dependency licensing review before distribution. |
| R-020 | Malicious or malformed image files | High | Input validation, resource limits, and maintained dependencies. |
| R-021 | AI-generated changes exceeding approved scope | Medium | Defined requirements, version control, and scoped implementation instructions. |
| R-022 | Inadequate project documentation | Medium | Persistent technical documentation and requirement traceability. |
| R-023 | Interface complexity | Low | Prioritize essential photography workflows. |

---

## 20. Release-Blocking Conditions

The application shall not be considered production-ready if any of the following conditions exist:

- Original photographs can be unintentionally deleted.
- Original photographs can be unintentionally overwritten.
- Original photographs can be unintentionally modified.
- Original photographs can be unintentionally moved.
- Photographs can be transmitted externally without authorization.
- Automated recommendations cannot be overridden.
- Suggested exclusions cannot be inspected.
- Exported files can be silently corrupted.
- Existing files can be silently overwritten.
- Incomplete exports can be reported as successful.
- Supported RAW/JPEG relationships can be silently discarded.
- Analysis errors can silently classify photographs as undesirable.
- Manual selection decisions can be silently lost during ordinary workflow operations.
- Essential functionality fails representative end-to-end testing.
- Critical or high-severity security or data-integrity defects remain unresolved.

---

## 21. Technical Planning Guidance

This PRD defines what the product must accomplish and the constraints under which it must operate.

It does not prescribe a final technical implementation.

Subsequent technical planning shall evaluate:

- Programming language.
- Desktop interface framework.
- Image-decoding libraries.
- RAW-processing libraries.
- Sharpness-analysis methods.
- Noise-aware analysis methods.
- Image-similarity algorithms.
- Exact duplicate detection methods.
- Asset-pairing strategies.
- Local data-storage technologies.
- Background-processing architecture.
- Memory-management strategies.
- Session-management architecture.
- Testing frameworks.
- Packaging and distribution tools.
- Dependency-management strategies.
- Security considerations.
- Licensing implications.

Technology selections should prioritize:

1. Correctness.
2. Original-file safety.
3. Reliability.
4. Maintainability.
5. Privacy.
6. Compatibility.
7. Performance.
8. Development simplicity.
9. Cost efficiency.
10. Extensibility.

The simplest technically appropriate solution should be preferred over unnecessary architectural complexity.

Technical feasibility must be validated rather than assumed.

---

## 22. AI-Assisted Development Constraints

The project will be developed with AI-assisted software development tools.

The product owner is beginning without substantial programming experience.

AI-generated implementation work shall therefore prioritize understandable, maintainable, and verifiable solutions.

Development agents should:

- Treat this PRD as the authoritative product-requirements baseline.
- Identify ambiguities and conflicting requirements.
- Distinguish confirmed requirements from implementation assumptions.
- Avoid silently expanding product scope.
- Avoid unnecessary architectural complexity.
- Document significant technical decisions.
- Explain consequential technical choices in accessible language.
- Use verified dependency documentation.
- Avoid inventing unsupported APIs or library capabilities.
- Implement appropriate automated tests.
- Report actual test outcomes accurately.
- Distinguish completed functionality from planned functionality.
- Avoid claiming that untested functionality is reliable.
- Preserve established functionality when introducing changes.
- Identify security and data-integrity implications.
- Avoid destructive operations involving original photographs.
- Request product-owner approval for material changes to product requirements.

The specific development methodology and execution workflow shall be established separately by the product owner.

---

## 23. Requirements Traceability

Each functional and non-functional requirement should be traceable to relevant:

- Technical design decisions.
- Implementation components.
- Automated tests.
- Manual validation procedures.
- Development milestones.
- Acceptance criteria.

Requirements shall not be marked complete solely because implementation code exists.

Completion requires appropriate verification.

Changes to requirements should be documented and reviewed before being incorporated into the authoritative product specification.

---

## 24. Assumptions and Open Decisions

### 24.1 Current Working Assumptions

- The initial operating system is Windows.
- The initial camera is the Canon EOS Rebel T7.
- The primary image formats are JPEG and Canon CR2 RAW.
- Typical event collections contain approximately 1,000 photographic assets.
- The user performs creative editing in separate software.
- The initial product focuses on pre-editing rather than creative editing.
- Core processing occurs locally.
- The user retains final selection authority.
- Original photographs remain unchanged.
- Associated RAW/JPEG files are exported together by default.
- The initial product is intended primarily for personal use.

### 24.2 Decisions Requiring Technical Validation or Product-Owner Approval

| Decision | Status |
|---|---|
| Final application name | Undecided |
| Supported Windows versions | Pending |
| Available development hardware | Pending |
| Minimum hardware requirements | Pending |
| Preferred external image-editing software | Pending |
| Final programming language | Pending technical planning |
| Final desktop interface framework | Pending technical planning |
| RAW-decoding strategy | Pending technical validation |
| Clarity-analysis method | Pending technical validation |
| Similarity-analysis method | Pending technical validation |
| RAW/JPEG pairing strategy | Pending technical validation |
| Default clarity threshold | Pending calibration |
| Default similarity threshold | Pending calibration |
| Final accuracy acceptance thresholds | Pending validation |
| Final processing-time targets | Pending benchmarking |
| Session-storage implementation | Pending technical planning |
| Default export-directory organization | Pending |
| Sidecar-file handling details | Pending |
| Installation and distribution method | Pending technical planning |
| Application licensing | Pending |
| Future public distribution | Undecided |

These open decisions do not prevent initial technical planning.

However, consequential assumptions must be documented and resolved before implementing dependent functionality or declaring production readiness.

---

## 25. Product Acceptance Criteria

PreEdit shall be considered successful when the product owner can:

1. Launch the application on a supported Windows computer.
2. Select a representative church photography directory.
3. Discover supported JPEG and Canon CR2 photographs.
4. Identify associated RAW/JPEG photographic assets.
5. Analyze photographs for technical clarity.
6. Identify exact duplicate photographs.
7. Identify and group probable near-duplicate photographs.
8. Review automated recommendations.
9. Compare similar photographs.
10. Inspect photographs at sufficient magnification.
11. Override any automated recommendation.
12. Retain multiple photographs from a similarity group.
13. Approve a final photographic selection.
14. Export approved photographic assets to a separate directory.
15. Verify successful export results.
16. Continue creative editing using external software.
17. Complete the workflow without unintended changes to original photographs.
18. Complete the core workflow without internet access.
19. Demonstrate meaningful time savings relative to manual pre-editing.
20. Operate the application without requiring programming knowledge.

All applicable release-blocking conditions must be resolved before final acceptance.

---

## 26. Definition of Done

A feature shall be considered complete when:

- Its applicable requirements are implemented.
- Its expected behavior is documented.
- Relevant automated tests pass.
- Relevant manual validation is completed.
- Foreseeable failure conditions are handled.
- Original-file safety requirements remain satisfied.
- Privacy requirements remain satisfied.
- Existing functionality is not unintentionally broken.
- Known limitations are documented.
- Applicable acceptance criteria are met.

The product shall be considered complete for its initial production release when:

- All essential P0 requirements are satisfied.
- All P1 requirements necessary for the intended RAW/JPEG photography workflow are satisfied.
- Deferred requirements are explicitly documented.
- Representative end-to-end testing is completed.
- Original-file integrity is verified.
- Export integrity is verified.
- Accuracy and performance are evaluated.
- Installation and usage instructions are available.
- Release-blocking defects are resolved.
- The product owner approves the release.

---

## 27. Final Product Statement

PreEdit exists to assist photographers, not replace them.

Its purpose is to reduce repetitive technical work while preserving creative freedom, privacy, original photographs, and human judgment.

The application shall prioritize reliability over unnecessary sophistication, preservation over aggressive exclusion, and measurable improvements over unverified claims.

Success shall ultimately be determined by the application's ability to safely return valuable time to the photographer.

---

**End of Product Requirements Document**

**Version:** 1.0.0

**Status:** Pending Product Owner Approval