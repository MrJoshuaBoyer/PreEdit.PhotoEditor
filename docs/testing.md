# Testing and verification

Use synthetic images, appropriately licensed files, or explicitly authorized test copies. Keep original photographs out of the test workspace. Store local data under `.local/` or in a separate isolated test location. Keep private photographs, identifying metadata, credentials, and production paths out of Git, issues, and pull requests.

## Phase 00 dataset

From the repository root on Windows, run the fixture generator below. The script uses Windows System.Drawing and creates a new dataset under the ignored `.local/test-data/` directory on each run.

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\New-Phase00TestDataset.ps1
```

The dataset contains `pattern.jpg`, its byte-identical copy `pattern-copy.jpg`, and a visually distinct `alternate.jpg`. The generator verifies that the three JPEG files can be decoded, that the duplicate hashes match, and that the alternate file has a different hash. The inputs are geometric patterns generated locally from repository code, with no third-party images or private metadata.

This dataset supports JPEG discovery and duplicate smoke checks. A representative authorized Canon EOS Rebel T7 CR2 and its matching JPEG are still needed for Phase 01 decoding and pairing validation. Keep authorized samples outside tracked paths and document their provenance and usage permission without identifying subjects.

## Verification conventions

- Map checks to requirement and task IDs. Record the command or manual steps, Windows environment, expected result, actual result, and any skipped or blocked checks.
- Add automated regression coverage for established behavior as the application develops. Use manual checks for behavior that requires human judgment or local setup. Record failures and follow-up issues instead of marking them as passed.
- Verify exclusions with `git check-ignore -v -- .local/plans/phase-00.md .local/test-data/sample/pattern.jpg samples/IMG_0001.CR2 .env bin/Debug/example.dll`. Inspect the staged and committed file lists separately because ignore rules do not affect files that Git already tracks.
