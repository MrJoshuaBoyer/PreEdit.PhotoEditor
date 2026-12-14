# Phase 00 gate

| Tasks | Evidence or remaining work |
|---|---|
| 00-01 | The product owner confirmed that [PRD v1.0.0](prd.md) was cleared before Phase 00. It is the approved requirements baseline. |
| 00-02 | The product owner confirmed that [Plan v1.0.0](plan.md) was cleared before Phase 00. It is the approved implementation baseline. |
| 00-03, 00-05–00-07 | [Windows setup](../README.md), [workflow](development.md), and repository documents. Check the feature branch and origin when verifying the PR. |
| 00-04 | [Windows and hardware inventory](environment.md). |
| 00-08 | [Repository exclusions](../.gitignore) and [verification procedure](testing.md). |
| 00-09 | [Initial traceability register](traceability.md) aligned to the approved baseline. |
| 00-10 | [Testing and verification conventions](testing.md). |
| 00-11 | The [isolated synthetic JPEG dataset](testing.md) satisfies the Phase 00 dataset requirement. See the testing notes for the two camera-specific checks to schedule as authorized samples become available. |
| 00-12 | [Defect and requirements-change procedures](development.md). |

Approval evidence is the product owner's confirmation in the Phase 00 handoff conversation that both supplied documents had been cleared before this step. The source documents retain their original status labels. This record captures their confirmed approval for Phase 00.

## Initial verification

- The documented fixture command succeeded on the [Windows development machine](environment.md). All three JPEGs decoded at 160 × 120 pixels. The duplicate matched the source SHA-256, and the alternate produced a different hash.
- `git check-ignore -v` matched the actual local handoff, fixture paths, JPG and CR2 samples, a local environment file, a cache path, and generated build output. Git reported `.local/` as ignored.
- The working branch is `phase-00/project-initialization`. The `origin` fetch and push URLs both point to `MrJoshuaBoyer/PreEdit.PhotoEditor`.
