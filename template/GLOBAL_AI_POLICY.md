# Global AI Policy – PowerShell Primeiro (and Bash for Unix)

## Objective
Ensure that **all mechanical, repetitive tasks** (e.g., file manipulation, backups, linting, testing, deployments) are performed via native shell scripts (PowerShell on Windows, Bash on Unix) instead of ad‑hoc AI‑generated code. This reduces AI token consumption, improves consistency, and provides a single source of truth for automation.

## Scope
- Applies to every AI‑generated project (Codex, Claude, CodeX, etc.).
- Enforced through a CI policy check that fails builds when prohibited commands are detected.
- Supports both Windows (PowerShell) and Unix (Bash) environments.

## Rules
1. **PowerShell Primeiro** – On Windows, any task that can be expressed in PowerShell must be implemented as a `.ps1` script and invoked from the pipeline.
2. **Bash Primeiro** – On Unix/Linux/macOS, the equivalent tasks must be implemented as a `.sh` script.
3. **Prohibited Commands** – Direct usage of `npm install`, `npm run build`, `node_modules`, `dist`, `logs`, or any other heavy tooling that does not run via the provided scripts is disallowed.
4. **Versioning** – Every change to the policy must increment the `VERSION` file (semantic versioning).
5. **Documentation** – Each repository must contain this policy file and a `README` explaining how to bootstrap the policy.

## Benefits
- **Cost Reduction** – Expected ≥ 65 % token savings for mechanical steps.
- **Scalability** – Centralized policy can be applied to any number of repositories with a single bootstrap script.
- **Compliance** – Automated CI enforcement guarantees adherence.

## How to Apply
Run the provided `bootstrap.ps1` (Windows) or `bootstrap.sh` (Unix) from the root of your repository. The script copies this policy, sets up linting, testing, and CI enforcement.
