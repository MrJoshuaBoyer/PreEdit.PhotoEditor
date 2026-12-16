# Phase 01 — Task 01-09: Exact Duplicate Feasibility Test

## Purpose

Demonstrate exact file-content duplicate identification without choosing the application programming language or desktop framework. This is an isolated feasibility test, **not** a complete duplicate-detection engine, near-duplicate detector, or Phase 01 gate approval.

**Dependencies:** Phase 00 only. **Requirements referenced:** FR-037, NFR-001–NFR-004, NFR-007–NFR-008 (where relevant to future implementation), and PRD duplicate-analysis testing expectations.

## Inputs and expected results

The existing Phase 00 generator creates three 160 × 120 synthetic JPEGs in an ignored `.local/test-data/phase-00-<id>/` directory:

| File | Expected interpretation |
|---|---|
| `pattern.jpg` | Original fixture |
| `pattern-copy.jpg` | Exact byte-for-byte duplicate of `pattern.jpg` |
| `alternate.jpg` | Different file, not a duplicate of either pattern file |

The test uses SHA-256 file-content hashes followed by a byte-for-byte comparison for matching hashes. It also checks that the fixture hashes are unchanged after the test. It **does not** change, move, or delete files.

## Execute on Windows

From the repository root:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Test-Phase01ExactDuplicates.ps1
```

By default, the script generates a fresh synthetic dataset. To test a previously generated fixture set:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Test-Phase01ExactDuplicates.ps1 -DatasetDirectory '.\.local\test-data\phase-00-<id>'
```

The script exits with an error if any assertion fails. A successful run reports four individual PASS checks and an overall PASS summary.

## Recording the verification

When executed, record the actual command, Windows and PowerShell versions, date, output, and pass/fail result in the Phase 01 feasibility notes or pull request. Do not mark this test as executed merely because the script was committed.

## Limitations and follow-up

- A three-file synthetic dataset is a proof of concept only, not comprehensive FR-037 validation.
- This checks **exact file duplicates**, not visually similar photos or RAW/JPEG pairs.
- Larger-file performance, filename collisions, unreadable inputs, and batch scalability remain untested.
- Canon CR2 decoding (01-04) and real-camera RAW/JPEG pairing are **not prerequisites** for task 01-09. They remain required for dependent Phase 01 activities and its eventual gate.
- Architecture and framework selection are deliberately outside the scope of this test.
