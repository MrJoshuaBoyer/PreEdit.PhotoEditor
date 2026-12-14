# PreEdit.PhotoEditor

PreEdit is a planned Windows desktop application for reviewing, sorting, and selecting photos before editing.

## Windows development setup

1. Install Git for Windows and verify it with `git --version`. Use PowerShell 7 or Windows PowerShell 5.1.
2. Clone the repository with `git clone https://github.com/MrJoshuaBoyer/PreEdit.PhotoEditor.git` and open the checkout with `Set-Location PreEdit.PhotoEditor`. If you already have a checkout, open it and confirm the remote with `git remote -v`.
3. Install GitHub CLI with `winget install --id GitHub.cli --exact` if you need to open PRs from the command line. In a fresh terminal, run `gh auth login`, then verify access with `gh auth status`.
4. Follow the [development workflow](docs/development.md) and [testing instructions](docs/testing.md).

Phase 00 establishes the project foundation. Application setup and execution instructions will be added once the technical approach is selected and implemented.

## Project documents

- [Product requirements](docs/prd.md)
- [Implementation plan](docs/plan.md)
- [Development environment](docs/environment.md)
- [Requirements traceability](docs/traceability.md)
- [Phase 00 gate](docs/phase-00.md)
