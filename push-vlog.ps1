param(
  [string]$Message = "Update Vlog site",
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$RepoRoot = if ($PSScriptRoot) {
  $PSScriptRoot
} else {
  Split-Path -Parent $MyInvocation.MyCommand.Path
}

Set-Location $RepoRoot

Write-Host "Repo: $RepoRoot"
Write-Host "Branch:"
git branch --show-current
Write-Host "Remote:"
git remote -v
Write-Host "Status before staging:"
git status --short --branch

if ($DryRun) {
  $worktreeChanges = git status --short
  if (-not $worktreeChanges) {
    Write-Host "No changes to commit."
    exit 0
  }

  Write-Host "Dry run changes:"
  $worktreeChanges | ForEach-Object { Write-Host " - $_" }
  Write-Host "Dry run only. No staging, commit, or push was performed."
  exit 0
}

git add -A

$changes = git diff --cached --name-only
if (-not $changes) {
  Write-Host "No changes to commit."
  exit 0
}

Write-Host "Staged files:"
$changes | ForEach-Object { Write-Host " - $_" }

git commit -m $Message
git push

Write-Host "Pushed. Cloudflare Workers Git integration should deploy from GitHub."
