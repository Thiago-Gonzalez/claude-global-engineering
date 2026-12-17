$ErrorActionPreference = "Stop"
$SourceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetRoot = Join-Path $HOME ".claude"
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$BackupRoot = Join-Path $HOME ".claude-backups\engineering-pack-$Timestamp"

Write-Host "Installing Claude Code global engineering pack..."
New-Item -ItemType Directory -Force -Path $TargetRoot | Out-Null

$Items = @("CLAUDE.md", "agents", "rules", "skills")
foreach ($Item in $Items) {
    $Source = Join-Path $SourceRoot $Item
    $Target = Join-Path $TargetRoot $Item
    if (-not (Test-Path $Source)) { throw "Missing package item: $Source" }

    if (Test-Path $Target) {
        $Backup = Join-Path $BackupRoot $Item
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Backup) | Out-Null
        Copy-Item -Path $Target -Destination $Backup -Recurse -Force
        Write-Host "Backed up existing: $Target"
    }
    Copy-Item -Path $Source -Destination $Target -Recurse -Force
    Write-Host "Installed: $Target"
}

# Merge only the package's safe defaults; preserve existing settings and user-specific configuration.
$PackageSettingsPath = Join-Path $SourceRoot "settings.json"
$TargetSettingsPath = Join-Path $TargetRoot "settings.json"
if (Test-Path $TargetSettingsPath) {
    $Backup = Join-Path $BackupRoot "settings.json"
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Backup) | Out-Null
    Copy-Item $TargetSettingsPath $Backup -Force
    $Existing = Get-Content $TargetSettingsPath -Raw | ConvertFrom-Json
    $Package = Get-Content $PackageSettingsPath -Raw | ConvertFrom-Json
    if (-not $Existing.permissions) { $Existing | Add-Member -NotePropertyName permissions -NotePropertyValue $Package.permissions }
    if (-not $Existing.hooks) { $Existing | Add-Member -NotePropertyName hooks -NotePropertyValue @{} }
    $Existing | ConvertTo-Json -Depth 100 | Set-Content -Encoding UTF8 $TargetSettingsPath
    Write-Host "Preserved and minimally merged existing settings.json"
} else {
    Copy-Item $PackageSettingsPath $TargetSettingsPath
    Write-Host "Installed: $TargetSettingsPath"
}

Write-Host ""
Write-Host "Installation completed."
Write-Host "Backup location (if existing files were replaced): $BackupRoot"
Write-Host "Next: open a terminal and run 'claude', then use /agents and /doctor."
