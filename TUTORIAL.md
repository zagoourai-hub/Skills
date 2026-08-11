# Tutorial Install & Pakai — Zagoour Skills Pack v6.0

Panduan lengkap: install berbasis profile + cara pakai tiap skill.

## Daftar Isi
1. [Konsep v6.0](#1-konsep-v60)
2. [Pilih Profile](#2-pilih-profile)
3. [Install](#3-install)
4. [Verifikasi](#4-verifikasi)
5. [Setup Playwright MCP](#5-setup-playwright-mcp)
6. [Cara Pakai Skill](#6-cara-pakai-skill)
7. [Override per Project](#7-override-per-project)
8. [Troubleshooting](#8-troubleshooting)

---

## 1. Konsep v6.0

Skill dipisah 2 lapis:
- **core/** — skill lintas profile. Semua profile menyertakan security-audit; core lain seperti loop-engineering, security, git-workflow, debug, ci-cd, analyze-prd, analyze-code, api-docs, execute-prd, dan test-fix-loop ikut sesuai kebutuhan profile.
- **stacks/** — skill per stack, diinstall sesuai profile (frontend, frontend-fullstack, nextjs-python, backend, ai-service, schema, testing, test-live, ui-clone, docker)

**Profile** = preset kombinasi core + stacks untuk tipe project tertentu. Installer baca profile → salin hanya skill relevan.

> Beda dengan v5.4: v5.4 install semua 16 skill ke setiap project. v6.0 install hanya yang cocok dengan tipe project → agent tidak bingung.

---

## 2. Pilih Profile

| Profile | Pilih kalau project kamu... |
|---------|------------------------------|
| `saas-web` | Next.js (`frontend/`) + NestJS (`backend/`) + Prisma — struktur standar Zagoour |
| `nextjs-fullstack` | Next.js saja, API di `src/app/api/`, tanpa `backend/` terpisah, Prisma di root |
| `nextjs-python` | Next.js (`frontend/`) + FastAPI/SQLAlchemy (`backend/`) + PostgreSQL |
| `ai-agent` | Fokus AI gateway Node.js (Vercel AI SDK), minim UI |
| `python-ai` | ai-service pakai Python/FastAPI (ada ML/MT5/pandas/XGBoost) |
| `cli-tool` | CLI/tooling, tidak ada UI/backend web |
| `full` | Mau semua skill (struktur standar) |

Belum yakin? Pakai `saas-web` (paling umum) atau `full` (semua skill).

---

## 3. Install

### Langkah 0 — Buat project dulu
Installer TIDAK membuat project. Buat dulu:
```bash
npx create-next-app@16 my-app
# atau struktur frontend/ + backend/ sesuai kebutuhan
```

### Langkah 1 — Extract pack
```bash
# Linux/Mac/Git Bash
tar -xzf zagoour-skills-v6.0.tar.gz

# Windows: klik-kanan zip → Extract All
```

### Langkah 2 — Jalankan installer dengan profile

**Windows (PowerShell/pwsh):**
```powershell
cd zagoour-skills-v6.0
pwsh -ExecutionPolicy Bypass -File install.ps1 -ProjectDir "D:\Project\MyApp" -Profile nextjs-fullstack -Choice 3
```

**Linux/Mac/Git Bash:**
```bash
cd zagoour-skills-v6.0
bash install.sh /path/ke/project --profile nextjs-fullstack --target 3
```

**Tanpa argumen (menu interaktif):**
```bash
bash install.sh /path/ke/project
# installer tampilkan daftar profile → pilih nomor → pilih target CLI
```

Parameter:
- `--profile` / `-Profile` → nama profile (mis. `saas-web`, `nextjs-fullstack`)
- `--target` / `-Choice` → `1`=Claude Code, `2`=Codex/Antigravity, `3`=Keduanya

### Apa yang dibuat installer

Otomatis di root project (TIDAK menyentuh kode kamu):
```
project-kamu/
├── .claude/skills/    ← skill sesuai profile
├── .agents/skills/    ← skill sesuai profile (Codex/Antigravity)
├── CLAUDE.md          ← standar global
├── AGENTS.md
└── .mcp.json          ← Playwright live Chrome
```

---

## 4. Verifikasi

```bash
ls .claude/skills/      # cek skill yang terinstall sesuai profile
ls -a | grep -E "CLAUDE|AGENTS|mcp"
```

Contoh hasil profile `nextjs-fullstack` (tidak ada `backend`/`ai-service` — benar):
```
analyze-code  analyze-prd  debug  docker  execute-prd
frontend-fullstack  git-workflow  schema  security  security-audit
test-fix-loop  test-live  testing  ui-clone
```

---

## 5. Setup Playwright MCP

Untuk skill `test-live`, `test-fix-loop`, `ui-clone` (butuh browser):

```bash
# Sekali per mesin — install Chrome untuk mode live (.mcp.json default --browser chrome)
npx playwright install chrome

# Di project
cd /path/ke/project
npm run dev      # dev server jalan
claude           # baca .mcp.json otomatis
/mcp             # pastikan "playwright" muncul
```

> `.mcp.json` default pakai **live Chrome** (jendela kelihatan). Untuk headless, edit `args` jadi `--headless` (lihat MCP-SETUP atau README).

---

## 6. Cara Pakai Skill

Prefix: `/skill` (Claude Code), `$skill` (Codex), atau sebut nama di prompt (Antigravity).

### Core

`execute-prd` tersedia di semua profile. Command core lain ikut sesuai kebutuhan profile.

```bash
/security setup backend                  # setup keamanan
/security-audit                          # audit authorized + safe fix + re-scan + report
/git-workflow setup                      # husky + commitlint
/debug <paste error>                     # root cause analysis
/analyze-prd validate docs/PRD-x.md      # validasi PRD
/analyze-code review all                 # code review
/execute-prd docs/PRD-x.md               # PRD → task → eksekusi
/test-fix-loop all                       # loop uji-fix sampai hijau
```

Saat `/execute-prd` aktif di profile apa pun, agent wajib membuat/update tracker permanen:

```text
docs/PRD-x.tasks.md
```

Tracker itu berisi task per fase dengan status `pending`, `in_progress`, `completed`, `blocked`, atau `skipped`, dan dipakai untuk resume lintas sesi.

### Stack (sesuai profile)
```bash
# Frontend (saas-web) / Frontend-fullstack (nextjs-fullstack)
/frontend Buat halaman dashboard dengan tabel + pagination

# Next.js + Python (nextjs-python)
/nextjs-python Buat CRUD products dengan FastAPI + SQLAlchemy async

# Backend (saas-web, ai-agent, python-ai)
/backend Buat CRUD endpoint products

# Schema
/schema generate skema e-commerce

# AI service
/ai-service Buat endpoint chat (Node)        # atau "(Python)" untuk python-ai

# Testing
/testing e2e auth flow
/test-live all                               # uji semua fitur live di Chrome

# UI clone
/ui-clone halaman /login dari design/login.png

# Docker
/docker setup all
```

### Alur project baru lengkap
```bash
/analyze-prd validate docs/PRD-myapp.md     # 1. validasi PRD
/schema generate dari PRD                    # 2. schema DB
/execute-prd docs/PRD-myapp.md              # 3. eksekusi bertahap
/ui-clone tiap halaman dari design/          # 4. samakan UI
/test-fix-loop all                           # 5. uji + auto-fix
/security-audit                              # 6. audit keamanan end-to-end
/docker setup all                            # 7. deploy
```

### Skill manual (wajib panggil eksplisit)
`security`, `security-audit`, `git-workflow`, `test-live`, `test-fix-loop` — panggil eksplisit untuk workflow penuh.

---

## 7. Override per Project

Walau profile sudah pas, kadang ada detail spesifik. Cara override:

**Sebut di prompt pertama (paling cepat):**
```
Project ini ai-service pakai Python FastAPI, bukan Node.
```
```
Struktur custom: frontend di client/, backend di server/.
```

**Edit CLAUDE.md project (permanen untuk project itu):**
Ubah section `## Struktur Folder` atau tambah catatan. CLAUDE.md project-level — tidak ganggu project lain.

**Test-fix-loop per scope:**
```bash
/test-fix-loop frontend          # layer frontend saja
/test-fix-loop auth              # fitur tertentu
/test-fix-loop frontend login    # layer + fitur
```

---

## 8. Troubleshooting

| Masalah | Solusi |
|---------|--------|
| Skill tidak ter-load | `cd` ke root project dulu sebelum `claude`/`codex`/`agy` |
| `security-audit`/`test-live` tidak jalan sendiri | Panggil skill secara eksplisit |
| Profile salah pilih | Jalankan installer lagi dengan profile benar (overwrite) |
| Playwright tidak ada | `npx playwright install chrome` + cek `/mcp` |
| `.mcp.json` sudah ada | Installer skip otomatis (tidak timpa server lain) |
| PowerShell ExecutionPolicy error | Tambah `-ExecutionPolicy Bypass` |
| Mau ganti skill setelah install | Jalankan installer lagi dengan profile berbeda |

### Update skill ke versi baru
```bash
bash install.sh /path/ke/project --profile <sama> --target 3   # overwrite
```

---

*Zagoour Skills Pack v6.0 — Layered + Profile. Kompatibel Claude Code + Codex CLI + Antigravity CLI.*
