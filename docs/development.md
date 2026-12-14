# Development workflow

## Branches and review

Start each phase or fix from current `main` on a descriptive branch, such as `phase-00/project-initialization` or `fix/export-error-message`. For a fresh task with a clean working tree, run `git switch main`, `git pull --ff-only`, and `git switch -c <branch>`, replacing `<branch>` with the branch name. Review existing local changes before switching branches.

Make focused commits with descriptive, imperative summaries. Before committing, review `git status --short`, `git diff --cached --name-status`, and `git diff --cached` for unrelated changes, private data, and secrets. Use `git push -u origin HEAD` to publish the branch. Open a pull request against `main` with the purpose, relevant task and requirement IDs, verification results, and remaining issues. Use a draft while a phase gate remains open. Keep the PR open for review before merging.

## Decisions and dependencies

Record significant technical decisions in `docs/decisions/` when they are made. Include the date, status, context, options, evidence, decision, trade-offs, and requirement IDs. Version dependency declarations and lockfiles once a toolchain is selected. For each proposed dependency, document its purpose and review compatibility, security, maintenance, and licensing. Phase 01 evaluates the application stack and its dependencies.

## Defects

Use a GitHub issue or the project's existing issue tracker. Include the build or commit, Windows version, severity and user impact, minimal reproduction steps, expected and actual behavior, and sanitized evidence. Link related requirements and PRs. Close the defect after verifying the fix against the reproduction steps and recording the outcome. For fixes to established behavior, add a regression test when practical.

## Changes to requirements

Record the proposed change, reason, affected requirement IDs and phases, and impact on privacy, data integrity, and verification. Obtain product-owner approval for material changes and record the evidence in the issue or PR. Update the affected baseline text and traceability entries together through a reviewed PR.
