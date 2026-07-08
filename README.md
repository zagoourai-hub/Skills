# Zagoour Skills Pack v6.0 — Layered + Profile

Skill di-scope per **profile project**, bukan semua sekaligus. Install hanya skill yang relevan dengan tipe project kamu.

## Apa yang baru vs v5.4

- **Layered**: skill dipisah jadi `core/` (universal) + `stacks/` (per stack).
- **Profile**: installer baca preset profile → install hanya skill relevan.
- **Varian `frontend-fullstack`**: untuk Next.js fullstack (API di `src/app/api`, tanpa `backend/` terpisah).
- Update aturan umum cukup sekali di `core/` → berlaku semua profile.
- **PRD tracker**: `execute-prd` tersedia di semua profile dan wajib membuat tracker task di `docs/<nama-prd>.tasks.md`.

## Profile tersedia

| Profile | Untuk | Skill stack yang ikut |
|---------|-------|------------------------|
| `saas-web` | Next.js + NestJS + Prisma (standar) | frontend, backend, schema, ai-service, testing, test-live, ui-clone, docker |
| `saas-ai-nest` | Sama seperti saas-web, tapi AI = modul NestJS (bukan service terpisah) | frontend, backend, schema, testing, test-live, ui-clone, docker |
| `saas-web-no-ai` | Next.js + NestJS standar, TANPA AI sama sekali | frontend, backend, schema, testing, test-live, ui-clone, docker |
| `nextjs-fullstack` | Next.js fullstack (API Routes, tanpa backend/) | frontend-fullstack, schema, testing, test-live, ui-clone, docker |
| `saas-ai-nodejs` | SaaS AI full-stack, ai-service Node.js TERPISAH | frontend, backend, ai-service, schema, testing, test-live, ui-clone, docker |
| `saas-ai-py` | ai-service Python (FastAPI), ML/data-heavy | frontend, backend, schema, ai-service, testing, test-live, docker |
| `trading-bot-full` | Trading bot: Python engine + Node.js gateway + dashboard Next.js | frontend, backend, ai-service, schema, testing, docker |
| `trading-bot-headless` | Trading bot: Python engine + Node.js notifikasi/scheduler, TANPA dashboard | backend, ai-service, schema, testing, docker |
| `landing-page` | Next.js statis/SSG, tanpa backend/database | frontend, ui-clone, docker |
| `cli-tool` | CLI tool umum (Node.js/TypeScript, bukan AI agent) | testing, docker |
| `cli-ai-agent` | AI Agent CLI portable, multi-provider (seperti PortaCLI) | ai-service, testing, docker |
| `full` | Semua skill (struktur standar) | semua stacks |

Semua profile selalu sertakan core utama: loop-engineering, security, git-workflow, debug, ci-cd, analyze-prd, analyze-code, dan execute-prd. Profile yang butuh validasi lebih lengkap juga menyertakan security-scan, api-docs, dan test-fix-loop sesuai stack.

Saat memakai `execute-prd`, installer/constitution menginstruksikan agent untuk membuat tracker permanen di `docs/<nama-prd>.tasks.md`, lalu mengupdate status `pending` / `in_progress` / `completed` / `blocked` / `skipped` selama implementasi.

## Install

```bash
# Linux/Mac/Git Bash
bash install.sh /path/ke/project --profile nextjs-fullstack --target 3

# Windows
pwsh -ExecutionPolicy Bypass -File install.ps1 -ProjectDir "D:\Project\MyApp" -Profile nextjs-fullstack -Choice 3
```

`--target` / `-Choice`: 1=Claude Code, 2=Codex/Antigravity, 3=Keduanya.
Tanpa argumen → installer tampilkan menu interaktif.

## Struktur Pack

```
zagoour-skills-v6.0/
├── core/                  # skill core lintas profile
├── stacks/                # 9 skill per stack (termasuk frontend-fullstack)
├── profiles/              # preset profile (.txt)
├── CLAUDE.md              # standar global (auto-disalin)
├── AGENTS.md
├── .mcp.json             # Playwright live Chrome (auto-disalin)
├── install.sh / install.ps1
├── README.md
├── TUTORIAL.md           # cara install & pakai lengkap
└── docs/
```

## Setelah install

```bash
cd /path/ke/project
npm run dev    # untuk fitur browser (test-live, ui-clone)
claude         # /mcp untuk cek playwright aktif
```

Lihat `TUTORIAL.md` untuk panduan lengkap install + pakai tiap skill.
