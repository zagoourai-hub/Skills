# Additive wrapper: installs the existing pack add-ons, then dependency-maintenance.
param(
    [string]$ProjectDir,
    [string]$Profile,
    [string]$Choice
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not $ProjectDir) { $ProjectDir = (Get-Location).Path }
if (-not (Test-Path -LiteralPath $ProjectDir -PathType Container)) {
    Write-Host "[ERROR] Folder project tidak ditemukan: $ProjectDir" -ForegroundColor Red
    exit 1
}
$ProjectDir = (Resolve-Path -LiteralPath $ProjectDir).Path

if (-not $Profile) {
    $profiles = Get-ChildItem -LiteralPath (Join-Path $ScriptDir "profiles") -Filter *.txt | Sort-Object Name
    for ($i = 0; $i -lt $profiles.Count; $i++) {
        $description = (Get-Content -LiteralPath $profiles[$i].FullName -First 1) -replace '^# Profile: ', ''
        Write-Host "  $($i + 1)) $description"
    }
    $number = [int](Read-Host "Pilih profile (nomor)")
    if ($number -lt 1 -or $number -gt $profiles.Count) { Write-Host "[ERROR] Profile tidak valid" -ForegroundColor Red; exit 1 }
    $Profile = $profiles[$number - 1].BaseName
}

if (-not $Choice) { $Choice = Read-Host "Target: 1) Claude  2) Codex/Antigravity  3) Keduanya [3]" }
if ([string]::IsNullOrWhiteSpace($Choice)) { $Choice = "3" }
if ($Choice -notin @("1", "2", "3")) { Write-Host "[ERROR] Target tidak valid" -ForegroundColor Red; exit 1 }

& (Join-Path $ScriptDir "install-plus-project-foundation.ps1") -ProjectDir $ProjectDir -Profile $Profile -Choice $Choice

$SkillSource = Join-Path $ScriptDir "core/dependency-maintenance"
if (-not (Test-Path -LiteralPath (Join-Path $SkillSource "SKILL.md"))) {
    Write-Host "[ERROR] dependency-maintenance tidak ditemukan" -ForegroundColor Red
    exit 1
}

function Install-DependencyMaintenance($Base, $Label) {
    $destination = Join-Path $ProjectDir "$Base/dependency-maintenance"
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item -Path (Join-Path $SkillSource "*") -Destination $destination -Recurse -Force
    Write-Host "  OK  dependency-maintenance -> $Label" -ForegroundColor Green
}

Write-Host "`n[Add-on] Installing dependency-maintenance for profile '$Profile'..." -ForegroundColor Green
switch ($Choice) {
    "1" { Install-DependencyMaintenance ".claude/skills" "Claude Code" }
    "2" { Install-DependencyMaintenance ".agents/skills" "Codex/Antigravity" }
    "3" { Install-DependencyMaintenance ".claude/skills" "Claude Code"; Install-DependencyMaintenance ".agents/skills" "Codex/Antigravity" }
}
