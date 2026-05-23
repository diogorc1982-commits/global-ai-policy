#!/usr/bin/env bash

# Bootstrap script to apply the Global AI Policy to a target repository.
# Usage: ./bootstrap.sh /path/to/your/repo

set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <target-repo-path>"
  exit 1
fi

TARGET_REPO="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}") && pwd)"
TEMPLATE_DIR="${SCRIPT_DIR}/../template"

if [[ ! -d "$TARGET_REPO" ]]; then
  echo "Error: Target repository path does not exist: $TARGET_REPO"
  exit 1
fi

# 1. Copy policy files
echo "Copying Global AI Policy files..."
cp -f "${TEMPLATE_DIR}/GLOBAL_AI_POLICY.md" "${TARGET_REPO}/GLOBAL_AI_POLICY.md"
cp -f "${TEMPLATE_DIR}/README.md" "${TARGET_REPO}/POLICY_README.md"

# 2. Create standard directories
for dir in src tests .github/workflows; do
  mkdir -p "${TARGET_REPO}/${dir}"
  echo "Ensured directory: ${TARGET_REPO}/${dir}"
done

# 3. Copy CI workflow
cp -f "${TEMPLATE_DIR}/policy-check.yml" "${TARGET_REPO}/.github/workflows/policy-check.yml"

# 4. Copy lint config (PowerShell lint config is still useful for Windows projects)
cp -f "${TEMPLATE_DIR}/psrlintrc.json" "${TARGET_REPO}/.psrlintrc.json"

# 5. Add sample test file
cp -f "${TEMPLATE_DIR}/Template.Tests.ps1" "${TARGET_REPO}/tests/Template.Tests.ps1"

# 6. Add VERSION file
echo "1.0.0" > "${TARGET_REPO}/VERSION"

# 7. Git commit if a git repository
if [[ -d "${TARGET_REPO}/.git" ]]; then
  (cd "$TARGET_REPO" && git add . && git commit -m "Apply Global AI Policy – add policy file, CI workflow, lint config, tests, and version")
  echo "Committed policy changes to git."
else
  echo "No git repository detected in $TARGET_REPO; changes are staged locally."
fi

echo "Bootstrap completed successfully."
