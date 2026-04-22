# Windows Task Scheduler setup for scheduled morning brief + evening wrap.
#
# Usage (from repo root, elevated PowerShell):
#     powershell -ExecutionPolicy Bypass -File .\scripts\install-task-scheduler.ps1
#
# Uninstall:
#     powershell -ExecutionPolicy Bypass -File .\scripts\install-task-scheduler.ps1 -Uninstall
#
# Notes:
#  - Runs as the current user. No admin elevation required for per-user tasks.
#  - These tasks invoke `claude.exe` directly (not bash), so they work without WSL/Git Bash.
#  - If you also want a persistent-mode terminal that auto-launches at logon,
#    see scripts/README.md (that is a different mechanism; this script is only for
#    scheduled brief/wrap runs).

[CmdletBinding()]
param(
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'

# ---- edit these if you want different times ----
$MorningTime = '06:30'
$EveningTime = '21:00'
# -------------------------------------------------

$RepoDir = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$LogFile = Join-Path $RepoDir 'logs\scheduled.log'

$TaskMorning = 'PersonalAssistant-MorningBrief'
$TaskEvening = 'PersonalAssistant-EveningWrap'

function Remove-TaskIfExists($name) {
    $existing = Get-ScheduledTask -TaskName $name -ErrorAction SilentlyContinue
    if ($existing) {
        Unregister-ScheduledTask -TaskName $name -Confirm:$false
        Write-Host "removed task: $name"
    }
}

if ($Uninstall) {
    Remove-TaskIfExists $TaskMorning
    Remove-TaskIfExists $TaskEvening
    Write-Host 'uninstall complete.'
    exit 0
}

# Locate claude.exe
$ClaudeCmd = (Get-Command claude.exe -ErrorAction SilentlyContinue)
if (-not $ClaudeCmd) {
    $ClaudeCmd = (Get-Command claude -ErrorAction SilentlyContinue)
}
if (-not $ClaudeCmd) {
    Write-Error "Could not find 'claude' on PATH. Install Claude Code first, or run 'claude --version' to verify it's accessible."
    exit 1
}
$ClaudeExe = $ClaudeCmd.Source

function Install-Task($name, $time, $promptArg) {
    Remove-TaskIfExists $name

    # Wrap the invocation in powershell so we can append to the log file.
    $psCmd = "Set-Location -Path '$RepoDir'; & '$ClaudeExe' -p '$promptArg' --permission-mode acceptEdits *>> '$LogFile'"
    $encoded = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($psCmd))

    $action = New-ScheduledTaskAction `
        -Execute 'powershell.exe' `
        -Argument "-NoProfile -NonInteractive -WindowStyle Hidden -EncodedCommand $encoded" `
        -WorkingDirectory $RepoDir

    $trigger = New-ScheduledTaskTrigger -Daily -At $time
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

    Register-ScheduledTask -TaskName $name -Action $action -Trigger $trigger -Settings $settings -Force | Out-Null
    Write-Host "installed: $name @ $time (local)"
}

New-Item -ItemType Directory -Force -Path (Join-Path $RepoDir 'logs') | Out-Null

Install-Task $TaskMorning $MorningTime '/brief'
Install-Task $TaskEvening $EveningTime '/wrap'

Write-Host ''
Write-Host "Logs will land in: $LogFile"
Write-Host "View tasks:        Get-ScheduledTask -TaskName 'PersonalAssistant-*'"
Write-Host "Uninstall:         powershell -File .\scripts\install-task-scheduler.ps1 -Uninstall"
