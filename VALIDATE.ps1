$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Errors = @()

if (-not (Test-Path (Join-Path $Root "CLAUDE.md"))) { $Errors += "Missing CLAUDE.md" }
foreach ($Dir in @("agents", "rules", "skills")) {
    if (-not (Test-Path (Join-Path $Root $Dir))) { $Errors += "Missing directory: $Dir" }
}
$AgentFiles = @(Get-ChildItem (Join-Path $Root "agents") -Filter "*.md" -File)
$SkillFiles = @(Get-ChildItem (Join-Path $Root "skills") -Filter "SKILL.md" -Recurse -File)
$RuleFiles = @(Get-ChildItem (Join-Path $Root "rules") -Filter "*.md" -File)
try { Get-Content (Join-Path $Root "settings.json") -Raw | ConvertFrom-Json | Out-Null }
catch { $Errors += "settings.json is not valid JSON: $($_.Exception.Message)" }

foreach ($File in $AgentFiles) {
    $Lines = Get-Content $File.FullName
    $ClosingIndex = -1
    if ($Lines.Count -gt 1 -and $Lines[0].Trim() -eq "---") {
        for ($i = 1; $i -lt $Lines.Count; $i++) {
            if ($Lines[$i].Trim() -eq "---") { $ClosingIndex = $i; break }
        }
    }
    $Frontmatter = if ($ClosingIndex -gt 0) { $Lines[1..($ClosingIndex - 1)] -join "`n" } else { "" }
    if ($ClosingIndex -lt 0 -or $Frontmatter -notmatch "(?m)^name:\s*\S+" -or $Frontmatter -notmatch "(?m)^description:\s*.+") {
        $Errors += "Invalid agent frontmatter: $($File.Name)"
    }
}
foreach ($File in $SkillFiles) {
    $Lines = Get-Content $File.FullName
    $ClosingIndex = -1
    if ($Lines.Count -gt 1 -and $Lines[0].Trim() -eq "---") {
        for ($i = 1; $i -lt $Lines.Count; $i++) {
            if ($Lines[$i].Trim() -eq "---") { $ClosingIndex = $i; break }
        }
    }
    $Frontmatter = if ($ClosingIndex -gt 0) { $Lines[1..($ClosingIndex - 1)] -join "`n" } else { "" }
    if ($ClosingIndex -lt 0 -or $Frontmatter -notmatch "(?m)^name:\s*\S+" -or $Frontmatter -notmatch "(?m)^description:\s*.+") {
        $Errors += "Invalid skill frontmatter: $($File.FullName)"
    }
}
if ($Errors.Count -gt 0) {
    $Errors | ForEach-Object { Write-Error $_ }
    exit 1
}
Write-Host "Static pack checks passed."
Write-Host "Agents: $($AgentFiles.Count) | Rules: $($RuleFiles.Count) | Skills: $($SkillFiles.Count)"
Write-Host "This does not replace Claude Code runtime validation (/agents, /doctor)."
