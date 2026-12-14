# Phase 00 requirements traceability

[PRD v1.0.0](prd.md) defines the requirements. [Plan v1.0.0](plan.md) §00 defines the phase tasks and gate. A foundation entry covers the Phase 00 deliverable. Requirements that depend on application behavior remain open until the applicable checks pass.

| PRD reference | Phase and deliverable | Verification | Status |
|---|---|---|---|
| NFR-026 | 00 · [Test data policy and fixtures](testing.md) | Inspect generated fixtures, ignore results, and Git contents | Phase 00 foundation |
| NFR-047 | 00 · [Dependency conventions](development.md) | Review policy now and inspect versioned dependency declarations after stack selection | Application dependencies pending |
| NFR-048 | 00 · [Git workflow](development.md) | Verify remote, feature branch, and PR base | Phase 00 foundation |
| NFR-049 | 00 · [Decision documentation](development.md) | Review decision record convention and check consequential decisions in later PRs | Convention established |
| NFR-050 | 00 · [Testing conventions](testing.md) | Verify fixture preconditions now and run application regression tests as behavior is added | Application regression coverage pending |
| NFR-051 | 00–01 · [Dependency review criteria](development.md) | Review documented criteria now and use feasibility evidence to assess candidates in Phase 01 | Candidate evaluation pending |
| NFR-052 | 00 onward · [Windows setup](../README.md) | Run documented fixture command now and verify app setup and execution when available | App setup and execution pending |
| NFR-056 | 00 · [Exclusions](../.gitignore) and [staged review](development.md) | Run ignore checks and inspect staged and committed paths | Phase 00 foundation |
| §15.4 | 00 · [Development data policy](testing.md) | Verify synthetic provenance and isolated storage | Synthetic dataset verified for Phase 00. Camera-specific validation is tracked in Phase 01 |
| §21 | 01 · [Feasibility and architecture](plan.md) | Review Phase 01 evidence and architecture decisions | Deferred by plan |
| §22 | 00 onward · [Branch, review, and change procedures](development.md) | Compare the PR scope and evidence with the plan | Phase 00 foundation |
| §23 | 00 onward · This register | Review entries against PRD IDs, plan milestones, and verification evidence | Initial register established |
