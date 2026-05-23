# Bootstrap PowerShell script for applying the Global AI Policy

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$TargetRepoPath
)

# Resolve full path
$TargetRepoPath = Resolve-Path -Path $TargetRepoPath

# Define source paths (relative to this script)
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TemplateDir = Join-Path $ScriptDir "..\template"

# Ensure target exists
if (-not (Test-Path $TargetRepoPath)) {
    Write-Error "Target repository path does not exist: $TargetRepoPath"
    exit 1
}

# 1. Copy policy files
Write-Host "Copying Global AI Policy files..."
Copy-Item -Path (Join-Path $TemplateDir "GLOBAL_AI_POLICY.md") -Destination (Join-Path $TargetRepoPath "GLOBAL_AI_POLICY.md") -Force
Copy-Item -Path (Join-Path $TemplateDir "README.md") -Destination (Join-Path $TargetRepoPath "POLICY_README.md") -Force

# 2. Create standard directories if missing
$dirs = @("src", "tests", ".github/workflows")
foreach ($d in $dirs) {
    $full = Join-Path $TargetRepoPath $d
    if (-not (Test-Path $full)) {
        New-Item -ItemType Directory -Path $full | Out-Null
        Write-Host "Created directory: $full"
    }
}

# 3. Copy CI workflow
Copy-Item -Path (Join-Path $TemplateDir "policy-check.yml") -Destination (Join-Path $TargetRepoPath ".github/workflows/policy-check.yml") -Force

# 4. Copy lint config
Copy-Item -Path (Join-Path $TemplateDir "psrlintrc.json") -Destination (Join-Path $TargetRepoPath ".psrlintrc.json") -Force

# 5. Add sample test file
Copy-Item -Path (Join-Path $TemplateDir "Template.Tests.ps1") -Destination (Join-Path $TargetRepoPath "tests/Template.Tests.ps1") -Force

# 6. Add VERSION file (semantic version 1.0.0)
$versionPath = Join-Path $TargetRepoPath "VERSION"
"1.0.0" | Set-Content -Path $versionPath -Encoding UTF8 -Force

# 7. Git commit (if repo is a git repo)
if (Test-Path (Join-Path $TargetRepoPath ".git")) {
    Push-Location $TargetRepoPath
    git add .
    git commit -m "Apply Global AI Policy – add policy file, CI workflow, lint config, tests, and version"
    Pop-Location
    Write-Host "Committed policy changes to git."
} else {
    Write-Host "No git repository detected; changes are staged locally."
}

Write-Host 'Bootstrap completed successfully.'
