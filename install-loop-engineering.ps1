# ============================================================
# Loop Engineering Installer v6.0 skill-only (Windows PowerShell)
# Tidak mengubah CLAUDE.md, AGENTS.md, profile, constitution, atau skill lama.
# Hanya memasang core/loop-engineering/SKILL.md ke .claude/.agents.
# ============================================================
param(
    [string]$ProjectDir,
    [string]$Choice
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Fail($Message) {
    Write-Host "[ERROR] $Message" -ForegroundColor Red
    exit 1
}

function Install-Skill($Base, $Label) {
    $src = Join-Path $ScriptDir "core/loop-engineering/SKILL.md"
    if (-not (Test-Path $src)) { Fail "Skill source tidak ditemukan: $src" }

    $dest = Join-Path $ProjectDir "$Base/loop-engineering"
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    Copy-Item $src (Join-Path $dest "SKILL.md") -Force
    Write-Host "OK skill loop-engineering -> $Label: $dest" -ForegroundColor Green
}

Write-Host ""
Write-Host "  ╔════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "  ║  Loop Engineering Installer                ║" -ForegroundColor Cyan
Write-Host "  ║  Skill only - tidak ubah CLAUDE/AGENTS     ║" -ForegroundColor Cyan
Write-Host "  ╚════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

if (-not $ProjectDir) {
    $ProjectDir = Read-Host "Path project (Enter = folder saat ini)"
    if ([string]::IsNullOrWhiteSpace($ProjectDir)) { $ProjectDir = (Get-Location).Path }
}
if (-not (Test-Path $ProjectDir)) { Fail "Folder project tidak ditemukan: $ProjectDir" }
$ProjectDir = (Resolve-Path $ProjectDir).Path

Write-Host "Project: $ProjectDir" -ForegroundColor Yellow
Write-Host ""

if (-not $Choice) {
    Write-Host "Install skill loop-engineering ke:"
    Write-Host "  1) Claude Code saja (.claude/skills)"
    Write-Host "  2) Codex / Antigravity saja (.agents/skills)"
    Write-Host "  3) Keduanya"
    $Choice = Read-Host "Pilih target skill (1/2/3)"
}
if ([string]::IsNullOrWhiteSpace($Choice)) { $Choice = "3" }

switch ($Choice) {
    "1" { Install-Skill ".claude/skills" "Claude Code" }
    "2" { Install-Skill ".agents/skills" "Codex/Antigravity" }
    "3" { Install-Skill ".claude/skills" "Claude Code"; Install-Skill ".agents/skills" "Codex/Antigravity" }
    default { Fail "Pilihan target skill tidak valid" }
}

Write-Host ""
Write-Host "Selesai." -ForegroundColor Cyan
Write-Host "Catatan: installer ini tidak menyentuh CLAUDE.md atau AGENTS.md." -ForegroundColor Gray
Write-Host "Loop-engineering tetap manual. Aktif hanya kalau kamu prompt: 'Gunakan skill loop-engineering'." -ForegroundColor Gray
