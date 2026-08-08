# Additive wrapper: runs the original v6.0 installer, then installs project-foundation.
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
        $desc = (Get-Content -LiteralPath $profiles[$i].FullName -First 1) -replace '^# Profile: ', ''
        Write-Host "  $($i + 1)) $desc"
    }
    $number = [int](Read-Host "Pilih profile (nomor)")
    if ($number -lt 1 -or $number -gt $profiles.Count) { Write-Host "[ERROR] Profile tidak valid" -ForegroundColor Red; exit 1 }
    $Profile = $profiles[$number - 1].BaseName
}

if (-not $Choice) { $Choice = Read-Host "Target: 1) Claude  2) Codex/Antigravity  3) Keduanya [3]" }
if ([string]::IsNullOrWhiteSpace($Choice)) { $Choice = "3" }
if ($Choice -notin @("1", "2", "3")) { Write-Host "[ERROR] Target tidak valid" -ForegroundColor Red; exit 1 }

& (Join-Path $ScriptDir "install.ps1") -ProjectDir $ProjectDir -Profile $Profile -Choice $Choice

$SkillSource = Join-Path $ScriptDir "core/project-foundation"
if (-not (Test-Path -LiteralPath (Join-Path $SkillSource "SKILL.md"))) {
    Write-Host "[ERROR] project-foundation tidak ditemukan" -ForegroundColor Red
    exit 1
}

function Install-ProjectFoundation($Base, $Label) {
    $destination = Join-Path $ProjectDir "$Base/project-foundation"
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item -Path (Join-Path $SkillSource "*") -Destination $destination -Recurse -Force
    Write-Host "  OK  project-foundation -> $Label" -ForegroundColor Green
}

Write-Host "`n[Add-on] Installing project-foundation for profile '$Profile'..." -ForegroundColor Green
switch ($Choice) {
    "1" { Install-ProjectFoundation ".claude/skills" "Claude Code" }
    "2" { Install-ProjectFoundation ".agents/skills" "Codex/Antigravity" }
    "3" { Install-ProjectFoundation ".claude/skills" "Claude Code"; Install-ProjectFoundation ".agents/skills" "Codex/Antigravity" }
}
