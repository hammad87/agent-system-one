# backup-chats.ps1
# Collects VS Code Copilot chat JSONL transcripts and converts to Markdown backups.
# Optionally also saves raw JSONL (if user chose "both" during first-run Q7).
#
# Output:
#   .github/chats/          <- Markdown (human-readable, always)
#   .github/chats-json/     <- Raw JSONL (machine-readable, only if format = both)
#
# Must be run with pwsh.exe (PowerShell 7+), not powershell.exe.
# Run automatically on VS Code folder open via "Agent: Backup Chats" task.

#Requires -Version 7

$AgentRoot = $PSScriptRoot | Split-Path -Parent
$AppData = $env:APPDATA
$WorkspaceStoragePath = Join-Path $AppData 'Code\User\workspaceStorage'

# ── Determine backup format from user-profile/profile.md ──────────────────────
$ProfileFile = Join-Path $AgentRoot '.github\user-profile\profile.md'
$BackupFormat = 'both'  # default: both

if (Test-Path $ProfileFile) {
    $profileContent = Get-Content $ProfileFile -Raw
    if ($profileContent -match 'Chat Backup Format:\s*(markdown|both)') {
        $BackupFormat = $Matches[1].Trim().ToLower()
    }
}

$MarkdownDir = Join-Path $AgentRoot '.github\chats'
$JsonDir     = Join-Path $AgentRoot '.github\chats-json'

New-Item -ItemType Directory -Force -Path $MarkdownDir | Out-Null
if ($BackupFormat -eq 'both') {
    New-Item -ItemType Directory -Force -Path $JsonDir | Out-Null
}

# Find all JSONL transcript files across all workspace storage hashes
$transcriptFiles = Get-ChildItem -Path $WorkspaceStoragePath -Recurse -Filter '*.jsonl' -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -match 'GitHub\.copilot-chat[/\\]transcripts' }

if (-not $transcriptFiles) {
    Write-Host "No JSONL transcript files found."
    exit 0
}

$converted = 0
$skipped = 0

foreach ($file in $transcriptFiles) {
    try {
        $rawContent = Get-Content $file.FullName -Raw -ErrorAction Stop
        $lines = $rawContent -split "`n" | Where-Object { $_.Trim() -ne '' }

        if (-not $lines) { continue }

        # Parse JSONL lines
        $messages = @()
        $sessionTitle = $null
        $lastTimestamp = $null

        foreach ($line in $lines) {
            try {
                $entry = $line | ConvertFrom-Json -ErrorAction Stop

                # Try to extract title
                if (-not $sessionTitle -and $entry.title) {
                    $sessionTitle = $entry.title
                }

                # Extract user messages
                if ($entry.type -eq 'user' -and $entry.message) {
                    $ts = $null
                    if ($entry.timestamp) { $ts = [DateTimeOffset]::FromUnixTimeMilliseconds($entry.timestamp).ToString('yyyy-MM-dd HH:mm') }
                    $messages += [PSCustomObject]@{ Role = 'User'; Content = $entry.message; Timestamp = $ts; Raw = $line }
                    $lastTimestamp = $entry.timestamp
                }

                # Extract assistant messages
                if ($entry.type -eq 'response' -and $entry.message) {
                    $messages += [PSCustomObject]@{ Role = 'Copilot'; Content = $entry.message; Timestamp = $null; Raw = $line }
                }
            } catch {
                # Skip malformed lines
            }
        }

        if ($messages.Count -eq 0) { $skipped++; continue }

        # Determine date prefix
        $datePrefix = 'no-date'
        if ($lastTimestamp) {
            $datePrefix = [DateTimeOffset]::FromUnixTimeMilliseconds($lastTimestamp).ToString('yyyy-MM-dd')
        }

        # Sanitize title for filename
        $safeTitle = if ($sessionTitle) {
            $sessionTitle -replace '[\\/:*?"<>|]', '-' -replace '\s+', ' '
        } else {
            $file.BaseName
        }
        $safeTitle = $safeTitle.Substring(0, [Math]::Min(60, $safeTitle.Length)).Trim()

        $mdFile   = Join-Path $MarkdownDir "$datePrefix - $safeTitle.md"
        $jsonFile = Join-Path $JsonDir "$datePrefix - $safeTitle.jsonl"

        # Skip if both outputs already exist
        $mdExists   = Test-Path $mdFile
        $jsonExists = ($BackupFormat -eq 'both') -and (Test-Path $jsonFile)
        if ($mdExists -and ($BackupFormat -ne 'both' -or $jsonExists)) { $skipped++; continue }

        # ── Write Markdown ───────────────────────────────────────────────────
        if (-not $mdExists) {
        $sb = [System.Text.StringBuilder]::new()
        [void]$sb.AppendLine("# $safeTitle")
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("**Date:** $datePrefix")
        [void]$sb.AppendLine("**Source:** $($file.FullName)")
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("---")
        [void]$sb.AppendLine("")

        $turnNum = 1
        for ($i = 0; $i -lt $messages.Count; $i++) {
            $msg = $messages[$i]
            if ($msg.Role -eq 'User') {
                [void]$sb.AppendLine("## Turn $turnNum")
                [void]$sb.AppendLine("")
                if ($msg.Timestamp) { [void]$sb.AppendLine("*$($msg.Timestamp)*") ; [void]$sb.AppendLine("") }
                [void]$sb.AppendLine("**User:**")
                [void]$sb.AppendLine("")
                [void]$sb.AppendLine($msg.Content)
                [void]$sb.AppendLine("")
                $turnNum++
            } else {
                [void]$sb.AppendLine("**Copilot:**")
                [void]$sb.AppendLine("")
                [void]$sb.AppendLine($msg.Content)
                [void]$sb.AppendLine("")
                [void]$sb.AppendLine("---")
                [void]$sb.AppendLine("")
            }
        }

        Set-Content -Path $mdFile -Value $sb.ToString() -Encoding UTF8
        } # end if -not $mdExists

        # ── Write JSONL (if format = both) ───────────────────────────────────
        if ($BackupFormat -eq 'both' -and -not $jsonExists) {
            Copy-Item -Path $file.FullName -Destination $jsonFile -Force
        }

        $converted++

    } catch {
        Write-Warning "Failed to process $($file.FullName): $_"
    }
}

Write-Host "Chat backup complete [$BackupFormat mode]: $converted converted, $skipped skipped."
Write-Host "  Markdown → $MarkdownDir"
if ($BackupFormat -eq 'both') {
    Write-Host "  JSON     → $JsonDir"
}
