# Zagoour Skills Pack v6.0

Skill pack berbasis **profile project** untuk Claude Code, Codex CLI, dan Antigravity. Installer menyalin hanya skill yang sesuai tipe project, bukan semua skill sekaligus.

## Isi Pack

```
zagoour-skills-v6.0/
├── core/                  # skill universal
├── stacks/                # skill per stack
├── profiles/              # preset profile install
├── constitution/          # CLAUDE.md dan AGENTS.md per profile
├── .mcp.json              # Playwright MCP live Chrome
├── setup.ps1              # shortcut installer Windows
├── install.ps1            # installer Windows
├── install.sh             # installer Linux/Mac/Git Bash
├── README.md
└── TUTORIAL.md
```

## Profile Tersedia

| Profile | Untuk |
|---------|-------|
| `saas-web` | Next.js `frontend/` + NestJS `backend/` + Prisma |
| `saas-ai-nest` | Next.js + NestJS, AI sebagai modul NestJS |
| `saas-web-no-ai` | Next.js + NestJS + Prisma, tanpa AI |
| `nextjs-fullstack` | Next.js fullstack, API di `src/app/api/`, tanpa `backend/` |
| `nextjs-python` | Next.js frontend + FastAPI/SQLAlchemy backend Python + PostgreSQL |
| `saas-ai-nodejs` | SaaS AI fullstack dengan `ai-service` Node.js terpisah |
| `saas-ai-py` | AI service Python/FastAPI untuk ML atau data-heavy app |
| `trading-bot-full` | Trading engine Python + gateway Node.js + dashboard Next.js |
| `trading-bot-headless` | Trading engine Python + scheduler/notifikasi, tanpa dashboard |
| `landing-page` | Next.js statis/SSG tanpa backend/database |
| `cli-tool` | CLI/tooling umum Node.js/TypeScript |
| `cli-ai-agent` | AI Agent CLI portable multi-provider |
| `full` | Semua skill |

Semua profile memasang `security-audit`. Bagian DAST, TLS, dan browser-security akan dilewati secara eksplisit bila tidak applicable atau tool opsionalnya tidak tersedia.

Kalau belum yakin, pakai `saas-web` untuk Next.js + NestJS, `nextjs-python` untuk Next.js + FastAPI, atau `nextjs-fullstack` untuk satu aplikasi Next.js saja.

## Tutorial Install

### 1. Download atau Clone Skill Pack

Jika dari ZIP:

1. Download ZIP dari GitHub.
2. Extract ZIP.
3. Buka PowerShell di folder hasil extract.
4. Jalankan installer:

```powershell
pwsh -ExecutionPolicy Bypass -File .\setup.ps1
```

Command `setup.ps1` dipakai untuk memasang skill dari folder ZIP/extract ke project tujuan. Setelah jalan, installer akan meminta path project, profile, dan target CLI.

Jika pakai Git:

```bash
git clone git@github-zagoour:zagoourai-hub/Skills.git
cd Skills
```

### 2. Siapkan Project Tujuan

Installer tidak membuat project baru. Buat atau buka project tujuan dulu.

Contoh:

```bash
npx create-next-app@latest my-app
```

Untuk struktur standar SaaS, project biasanya punya:

```
my-app/
├── frontend/
└── backend/
```

### 3. Install di Windows

Jalankan dari folder hasil extract ZIP atau folder `Skills`:

```powershell
pwsh -ExecutionPolicy Bypass -File .\setup.ps1
```

Command di atas membuka installer interaktif: isi path project, pilih profile, lalu pilih target CLI.

Kalau mau langsung tanpa menu:

```powershell
pwsh -ExecutionPolicy Bypass -File install.ps1 -ProjectDir "D:\Project\MyApp" -Profile nextjs-fullstack -Choice 3
```

### 4. Install di Linux, Mac, atau Git Bash

```bash
bash install.sh /path/ke/project --profile nextjs-fullstack --target 3
```

### 5. Parameter Installer

| Parameter | Windows | Linux/Mac | Nilai |
|-----------|---------|-----------|-------|
| Project tujuan | `-ProjectDir` | argumen pertama | path project |
| Profile | `-Profile` | `--profile` | nama profile |
| Target CLI | `-Choice` | `--target` | `1`, `2`, atau `3` |

Target CLI:

| Nilai | Target |
|-------|--------|
| `1` | Claude Code saja |
| `2` | Codex CLI / Antigravity saja |
| `3` | Keduanya |

Tanpa `-Profile` / `--profile`, installer akan menampilkan menu pilihan profile.

## Hasil Install

Installer menyalin file berikut ke root project tujuan:

```
project-kamu/
├── .claude/skills/     # jika target 1 atau 3
├── .agents/skills/     # jika target 2 atau 3
├── CLAUDE.md
├── AGENTS.md
└── .mcp.json
```

Installer tidak mengubah source code aplikasi.

## Verifikasi

Masuk ke project tujuan:

```bash
cd /path/ke/project
```

Cek hasil install:

```bash
ls .claude/skills
ls .agents/skills
```

Di Windows PowerShell:

```powershell
Get-ChildItem .claude\skills
Get-ChildItem .agents\skills
```

Kalau memilih target `1`, folder `.agents/skills` memang tidak dibuat. Kalau memilih target `2`, folder `.claude/skills` memang tidak dibuat.

## Setup Playwright MCP

Untuk skill `test-live`, `test-fix-loop`, dan `ui-clone`, install browser Playwright sekali per mesin:

```bash
npx playwright install chrome
```

Lalu jalankan project:

```bash
npm run dev
```

Untuk Claude Code:

```bash
claude
/mcp
```

Pastikan MCP `playwright` muncul.

## Cara Pakai

Panggil skill sesuai tool yang kamu pakai:

| Tool | Cara panggil |
|------|--------------|
| Claude Code | `/nama-skill instruksi` |
| Codex CLI | `$nama-skill instruksi` atau sebut nama skill di prompt |
| Antigravity | sebut nama skill di prompt |

Contoh:

```text
/analyze-prd validate docs/PRD.md
/execute-prd docs/PRD.md
/frontend buat dashboard admin
/backend buat CRUD products
/test-fix-loop all
/security-audit
```

## Fungsi Masing-Masing Skill

### Core Skill

Core skill adalah skill lintas stack. Sebagian besar profile akan memasang skill ini.

| Skill | Fungsi | Contoh pakai |
|-------|--------|--------------|
| `analyze-prd` | Review PRD, cek task list, cari ambiguitas, edge case, dan gap antara PRD dengan implementasi. | `/analyze-prd validate docs/PRD.md` |
| `execute-prd` | Ubah PRD menjadi task tracker permanen, lalu implementasi bertahap dengan verifikasi. | `/execute-prd docs/PRD.md` |
| `analyze-code` | Audit codebase: tech debt, dead code, duplikasi, performa, N+1 query, dan kualitas umum. | `/analyze-code review all` |
| `debug` | Cari root cause error, test gagal, runtime crash, atau perilaku tidak sesuai. | `/debug error saat login` |
| `security` | Setup dan audit security: CORS, rate limit, CSRF, enkripsi, auth hardening. | `/security setup backend` |
| `security-audit` | Audit authorized end-to-end: deteksi stack, dependency audit, review source, ZAP via Docker, safe fix, regression test, re-scan, dan `SECURITY-AUDIT.md`. | `/security-audit` |
| `git-workflow` | Branching, conventional commit, PR template, changelog, dan git hooks. | `/git-workflow setup` |
| `ci-cd` | Buat GitHub Actions untuk lint, typecheck, test, build, dan deploy ke Coolify. | `/ci-cd setup github actions` |
| `api-docs` | Generate dokumentasi API NestJS dengan Swagger/OpenAPI dan contoh request/response. | `/api-docs setup swagger` |
| `test-fix-loop` | Test fitur web live, auto-fix bug aman, lalu retest sampai hijau atau batas iterasi. | `/test-fix-loop all` |
| `loop-engineering` | Mode manual untuk mengerjakan PRD per phase, validasi, RCA, fix, lalu stop. | `/loop-engineering phase 1` |

### Stack Skill

Stack skill dipasang sesuai profile project.

| Skill | Fungsi | Contoh pakai |
|-------|--------|--------------|
| `frontend` | Build UI Next.js: halaman, komponen, layout, form, tabel, modal, state, dan API call. | `/frontend buat halaman products` |
| `frontend-fullstack` | Build Next.js fullstack dengan API Routes di `src/app/api`, tanpa backend terpisah. | `/frontend-fullstack buat CRUD products` |
| `nextjs-python` | Build Next.js + FastAPI + SQLAlchemy/PostgreSQL, termasuk AI streaming dan background job sesuai kebutuhan. | `/nextjs-python buat CRUD products` |
| `backend` | Build NestJS: controller, service, guard, middleware, DTO, Prisma model, dan logic backend. | `/backend buat endpoint products` |
| `schema` | Desain Prisma schema, relasi tabel, ERD planning, dan validasi schema. | `/schema generate ecommerce` |
| `ai-service` | Build endpoint AI, integrasi LLM, prompt engineering, provider switching, dan API key flow. | `/ai-service buat endpoint chat` |
| `testing` | Buat unit test, integration test, E2E test, setup test, dan debug test gagal. | `/testing e2e auth flow` |
| `test-live` | Uji aplikasi di Chrome asli via Playwright MCP, klik/isi/submit, screenshot, dan lapor bug. | `/test-live all` |
| `ui-clone` | Clone UI dari screenshot, gambar, atau URL; ekstrak design token lalu verifikasi visual. | `/ui-clone clone design/login.png` |
| `docker` | Buat Dockerfile, docker-compose, konfigurasi container, Coolify setup, dan troubleshoot Docker. | `/docker setup all` |

### Alur Pakai yang Disarankan

Untuk project baru dari PRD:

```text
/analyze-prd validate docs/PRD.md
/schema generate dari PRD
/execute-prd docs/PRD.md
/test-fix-loop all
/security-audit
/docker setup all
```

Untuk bug:

```text
/debug paste error atau jelaskan bug
/test-fix-loop fitur-yang-bug
```

Untuk UI dari referensi:

```text
/ui-clone design/dashboard.png
/test-live cek dashboard
```

## Update Skill Pack

Di folder `Skills`:

```bash
git pull
```

Lalu jalankan installer lagi ke project yang sama. File skill, `CLAUDE.md`, dan `AGENTS.md` akan diperbarui sesuai profile.

## Troubleshooting

**Profile tidak ditemukan**

Cek nama profile:

```bash
ls profiles
```

**PowerShell menolak script**

Gunakan:

```powershell
pwsh -ExecutionPolicy Bypass -File .\setup.ps1
```

**MCP Playwright tidak muncul**

Pastikan `.mcp.json` ada di root project, lalu restart Claude Code.

**Project path salah**

Gunakan path absolut, misalnya:

```powershell
"D:\Project\MyApp"
```

## Dokumentasi Lengkap

Lihat [TUTORIAL.md](TUTORIAL.md) untuk panduan detail tiap skill dan alur pemakaian project baru.
