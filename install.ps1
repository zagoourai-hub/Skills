# ============================================================
# Zagoour Skills Installer v6.0 (Windows PowerShell)
# Layered + Profile
# ============================================================
param(
    [string]$ProjectDir,
    [string]$Profile,
    [string]$Choice
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host ""
Write-Host "  =========================================" -ForegroundColor Cyan
Write-Host "    Zagoour Skills Installer v6.0" -ForegroundColor Cyan
Write-Host "    Layered + Profile" -ForegroundColor Cyan
Write-Host "  =========================================" -ForegroundColor Cyan
Write-Host ""

# Project dir
if (-not $ProjectDir) {
    $ProjectDir = Read-Host "Path project (Enter = folder saat ini)"
    if ([string]::IsNullOrWhiteSpace($ProjectDir)) { $ProjectDir = (Get-Location).Path }
}
if (-not (Test-Path $ProjectDir)) {
    Write-Host "  [ERROR] Folder tidak ditemukan: $ProjectDir" -ForegroundColor Red; exit 1
}
$ProjectDir = (Resolve-Path $ProjectDir).Path

# Pilih profile
$profileDir = Join-Path $ScriptDir "profiles"
if (-not $Profile) {
    Write-Host "  Profile tersedia:" -ForegroundColor Yellow
    $files = Get-ChildItem -Path $profileDir -Filter *.txt | Sort-Object Name
    $i = 1
    foreach ($f in $files) {
        $desc = (Get-Content $f.FullName -First 1) -replace '# Profile: ', ''
        Write-Host "    $i) $desc"; $i++
    }
    $pnum = Read-Host "  Pilih profile (nomor)"
    $Profile = [System.IO.Path]::GetFileNameWithoutExtension($files[$pnum - 1].Name)
}

$profileFile = Join-Path $profileDir "$Profile.txt"
if (-not (Test-Path $profileFile)) {
    Write-Host "  [ERROR] Profile '$Profile' tidak ada." -ForegroundColor Red
    Write-Host "  Pilihan: $((Get-ChildItem $profileDir -Filter *.txt | ForEach-Object { $_.BaseName }) -join ', ')"
    exit 1
}

Write-Host "  Project: $ProjectDir" -ForegroundColor Yellow
Write-Host "  Profile: $Profile" -ForegroundColor Yellow
Write-Host ""

# Target CLI
if (-not $Choice) {
    Write-Host "  Install untuk: 1) Claude Code  2) Codex CLI  3) Keduanya"
    $Choice = Read-Host "  Pilih (1/2/3)"
}
if ([string]::IsNullOrWhiteSpace($Choice)) { $Choice = "3" }
if ($Choice -notin @("1","2","3")) { Write-Host "  [ERROR] Pilihan tidak valid" -ForegroundColor Red; exit 1 }

# Baca skill dari profile
$skills = Get-Content $profileFile | ForEach-Object {
    ($_ -replace '#.*', '').Trim()
} | Where-Object { $_ -ne "" }

function Install-To($base, $label) {
    Write-Host "`n  [$label] Installing $($skills.Count) skill..." -ForegroundColor Green
    foreach ($path in $skills) {
        $name = Split-Path $path -Leaf
        $src = Join-Path $ScriptDir "$path/SKILL.md"
        if (-not (Test-Path $src)) { Write-Host "    [SKIP] $path" -ForegroundColor Yellow; continue }
        $destDir = Join-Path $ProjectDir "$base/$name"
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
        Copy-Item $src (Join-Path $destDir "SKILL.md") -Force
        Write-Host "    OK  $name" -ForegroundColor Green
    }
}

switch ($Choice) {
    "1" { Install-To ".claude/skills" "Claude Code" }
    "2" { Install-To ".agents/skills" "Codex/Antigravity" }
    "3" { Install-To ".claude/skills" "Claude Code"; Install-To ".agents/skills" "Codex/Antigravity" }
}

# Constitution (per-profile kalau ada, fallback global) + .mcp.json
Write-Host "`n  [Constitution] Menyalin standar ($Profile)..." -ForegroundColor Green
$constDir = Join-Path $ScriptDir "constitution/$Profile"
if (-not (Test-Path $constDir)) {
    Write-Host "    [ERROR] Constitution untuk profile '$Profile' tidak ditemukan: $constDir" -ForegroundColor Red
    Write-Host "    Installer dihentikan agar CLAUDE.md/AGENTS.md tidak salah profile." -ForegroundColor Yellow
    exit 1
}
foreach ($f in @("CLAUDE.md", "AGENTS.md")) {
    $profileSrc = Join-Path $constDir $f
    if (Test-Path $profileSrc) {
        Copy-Item $profileSrc (Join-Path $ProjectDir $f) -Force
        Write-Host "    OK  $f (profile: $Profile)" -ForegroundColor Green
    } else {
        Write-Host "    [ERROR] $f untuk profile '$Profile' tidak ditemukan." -ForegroundColor Red
        exit 1
    }
}
$mcpSrc = Join-Path $ScriptDir ".mcp.json"
$mcpDst = Join-Path $ProjectDir ".mcp.json"
if (Test-Path $mcpSrc) {
    if (Test-Path $mcpDst) { Write-Host "    [SKIP] .mcp.json sudah ada" -ForegroundColor Yellow }
    else { Copy-Item $mcpSrc $mcpDst -Force; Write-Host "    OK  .mcp.json" -ForegroundColor Green }
}

Write-Host ""
Write-Host "  =======================================" -ForegroundColor Cyan
Write-Host "  Selesai! Profile '$Profile' -> $($skills.Count) skill." -ForegroundColor Green
Write-Host "  Berikutnya: cd `"$ProjectDir`" ; npm run dev ; claude" -ForegroundColor Gray
Write-Host "  =======================================" -ForegroundColor Cyan
Write-Host ""
