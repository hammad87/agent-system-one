# auto-commit.ps1
# Checks for uncommitted changes and auto-commits with a timestamp.
# Run on VS Code folder open via .vscode/tasks.json "Agent: Auto Commit" task.

$AgentRoot = $PSScriptRoot | Split-Path -Parent

Set-Location $AgentRoot

# Check for any changes (staged, unstaged, or untracked)
$status = git status --porcelain 2>&1

if (-not $status) {
    # No changes — nothing to commit, exit silently
    exit 0
}

# Changes exist — stage everything and commit
git add -A | Out-Null

$timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
$commitMsg = "Auto: $timestamp"

git commit -m $commitMsg | Out-Null

Write-Host "Auto-committed: $commitMsg"
