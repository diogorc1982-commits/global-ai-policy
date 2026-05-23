# Global AI Policy Template

This repository contains the **Global AI Policy** that enforces the "PowerShell Primeiro" (and Bash for Unix) rule across all AI‑generated projects.

## How to Apply the Policy
1. Clone this repository (or add it as a Git submodule) into your project.
2. Run the appropriate bootstrap script:
   - Windows: `powershell -File bootstrap/bootstrap.ps1 -TargetRepoPath <path-to-your-repo>`
   - Unix/macOS: `bash bootstrap/bootstrap.sh <path-to-your-repo>`
3. The script will copy the policy files, CI workflow, lint configuration, and sample tests into your repository and make an initial commit.

## What the Bootstrap Does
- Copies `GLOBAL_AI_POLICY.md` and a README explaining the policy.
- Creates standard directories (`src/`, `tests/`, `.github/workflows/`).
- Adds a PowerShell lint configuration (`.psrlintrc.json`).
- Adds a GitHub Actions workflow (`policy-check.yml`) that enforces the policy.
- Adds a sample Pester test (`Template.Tests.ps1`).
- Creates a `VERSION` file (starts at `1.0.0`).

## Contributing
If you need to update the policy, edit `GLOBAL_AI_POLICY.md` and bump the version in the `VERSION` file. Submit a pull request to this repository, and downstream projects can pull the latest changes via the bootstrap script.
