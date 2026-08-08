# Zagoour Skills v6.0 Final - cumulative profile installer.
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
    Write-Host "Zagoour Skills v6.0 Final`n" -ForegroundColor Cyan
    for ($i = 0; $i -lt $profiles.Count; $i++) {
        $description = (Get-Content -LiteralPath $profiles[$i].FullName -First 1) -replace '^# Profile: ', ''
        Write-Host "  $($i + 1)) $description"
    }
    $number = [int](Read-Host "Pilih profile (nomor)")
    if ($number -lt 1 -or $number -gt $profiles.Count) { Write-Host "[ERROR] Profile tidak valid" -ForegroundColor Red; exit 1 }
    $Profile = $profiles[$number - 1].BaseName
}

if (-not (Test-Path -LiteralPath (Join-Path $ScriptDir "profiles/$Profile.txt"))) {
    Write-Host "[ERROR] Profile tidak valid: $Profile" -ForegroundColor Red
    exit 1
}
if (-not $Choice) { $Choice = Read-Host "Target: 1) Claude  2) Codex/Antigravity  3) Keduanya [3]" }
if ([string]::IsNullOrWhiteSpace($Choice)) { $Choice = "3" }
if ($Choice -notin @("1", "2", "3")) { Write-Host "[ERROR] Target tidak valid" -ForegroundColor Red; exit 1 }

if ($Profile -eq "nextjs-fullstack") {
    & (Join-Path $ScriptDir "install-nextjs-fullstack-ai.ps1") -ProjectDir $ProjectDir -Choice $Choice
} else {
    & (Join-Path $ScriptDir "install-plus-dependency-maintenance.ps1") -ProjectDir $ProjectDir -Profile $Profile -Choice $Choice
}
