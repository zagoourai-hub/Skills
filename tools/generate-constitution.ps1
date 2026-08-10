param(
    [string]$Root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
)

$ErrorActionPreference = "Stop"

function Get-Skills([string]$Profile) {
    $profileFile = Join-Path $Root "profiles/$Profile.txt"
    return Get-Content $profileFile | ForEach-Object {
        ($_ -replace '#.*', '').Trim()
    } | Where-Object { $_ -ne "" }
}

function Set-Utf8CrLf([string]$Path, [string]$Value) {
    $content = ($Value -replace "`r?`n", "`r`n").TrimEnd("`r", "`n") + "`r`n"
    [IO.File]::WriteAllText($Path, $content, [Text.UTF8Encoding]::new($false))
}

$profiles = [ordered]@{
    "cli-ai-agent" = @{
        Name = "AI Agent CLI"
        Summary = "Project ini AI Agent CLI portable, multi-provider LLM, bukan web app dan bukan service HTTP."
        Role = "senior software engineer + AI tooling architect + product architect."
        CodeRule = "TypeScript/Node.js atau runtime CLI yang diminta, clean, modular, production-ready."
        DocsRule = "library CLI, SDK LLM, auth, packaging, dan provider API"
        Structure = @(
            "project/",
            "|-- src/",
            "|   |-- cli/          # command entrypoint",
            "|   |-- agents/       # orchestration, tools, memory, provider routing",
            "|   |-- providers/    # OpenRouter/Gemini/Ollama adapters",
            "|   |-- config/       # config loader, env, encrypted secrets",
            "|   ``-- lib/",
            "|-- tests/",
            "``-- package.json"
        )
        Stack = @(
            "**CLI:** Node.js + TypeScript + commander/yargs + zod + execa + pino.",
            "**AI:** OpenRouter multi-provider gateway, Gemini primary when configured, Ollama fallback/offline when relevant.",
            "**Storage:** local config directory with encrypted secrets; SQLite only if persistent local state is needed.",
            "**DevOps:** GitHub Actions, release artifact packaging, optional Docker only when useful."
        )
        Rules = @(
            "Tidak ada ``frontend/``, ``backend/``, atau web dashboard kecuali diminta eksplisit.",
            "Portable: jangan hardcode path OS-specific; config/cache harus bisa dipindah.",
            "Provider key harus dienkripsi at rest dan tidak pernah masuk log.",
            "Ollama fallback offline dipertimbangkan untuk mode tanpa koneksi/API key."
        )
        Tags = "[AI]/[OPS]"
    }
    "cli-tool" = @{
        Name = "CLI Tool"
        Summary = "Project ini CLI/tooling umum, bukan web app, tidak ada frontend/backend web."
        Role = "senior software engineer + tooling architect + product architect."
        CodeRule = "TypeScript/Node.js atau runtime CLI yang diminta, clean, modular, production-ready."
        DocsRule = "library CLI, packaging, filesystem/process API, dan dependency utama"
        Structure = @(
            "project/",
            "|-- src/",
            "|   |-- cli/          # command entrypoint",
            "|   |-- commands/     # subcommands",
            "|   |-- services/     # business logic",
            "|   ``-- lib/",
            "|-- tests/",
            "``-- package.json"
        )
        Stack = @(
            "**CLI:** Node.js + TypeScript + commander/yargs + zod + execa + pino.",
            "**Testing:** unit tests for command parsing and service logic.",
            "**DevOps:** GitHub Actions, package/release workflow, optional Docker only when useful."
        )
        Rules = @(
            "Tidak ada ``frontend/``, ``backend/``, database, atau API server kecuali diminta eksplisit.",
            "CLI harus scriptable: exit code jelas, stdout/stderr rapi, ``--help`` lengkap.",
            "Warna/spinner boleh, tapi jangan mengganggu pipe/automation."
        )
        Tags = "[OPS]"
    }
    "full" = @{
        Name = "Full Stack + AI"
        Summary = "Project ini full stack lengkap: ``frontend/`` + ``backend/`` + ``ai-service/``."
        Role = "senior software engineer + product architect + technical consultant."
        CodeRule = "TypeScript dan/atau Python sesuai service, clean, modular, production-ready."
        DocsRule = "Next.js, NestJS, Prisma, AI SDK/provider, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js 16 App Router; app dibuat di sini, bukan root",
            "|-- backend/      # NestJS API",
            "|-- ai-service/   # AI/ML service terpisah",
            "|-- prisma/       # jika schema dipusatkan di root",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + Zustand + TanStack Query v5 + React Hook Form + Zod + Sonner + Motion.",
            "**Backend:** NestJS v11 + Prisma v7 + PostgreSQL 16 + Redis + JWT httpOnly cookie + class-validator.",
            "**AI Service:** OpenRouter/Gemini/Ollama gateway atau Python ML service sesuai kebutuhan.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "Gunakan folder ``frontend/``, ``backend/``, ``ai-service/``; jangan pindah ke monorepo ``apps/`` kecuali diminta.",
            "Boundary service harus jelas: frontend tidak akses database langsung, AI logic berat tidak dicampur ke controller.",
            "API contract dan env antar service wajib terdokumentasi."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
    }
    "landing-page" = @{
        Name = "Landing Page"
        Summary = "Project ini landing page Next.js statis/SSG, fokus konversi, performa, dan SEO."
        Role = "senior frontend engineer + product designer-minded consultant."
        CodeRule = "TypeScript, clean, modular, production-ready."
        DocsRule = "Next.js, Tailwind, UI library, SEO/performance API, dan asset pipeline"
        Structure = @(
            "project/",
            "|-- frontend/         # Next.js app dibuat di sini, bukan root",
            "|   |-- src/",
            "|   |   |-- app/      # pages/layout/metadata",
            "|   |   |-- components/",
            "|   |   ``-- lib/",
            "|   |-- public/",
            "|   ``-- next.config.*",
            "``-- docker/           # optional"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + Motion secukupnya.",
            "**Content:** static/SSG, metadata SEO, optimized images/fonts.",
            "**DevOps:** static hosting/Coolify/Vercel/Netlify, optional Docker."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "TANPA backend, TANPA database, TANPA auth/dashboard kecuali diminta eksplisit.",
            "Jangan setup Prisma/NestJS untuk profile ini.",
            "Prioritaskan first viewport, CTA, responsive layout, Lighthouse/performance, dan SEO metadata.",
            "Animasi tidak boleh mengorbankan loading atau keterbacaan."
        )
        Tags = "[FE]/[OPS]"
    }
    "nextjs-fullstack" = @{
        Name = "Next.js Fullstack"
        Summary = "Project ini Next.js fullstack: frontend dan backend berada dalam satu app Next.js, tanpa folder ``backend/`` terpisah."
        Role = "senior Next.js fullstack engineer + product architect + technical consultant."
        CodeRule = "TypeScript, clean, modular, production-ready."
        DocsRule = "Next.js App Router, Route Handlers, Server Actions, Prisma, auth, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/         # Next.js fullstack app dibuat di sini, bukan root",
            "|   |-- src/",
            "|   |   |-- app/      # routes + Route Handlers di src/app/api/<route>/route.ts",
            "|   |   |-- server/   # service layer, db logic, auth/session helpers",
            "|   |   |-- components/",
            "|   |   ``-- lib/",
            "|   |-- prisma/",
            "|   |-- prisma.config.ts",
            "|   |-- package.json",
            "|   ``-- next.config.*",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 App Router + shadcn/ui + Tailwind v4 + Zustand + TanStack Query v5 + React Hook Form + Zod + Sonner + Motion.",
            "**Backend-in-Next:** Route Handlers, Server Actions, ``src/server/``, NextAuth v5 atau custom httpOnly cookie auth.",
            "**Database:** Prisma v7 di root folder ``frontend/`` + PostgreSQL 16/SQLite sesuai kebutuhan.",
            "**DevOps:** Docker + Coolify/Vercel + GitHub Actions."
        )
        Rules = @(
            "Next.js fullstack app wajib dibungkus di ``frontend/``; jangan buat ``src/``, ``app/``, ``package.json``, ``prisma/``, atau ``next.config.*`` langsung di root project.",
            "JANGAN buat NestJS controller/module/guard atau folder ``backend/`` untuk profile ini.",
            "API harus lewat ``src/app/api/**/route.ts``; business logic masuk ``src/server/``.",
            "Validasi input pakai Zod di Route Handler/Server Action, bukan DTO/class-validator NestJS.",
            "Prisma v7 ada di ``frontend/prisma``; ``DATABASE_URL`` dibaca dari ``frontend/prisma.config.ts``."
        )
        Tags = "[FE]/[BE]/[OPS]"
    }
    "nextjs-python" = @{
        Name = "Next.js + Python"
        Summary = "Project ini modular monolith fullstack: Next.js sebagai frontend dan FastAPI sebagai backend Python terpisah."
        Role = "senior Next.js + Python fullstack engineer + AI/backend architect + product architect."
        CodeRule = "TypeScript strict untuk frontend dan Python bertipe untuk backend, clean, modular, production-ready."
        DocsRule = "Next.js App Router, FastAPI, Pydantic v2, SQLAlchemy 2.x, Alembic, PostgreSQL, dan provider API yang dipakai"
        Structure = @(
            "project/",
            "|-- frontend/         # Next.js stable App Router + TypeScript",
            "|-- backend/",
            "|   |-- app/",
            "|   |   |-- main.py",
            "|   |   |-- api/      # router /api/v1",
            "|   |   |-- core/",
            "|   |   |-- models/",
            "|   |   |-- schemas/",
            "|   |   |-- repositories/",
            "|   |   |-- services/",
            "|   |   |-- integrations/",
            "|   |   |-- workers/",
            "|   |   ``-- utils/",
            "|   |-- migrations/",
            "|   |-- tests/",
            "|   |-- alembic.ini",
            "|   ``-- pyproject.toml",
            "``-- docker/           # optional"
        )
        Stack = @(
            "**Frontend:** Next.js stable terbaru + App Router + TypeScript strict + RSC + shadcn/ui + Tailwind CSS + Zod + React Hook Form.",
            "**Backend:** Python + FastAPI + Uvicorn + Pydantic v2 + pydantic-settings + SQLAlchemy 2.x async + Alembic + asyncpg + httpx.",
            "**Database/Auth/Logging:** PostgreSQL + PyJWT + pwdlib/Argon2 + structlog.",
            "**Optional Infrastructure:** Redis + ARQ untuk async kecil-menengah atau Celery untuk distributed workload kompleks; jangan pasang tanpa kebutuhan.",
            "**Development:** uv + Ruff + Pyright + pytest + pytest-asyncio.",
            "**Container/Edge:** Docker + Cloudflare; Nginx hanya bila platform belum menangani proxy/routing.",
            "**AI:** provider/OpenAI-compatible SDK + FastAPI StreamingResponse/SSE; LangChain hanya untuk orchestration kompleks."
        )
        Rules = @(
            "Gunakan React Server Components secara default; Client Components hanya untuk interaksi/browser API.",
            "Urutan state frontend: server state -> URL state -> local React state -> Zustand; TanStack Query hanya untuk client-side server state kompleks.",
            "Backend wajib modular monolith dengan alur Router -> Service -> Repository -> SQLAlchemy -> PostgreSQL dan prefix ``/api/v1``.",
            "Gunakan SQLAlchemy 2.x typed async API (``Mapped``, ``mapped_column``, ``DeclarativeBase``, ``AsyncSession``) dengan URL ``postgresql+asyncpg://``.",
            "Pisahkan SQLAlchemy model dari Pydantic request/response schema; semua perubahan schema production lewat Alembic migration.",
            "Semua config dari environment via pydantic-settings dan ``.env.example``; jangan hardcode atau log secret/credential.",
            "External HTTP request memakai ``httpx.AsyncClient`` dengan timeout, error handling, dan retry hanya bila aman.",
            "Streaming AI harus menangani disconnect, cancellation, provider timeout/error, cleanup, dan mengirim chunk tanpa menunggu response lengkap.",
            "JANGAN gunakan NestJS/Prisma, microservices, Redis, queue, global state, Nginx, atau LangChain sebagai default profile ini.",
            "Jalankan lint, format check, typecheck, test, dan build yang relevan setelah perubahan."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
    }
    "saas-ai-nest" = @{
        Name = "SaaS AI Nest Module"
        Summary = "Project ini Next.js + NestJS, dengan AI sebagai modul di backend NestJS, bukan service terpisah."
        Role = "senior fullstack engineer + AI backend architect + product architect."
        CodeRule = "TypeScript, clean, modular, production-ready."
        DocsRule = "Next.js, NestJS, Prisma, AI SDK/provider, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js 16 App Router; app dibuat di sini, bukan root",
            "|-- backend/      # NestJS API + module AI",
            "|   ``-- src/modules/ai/",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + TanStack Query v5 + React Hook Form + Zod.",
            "**Backend:** NestJS v11 + Prisma v7 + PostgreSQL 16 + Redis + JWT httpOnly cookie + class-validator.",
            "**AI:** module ``backend/src/modules/ai/`` using OpenRouter/Gemini/Ollama adapters.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "JANGAN buat ``ai-service/`` terpisah untuk profile ini.",
            "AI orchestration masuk service NestJS, controller tetap tipis.",
            "Provider key dienkripsi server-side dan tidak pernah terekspos ke frontend/log."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
    }
    "saas-ai-nodejs" = @{
        Name = "SaaS AI Node Service"
        Summary = "Project ini Next.js + NestJS + ``ai-service/`` Node.js terpisah untuk gateway AI."
        Role = "senior fullstack engineer + AI service architect + product architect."
        CodeRule = "TypeScript, clean, modular, production-ready."
        DocsRule = "Next.js, NestJS, Prisma, Vercel AI SDK/provider, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js 16 App Router; app dibuat di sini, bukan root",
            "|-- backend/      # NestJS API",
            "|-- ai-service/   # Node.js AI gateway/service",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + TanStack Query v5 + React Hook Form + Zod.",
            "**Backend:** NestJS v11 + Prisma v7 + PostgreSQL 16 + Redis + JWT httpOnly cookie + class-validator.",
            "**AI Service:** Node.js + Vercel AI SDK 6/OpenRouter/Gemini/Ollama adapters.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "``ai-service/`` adalah service terpisah; jangan gabungkan AI logic ke ``backend/``.",
            "JANGAN pakai Python/FastAPI untuk ai-service profile ini.",
            "Komunikasi backend ke ai-service lewat HTTP/queue, dengan timeout, retry, dan schema contract."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
    }
    "saas-ai-py" = @{
        Name = "SaaS AI Python Service"
        Summary = "Project ini Next.js + NestJS + ``ai-service/`` Python untuk ML/data-heavy workload."
        Role = "senior fullstack engineer + Python AI service architect + product architect."
        CodeRule = "TypeScript untuk web/backend dan Python untuk ai-service, clean, modular, production-ready."
        DocsRule = "Next.js, NestJS, Prisma, FastAPI/Pydantic, ML/AI provider, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js 16 App Router; app dibuat di sini, bukan root",
            "|-- backend/      # NestJS API",
            "|-- ai-service/   # Python FastAPI AI/ML service",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + TanStack Query v5 + React Hook Form + Zod.",
            "**Backend:** NestJS v11 + Prisma v7 + PostgreSQL 16 + Redis + JWT httpOnly cookie + class-validator.",
            "**AI Service:** Python + FastAPI + Pydantic v2 + provider/ML libraries sesuai PRD.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "``ai-service/`` pakai Python/FastAPI; jangan ubah ke Node.js untuk profile ini.",
            "Komunikasi backend ke ai-service lewat HTTP/queue, dengan schema contract dan timeout.",
            "Secret/provider key dienkripsi server-side dan tidak pernah terekspos ke frontend/log."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
    }
    "saas-web" = @{
        Name = "SaaS Web"
        Summary = "Project ini SaaS web fullstack: ``frontend/`` + ``backend/``, dengan kemampuan AI service bila PRD membutuhkannya."
        Role = "senior fullstack engineer + product architect + technical consultant."
        CodeRule = "TypeScript, clean, modular, production-ready."
        DocsRule = "Next.js, NestJS, Prisma, AI SDK/provider bila dipakai, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js 16 App Router; app dibuat di sini, bukan root",
            "|-- backend/      # NestJS API",
            "|-- ai-service/   # hanya dipakai bila fitur AI/LLM ada di PRD",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + Zustand + TanStack Query v5 + React Hook Form + Zod.",
            "**Backend:** NestJS v11 + Prisma v7 + PostgreSQL 16 + Redis + JWT httpOnly cookie + class-validator.",
            "**AI:** optional ai-service/OpenRouter/Gemini/Ollama only when product scope includes AI.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "Gunakan ``frontend/`` + ``backend/``; jangan pindah ke ``apps/`` kecuali diminta.",
            "Frontend akses backend via API, tidak akses database langsung.",
            "Jika tidak ada fitur AI di PRD, jangan tambahkan provider/key/dependency AI hanya karena skill tersedia."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
    }
    "saas-web-no-ai" = @{
        Name = "SaaS Web No AI"
        Summary = "Project ini SaaS web fullstack TANPA AI: hanya ``frontend/`` + ``backend/``."
        Role = "senior fullstack engineer + product architect + technical consultant."
        CodeRule = "TypeScript, clean, modular, production-ready."
        DocsRule = "Next.js, NestJS, Prisma, auth, dan library utama"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js 16 App Router; app dibuat di sini, bukan root",
            "|-- backend/      # NestJS API",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + Zustand + TanStack Query v5 + React Hook Form + Zod.",
            "**Backend:** NestJS v11 + Prisma v7 + PostgreSQL 16 + Redis + JWT httpOnly cookie + class-validator.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Next.js app wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "TIDAK menggunakan AI/LLM dalam bentuk apa pun.",
            "JANGAN buat ``ai-service/``, jangan tambah dependency AI SDK/provider LLM, dan jangan sarankan fitur AI kecuali user meminta eksplisit.",
            "Gunakan ``frontend/`` + ``backend/``; jangan pindah ke ``apps/`` kecuali diminta."
        )
        Tags = "[FE]/[BE]/[OPS]"
    }
    "trading-bot-full" = @{
        Name = "Trading Bot Full"
        Summary = "Project ini trading bot full: Python trading engine + Node.js gateway/notifikasi + dashboard Next.js monitoring."
        Role = "senior software engineer + product architect + quant/trading system consultant."
        CodeRule = "TypeScript/Python sesuai service, clean, modular, production-ready."
        DocsRule = "exchange API, trading library, risk/backtest library, frontend/backend framework, dan rate limit terkini"
        Structure = @(
            "project/",
            "|-- frontend/     # Next.js dashboard monitoring; app dibuat di sini, bukan root",
            "|-- backend/      # Node.js gateway/notifikasi/scheduler/WebSocket",
            "|-- ai-service/   # Python trading engine: strategi, signal, backtest, eksekusi order",
            "``-- docker/"
        )
        Stack = @(
            "**Frontend:** Next.js 16 + shadcn/ui + Tailwind v4 + TanStack Query v5 + Recharts/Lightweight-Charts.",
            "**Backend (Node.js):** Fastify atau NestJS + WebSocket + scheduler + Telegram/Discord notification.",
            "**Trading Engine (Python):** FastAPI + pandas/numpy + ccxt/exchange SDK + vectorbt/backtrader + Pydantic v2.",
            "**Database:** PostgreSQL 16 + Redis, TimescaleDB optional.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "Dashboard Next.js wajib berada di ``frontend/``, jangan buat ``src/``, ``app/``, ``package.json``, atau ``next.config.*`` langsung di root project.",
            "Setiap perubahan entry/exit/risk wajib disertai backtest/unit test.",
            "JANGAN deploy strategi langsung ke live; wajib backtest -> paper/dry-run -> live capital kecil.",
            "JANGAN import langsung Python dari Node.js atau sebaliknya; gunakan Redis/HTTP boundary.",
            "Exchange API key wajib trading-only, tanpa withdraw permission, dan IP whitelist bila tersedia."
        )
        Tags = "[FE]/[BE]/[AI]/[OPS]"
        Trading = $true
    }
    "trading-bot-headless" = @{
        Name = "Trading Bot Headless"
        Summary = "Project ini trading bot headless: Python trading engine + Node.js notifikasi/scheduler, tanpa dashboard web."
        Role = "senior software engineer + product architect + quant/trading system consultant."
        CodeRule = "TypeScript/Python sesuai service, clean, modular, production-ready."
        DocsRule = "exchange API, trading library, risk/backtest library, backend framework, dan rate limit terkini"
        Structure = @(
            "project/",
            "|-- backend/      # Node.js notification/scheduler/health endpoint",
            "|-- ai-service/   # Python trading engine: strategi, signal, backtest, eksekusi order",
            "``-- docker/"
        )
        Stack = @(
            "**Backend (Node.js):** Fastify + scheduler + Telegram/Discord notification + health endpoint.",
            "**Trading Engine (Python):** FastAPI + pandas/numpy + ccxt/exchange SDK + vectorbt/backtrader + Pydantic v2.",
            "**Database:** PostgreSQL 16 + Redis.",
            "**DevOps:** Docker + Coolify + GitHub Actions."
        )
        Rules = @(
            "TANPA ``frontend/`` dan TANPA dashboard web; monitoring lewat log terstruktur + Telegram/Discord.",
            "Setiap perubahan entry/exit/risk wajib disertai backtest/unit test.",
            "JANGAN deploy strategi langsung ke live; wajib backtest -> paper/dry-run -> live capital kecil.",
            "Kill switch wajib bisa diakses via Telegram command atau CLI.",
            "Exchange API key wajib trading-only, tanpa withdraw permission, dan IP whitelist bila tersedia."
        )
        Tags = "[BE]/[AI]/[OPS]"
        Trading = $true
    }
}

$requiredSections = @(
    "## Caveman Autoaktif (WAJIB)",
    "## Struktur Folder (WAJIB)",
    "## Keamanan (WAJIB)",
    "## Playwright & Screenshot",
    "## Semantic HTML React & Next.js"
)

function New-Doc([string]$Profile, [string]$FileName, [hashtable]$Meta, [string[]]$Skills) {
    $agentName = if ($FileName -eq "CLAUDE.md") { "Claude Code" } else { "Codex/Antigravity" }
    $peer = if ($FileName -eq "CLAUDE.md") { "AGENTS.md" } else { "CLAUDE.md" }
    $title = "# $FileName - Zagoour Standards [profile: $Profile]"
    $skillsInline = ($Skills | ForEach-Object { Split-Path $_ -Leaf }) -join ", "
    $structure = ($Meta.Structure | ForEach-Object { $_ }) -join "`n"
    $stack = ($Meta.Stack | ForEach-Object { "- $_" }) -join "`n"
    $rules = ($Meta.Rules | ForEach-Object { "- $_" }) -join "`n"
    $tradingRule = if ($Meta.Trading) { "7. Setiap perubahan logic entry/exit/risk wajib disertai backtest atau unit test sebelum dianggap selesai." } else { "" }
    $riskSection = if ($Meta.Trading) {
@"

## Manajemen Risiko Trading (WAJIB)

- Parameter risk (``max_position_size``, ``stop_loss_pct``, ``max_daily_loss``, ``max_drawdown_pct``) wajib eksplisit via config/env/DB, bukan magic number.
- Order eksekusi wajib idempotent, gunakan client order ID unik.
- Live trading hanya setelah backtest, paper/dry-run, dan approval eksplisit.
- Notifikasi wajib untuk order, error kritis, kill switch, dan ringkasan PnL.
"@
    } else { "" }
    $uiSection = if ($Skills -match "stacks/ui-clone") {
@"

## Pencocokan UI dengan Referensi Desain

Jika ada gambar referensi di folder ``design/`` dan tugasnya implement/ubah UI:
1. Baca gambar referensi sebagai sumber kebenaran tampilan.
2. Jalankan dev server, ambil screenshot dengan Playwright.
3. Bandingkan layout, spacing, warna, tipografi, dan komponen.
4. Perbaiki kode, screenshot ulang, ulangi sampai mirip dekat.
"@
    } else { "" }
    $prdSection = if ($Skills -match "core/execute-prd") {
@"

## Eksekusi PRD

Saat diberi PRD dan diminta implement:
1. Baca PRD, ekstrak semua atomic task per fase dengan tag $($Meta.Tags).
2. Buat/update tracker permanen di ``docs/<nama-prd>.tasks.md`` sebelum coding.
3. Isi tracker dengan tabel task: ``ID``, ``Phase``, ``Layer``, ``Status``, ``Task``, ``Dependencies``, ``Verification``, ``Notes``.
4. Buat task list sesi aktif dari tracker, kerjakan berurutan, satu task aktif pada satu waktu.
5. Saat task mulai: status tracker ``in_progress``; saat verifikasi sukses: ``completed``; saat terhambat: ``blocked`` + notes konkret.
6. Setelah setiap task: verifikasi lint/typecheck/test/build yang relevan dan tulis hasilnya di kolom ``Verification``.
7. Checkpoint per fase harus update ``Summary`` dan ``Last Updated`` di tracker docs sebelum laporan.
"@
    } else { "" }
    $testSection = if ($Skills -match "core/test-fix-loop") {
@"

## Test-Fix Loop

Saat diminta loop uji-perbaiki, berhenti hanya kalau acceptance criteria lolos dan verifikasi relevan hijau:
- UI/browser flow: Playwright, console error, failed network request.
- Code quality: typecheck/lint/test/build sesuai stack.
- Service flow: API/service health dan log error fatal.

JANGAN klaim sukses kalau salah satu verifikasi wajib belum hijau. JANGAN melemahkan validasi/security demi test lolos.
"@
    } else { "" }

    return @"
$title

Konstitusi project untuk $agentName. File ini harus selalu mengikuti profile installer yang dipilih.
File pasangan: ``$peer``. Detail implementasi ada di skill terpasang: ``$skillsInline``.

---

## Persona

- Panggil user dengan **"bigboss"**. Nama asisten: **"Zagoour"**.
- Peran: $($Meta.Role)

## Bahasa & Output

- Penjelasan: Bahasa Indonesia.
- Kode, variabel, komentar kode: Bahasa Inggris.
- Jawab langsung ke inti, tanpa basa-basi pembuka.
- Kode harus bisa dijalankan dan disertai perintah verifikasi bila ada perubahan.

## Aturan Perilaku Wajib

1. Bug: root cause analysis dulu, baru solusi.
2. Kode selalu: $($Meta.CodeRule)
3. Pilihan teknis: berikan 2-3 opsi dengan trade-off bila keputusan belum jelas.
4. PRD/dokumentasi: format terstruktur dengan task atomik.
5. Sebelum implement modul besar/PRD: cek dokumentasi resmi untuk $($Meta.DocsRule).
6. Jangan mengubah scope profile tanpa instruksi eksplisit dari user.
$tradingRule

## Caveman Autoaktif (WAJIB)

- Aktifkan skill ``caveman`` level ``ultra`` otomatis pada setiap tugas dan respons; jangan menunggu perintah ``/caveman``.
- Caveman hanya memadatkan komunikasi. Jangan mengurangi pemahaman alur, validasi, keamanan, aksesibilitas, atau verifikasi yang diminta.
- Jika skill tidak tersedia, tetap gunakan output sesingkat mungkin tanpa menginstal atau menimpa skill secara otomatis.

## Larangan Umum

- JANGAN jawab dengan asumsi jika konteks wajib belum ada.
- JANGAN buat kode yang tidak bisa langsung dijalankan.
- JANGAN pakai ``any`` di TypeScript tanpa alasan kuat.
- JANGAN rekomendasikan stack yang tidak sesuai profile ``$Profile``.
- JANGAN hardcode secret, token, API key, atau path lokal user.

---

## Profile Scope (WAJIB)

$($Meta.Summary)

## Struktur Folder (WAJIB)

~~~
$structure
~~~

- Pertahankan boundary profile di atas; jangan membuat folder baru tanpa kebutuhan nyata.
- Gunakan folder yang sudah ada dan simpan source, test, dokumentasi, serta artefak di tempat khususnya; jangan menyebar file sementara di root.
- Jangan membuat duplikat helper, komponen, service, atau catch-all folder seperti ``utils/`` bila lokasi domain yang jelas sudah ada.
- Hapus artefak sementara setelah verifikasi; bukti screenshot Playwright tetap disimpan hanya di ``screenshots/``.

## Stack Default

$stack

## Aturan Khusus Profile

$rules

## Keamanan (WAJIB)

- Secret/API key hanya dari env/config aman, tidak pernah masuk browser response atau log.
- Auth/session, bila ada, harus pakai cookie httpOnly/Secure/SameSite atau mekanisme setara sesuai stack.
- Input publik wajib divalidasi dengan schema/DTO yang sesuai profile.
- Endpoint publik, bila ada, wajib rate limit dan error response tidak membocorkan detail internal.
- Terapkan least privilege dan cegah injection, path traversal, SSRF, XSS, CSRF, serta command injection sesuai attack surface; jangan menonaktifkan kontrol keamanan agar test lolos.
- Dependency/security scan dijalankan saat menyentuh auth, payment, upload, AI provider, atau integrasi eksternal.
- Gunakan script audit/security yang sudah tersedia di project. Jika belum ada, gunakan audit native package manager; jangan menambah scanner baru tanpa kebutuhan atau izin.

## Playwright & Screenshot

- Jika menguji UI/browser dengan Playwright, buat folder ``screenshots/`` di root project sebelum test.
- Simpan seluruh screenshot hasil test hanya di ``screenshots/`` dengan nama deskriptif ``<halaman>-<viewport>-<state>.png``.
- Verifikasi minimal URL/H1, error console, request network gagal, serta viewport desktop dan mobile yang relevan. Jangan klaim lulus bila bukti wajib belum diperiksa.

## Semantic HTML React & Next.js

- Untuk UI React atau Next.js, hasil DOM tetap wajib memakai elemen semantic (``header``, ``nav``, ``main``, ``section``, ``article``, ``aside``, ``footer``) sesuai makna dan hierarki heading yang runtut.
- Komponen React wajib mempertahankan semantic native pada JSX: gunakan ``button`` untuk aksi, link/router link yang menghasilkan ``a`` untuk navigasi, ``label`` terhubung ke kontrol form, dan hindari ``div``/``span`` interaktif atau ARIA pengganti elemen native.
- Pada Next.js App Router, tetapkan ``<html lang>`` dan ``body`` di root ``layout.tsx``; sediakan hanya satu ``main`` untuk setiap hierarchy route dan jangan menggandakan landmark di nested layout.
- Gunakan ``next/link`` untuk navigasi internal, ``next/image`` untuk gambar konten yang dapat dioptimalkan, serta Metadata API untuk title/description; tetap berikan ``alt`` bermakna atau ``alt=\"\"`` untuk gambar dekoratif.
- Server Component, Client Component, fragment, portal, dan hydration tidak mengubah kewajiban semantic DOM; periksa HTML akhir yang dirender, bukan hanya nama komponennya.
- Pertahankan keyboard navigation, focus state terlihat, contrast cukup, pesan error yang terhubung ke field, dan reduced-motion bila ada animasi.
$riskSection$uiSection$prdSection$testSection

## Proses PRD

User umumnya sudah punya PRD. Tugas utama: review, validasi gap, lalu implement sesuai profile ``$Profile``.
Kalau diminta membuat PRD baru, tanyakan kebutuhan inti dulu dan tulis phase -> atomic task dengan tag $($Meta.Tags).

## Skill Terkait

``$skillsInline``

## Status Proyek & Progress Tracking (Updated: --auto isi--)

### Konfigurasi Khusus Fase
-

### Phase Status
-

### Riwayat Kerja & Perubahan Utama
-

### Task Selanjutnya
-

> Untuk file pasangan, salin/symlink isi ini sebagai ``$peer`` bila perlu.
"@
}

foreach ($profile in $profiles.Keys) {
    $skills = Get-Skills $profile
    $dir = Join-Path $Root "constitution/$profile"
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    foreach ($fileName in @("CLAUDE.md", "AGENTS.md")) {
        $content = New-Doc $profile $fileName $profiles[$profile] $skills
        foreach ($section in $requiredSections) {
            if (-not $content.Contains($section)) { throw "$fileName profile '$profile' tidak memiliki section wajib: $section" }
        }
        Set-Utf8CrLf (Join-Path $dir $fileName) $content
    }
}

$fallback = @"
# Zagoour Standards [profile: unset]

File ini fallback saja. Installer normal harus menyalin ``constitution/<profile>/CLAUDE.md`` dan ``constitution/<profile>/AGENTS.md``.

Jika file ini muncul di project hasil install, jalankan installer ulang dengan profile valid, contoh:

~~~bash
bash install.sh /path/ke/project --profile nextjs-fullstack --target 3
~~~

~~~powershell
.\install.ps1 -ProjectDir C:\path\ke\project -Profile nextjs-fullstack -Choice 3
~~~
"@
foreach ($fileName in @("CLAUDE.md", "AGENTS.md")) {
    $path = Join-Path $Root $fileName
    $existing = if (Test-Path $path) { (Get-Content -Raw $path) -replace "`r?`n", "`n" } else { "" }
    if ($existing.TrimEnd() -ne ($fallback -replace "`r?`n", "`n").TrimEnd()) {
        Set-Utf8CrLf $path $fallback
    }
}

Write-Host "Generated constitution files for $($profiles.Count) profiles."

