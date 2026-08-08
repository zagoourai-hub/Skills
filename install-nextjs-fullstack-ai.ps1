# Additive nextjs-fullstack installer with the existing ai-service skill.
param(
    [string]$ProjectDir,
    [string]$Choice
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $ProjectDir) { $ProjectDir = (Get-Location).Path }
if (-not (Test-Path -LiteralPath $ProjectDir -PathType Container)) {
    Write-Host "[ERROR] Folder project tidak ditemukan: $ProjectDir" -ForegroundColor Red
    exit 1
}
$ProjectDir = (Resolve-Path -LiteralPath $ProjectDir).Path
if ([string]::IsNullOrWhiteSpace($Choice)) { $Choice = "3" }
if ($Choice -notin @("1", "2", "3")) { Write-Host "[ERROR] Target tidak valid" -ForegroundColor Red; exit 1 }

& (Join-Path $ScriptDir "install-plus-dependency-maintenance.ps1") -ProjectDir $ProjectDir -Profile "nextjs-fullstack" -Choice $Choice

$SkillSource = Join-Path $ScriptDir "stacks/ai-service/SKILL.md"
if (-not (Test-Path -LiteralPath $SkillSource)) { Write-Host "[ERROR] ai-service tidak ditemukan" -ForegroundColor Red; exit 1 }

function Install-AiService($Base, $Label) {
    $destination = Join-Path $ProjectDir "$Base/ai-service"
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item -LiteralPath $SkillSource -Destination (Join-Path $destination "SKILL.md") -Force
    Write-Host "  OK  ai-service -> $Label" -ForegroundColor Green
}

Write-Host "`n[Add-on] Installing ai-service for nextjs-fullstack..." -ForegroundColor Green
switch ($Choice) {
    "1" { Install-AiService ".claude/skills" "Claude Code" }
    "2" { Install-AiService ".agents/skills" "Codex/Antigravity" }
    "3" { Install-AiService ".claude/skills" "Claude Code"; Install-AiService ".agents/skills" "Codex/Antigravity" }
}
