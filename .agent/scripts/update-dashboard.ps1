# update-dashboard.ps1
# Reads agent memory files and updates const AGENT_DATA in dashboard/index.html.
# Run via VS Code task "Agent: Update Dashboard" or manually after sessions.

$AgentRoot = $PSScriptRoot | Split-Path -Parent
$DashboardFile = Join-Path $AgentRoot 'dashboard\index.html'
$LogFile = Join-Path $AgentRoot '.github\memory\log.md'
$IndexFile = Join-Path $AgentRoot '.github\memory\index.md'
$ProfileFile = Join-Path $AgentRoot '.github\user-profile\profile.md'
$IdentityFile = Join-Path $AgentRoot '.github\identity.md'
$ProjectsReadme = Join-Path $AgentRoot 'workspace\projects\README.md'
$KGIndex = Join-Path $AgentRoot 'knowledge-graph\index.md'
$SkillsRegistry = Join-Path $AgentRoot '.github\skills\_REGISTRY.md'

# --- Read agent name ---
$agentName = 'Unconfigured Agent'
if (Test-Path $IdentityFile) {
    $identityContent = Get-Content $IdentityFile -Raw
    if ($identityContent -match 'Name:\s*(.+)') {
        $nameVal = $Matches[1].Trim()
        if ($nameVal -ne '[SET ON FIRST RUN]') {
            $agentName = $nameVal
        }
    }
}

# --- Read status from profile ---
$agentStatus = 'UNCONFIGURED'
if (Test-Path $ProfileFile) {
    $profileContent = Get-Content $ProfileFile -Raw
    if ($profileContent -match 'STATUS:\s*(\w+)') {
        $agentStatus = $Matches[1].Trim()
    }
}

# --- Read last session date from log.md (first ## YYYY-MM-DD line) ---
$lastSession = 'Never'
if (Test-Path $LogFile) {
    $logContent = Get-Content $LogFile
    foreach ($line in $logContent) {
        if ($line -match '^## (\d{4}-\d{2}-\d{2})') {
            $lastSession = $Matches[1]
            break
        }
    }
}

# --- Count active projects ---
$projectCount = 0
if (Test-Path $ProjectsReadme) {
    $projectContent = Get-Content $ProjectsReadme -Raw
    # Count rows in the active projects table (skip header rows and "none yet" row)
    $projectMatches = [regex]::Matches($projectContent, '^\| (?!\*\(none)(?!Project)[^\|]+\|', [System.Text.RegularExpressions.RegexOptions]::Multiline)
    $projectCount = $projectMatches.Count
}

# --- Count knowledge graph nodes ---
$nodeCount = 0
if (Test-Path $KGIndex) {
    $kgContent = Get-Content $KGIndex -Raw
    $nodeMatches = [regex]::Matches($kgContent, '^\| (?!\*\(none)(?!Name)[^\|]+\|', [System.Text.RegularExpressions.RegexOptions]::Multiline)
    $nodeCount = $nodeMatches.Count
}

# --- Count skills ---
$skillCount = 0
if (Test-Path $SkillsRegistry) {
    $skillDirs = Get-ChildItem -Path (Join-Path $AgentRoot '.github\skills') -Recurse -Filter 'SKILL.md'
    $skillCount = $skillDirs.Count
}

# --- Read recent log entries (last 5 entries from log.md) ---
$recentTasks = @()
if (Test-Path $LogFile) {
    $logLines = Get-Content $LogFile
    $inEntry = $false
    $currentEntry = @()
    foreach ($line in $logLines) {
        if ($line -match '^## \d{4}-\d{2}-\d{2}') {
            if ($currentEntry.Count -gt 0 -and $recentTasks.Count -lt 5) {
                $recentTasks += ($currentEntry -join ' ').Trim()
            }
            $currentEntry = @($line -replace '^## ', '')
            $inEntry = $true
        } elseif ($inEntry -and $line.Trim() -ne '' -and $line -notmatch '^---') {
            $currentEntry += $line.Trim()
        }
    }
    if ($currentEntry.Count -gt 0 -and $recentTasks.Count -lt 5) {
        $recentTasks += ($currentEntry -join ' ').Trim()
    }
}

# --- Build the AGENT_DATA JS block ---
$recentTasksJson = ($recentTasks | ForEach-Object { '"' + ($_ -replace '"', '\"') + '"' }) -join ', '
$agentDataBlock = @"
    const AGENT_DATA = {
      agentName: "$agentName",
      status: "$agentStatus",
      lastSession: "$lastSession",
      projectCount: $projectCount,
      nodeCount: $nodeCount,
      skillCount: $skillCount,
      recentTasks: [$recentTasksJson]
    };
"@

# --- Update dashboard/index.html ---
if (-not (Test-Path $DashboardFile)) {
    Write-Error "Dashboard file not found: $DashboardFile"
    exit 1
}

$dashContent = Get-Content $DashboardFile -Raw

# Replace the AGENT_DATA block
$pattern = '(?s)(\s*const AGENT_DATA = \{.*?\};)'
$newContent = [regex]::Replace($dashContent, $pattern, "`n$agentDataBlock")

Set-Content -Path $DashboardFile -Value $newContent -NoNewline

Write-Host "Dashboard updated: $agentName | Status: $agentStatus | Last: $lastSession | Projects: $projectCount | Nodes: $nodeCount | Skills: $skillCount"
