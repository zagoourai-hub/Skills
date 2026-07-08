# Blueprint Zagoour Skills Pack v6.0 — Layered + Profile Installer

> Status: DISIMPAN UNTUK NANTI. Jangan eksekusi sampai salah satu trigger di bawah muncul.
> Basis: restrukturisasi dari v5.2 (11 skill, dual-runtime ai-service). NOL perubahan konten skill di Fase 1 — hanya reorganisasi + installer.

## Trigger eksekusi (jalankan v6.0 saat SALAH SATU terjadi)

1. Sering install ke project dengan stack berbeda dan capek edit skill manual tiap kali.
2. Sering update aturan umum (security, git-workflow) dan harus sinkron ke banyak project satu-satu.

Sebelum salah satu muncul → tetap pakai v5.2 dengan strategi install selektif.

## Struktur target

```
zagoour-skills/
├── core/                      # universal — SELALU diinstall
│   ├── security/
│   ├── git-workflow/
│   ├── debug/
│   ├── analyze-prd/
│   └── analyze-code/
├── stacks/                    # stack-specific — dipilih per project
│   ├── web-next/              # frontend (Next.js 16)
│   ├── api-nest/              # backend (NestJS v11 + Prisma v7)
│   ├── db-prisma/             # schema (Prisma v7)
│   ├── ai/                    # ai-service dual-runtime (Node + Python) — JANGAN dipecah
│   └── infra-docker/          # docker
├── profiles/
│   ├── saas-web.txt
│   ├── ai-agent.txt
│   ├── cli-tool.txt
│   └── forex-python.txt
├── install.sh                 # support --profile <nama> | custom
├── install.ps1
└── README.md
```

## Keputusan desain terkunci

- `ai/` tetap SATU file dual-runtime. JANGAN pecah jadi ai-node/ai-python (hindari duplikasi encryption, prompt guard, cache).
- Profile = file teks, 1 path skill per baris. Tambah profile baru tanpa sentuh installer.
- 5 skill core sudah ~100% universal, tidak perlu diubah saat dipindah.

## Isi profile

```
# profiles/saas-web.txt
core/security
core/git-workflow
core/debug
core/analyze-prd
core/analyze-code
stacks/web-next
stacks/api-nest
stacks/db-prisma
stacks/ai
stacks/infra-docker

# profiles/ai-agent.txt
core/security
core/git-workflow
core/debug
core/analyze-prd
core/analyze-code
stacks/ai

# profiles/cli-tool.txt
core/security
core/git-workflow
core/debug
core/analyze-prd
core/analyze-code

# profiles/forex-python.txt
core/security
core/git-workflow
core/debug
core/analyze-prd
core/analyze-code
stacks/api-nest
stacks/db-prisma
stacks/ai
stacks/infra-docker
```

## UX installer target

```bash
bash install.sh --profile saas-web /path/to/project      # SaaS web full-stack
bash install.sh --profile ai-agent /path/to/project      # Node + Vercel AI SDK
bash install.sh --profile cli-tool /path/to/project      # core saja
bash install.sh --profile forex-python /path/to/project  # Python-heavy
bash install.sh --profile custom /path/to/project        # checklist manual
```

## Rollout

- Fase 1 (saat trigger muncul): reorganisasi file v5.2 → core/ + stacks/, tambah profiles/ + installer profile. Nol perubahan konten.
- Fase 2 (on-demand): bikin varian stack baru HANYA saat ada project nyata yang butuh (mis. stacks/web-vue/). Jangan pre-build spekulatif.

## Kandidat tambahan (dari sesi v5.2, belum dikerjakan)

- Skill `ci-cd` (GitHub Actions: lint → test → build → Coolify deploy) — gap nyata dari keahlian DevOps.
- Root `CLAUDE.md` + `AGENTS.md` template di pack (encode standar global: stack default, struktur folder, aturan web_fetch docs, Prisma v7 rule).
- Enhancement skill backend: `@nestjs/swagger` (OpenAPI auto-doc) + structured logging (pino + opsional Sentry).
