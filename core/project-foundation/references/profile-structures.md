# Canonical profile structures

Root `AGENTS.md` or `CLAUDE.md` remains authoritative. These trees extend the existing v6.0 profile rules without requiring speculative folders.

## Shared root

Every profile may contain `docs/`, `.github/workflows/`, and root config only when used. Do not duplicate root documentation inside services.

## CLI profiles

```text
cli-tool/
|-- src/{cli,commands,services,lib}/
|-- tests/
`-- docs/

cli-ai-agent/
|-- src/{cli,agents,providers,config,lib}/
|-- tests/
`-- docs/
```

## Web profiles

```text
landing-page/
|-- frontend/src/{app,components,lib}/
|-- frontend/public/
|-- docker/                 # only if deployment uses it
`-- docs/

nextjs-fullstack/
|-- frontend/src/{app,server,components,lib}/
|-- frontend/prisma/
|-- docker/
`-- docs/

saas-web-no-ai/
|-- frontend/
|-- backend/
|-- docker/
`-- docs/

saas-web/
|-- frontend/
|-- backend/
|-- ai-service/            # only when the PRD has AI
|-- docker/
`-- docs/
```

## AI SaaS profiles

```text
saas-ai-nest/
|-- frontend/
|-- backend/src/modules/ai/
|-- docker/
`-- docs/

saas-ai-nodejs/
|-- frontend/
|-- backend/
|-- ai-service/            # Node.js
|-- docker/
`-- docs/

saas-ai-py/
|-- frontend/
|-- backend/
|-- ai-service/            # Python/FastAPI
|-- docker/
`-- docs/
```

## Trading profiles

```text
trading-bot-headless/
|-- backend/               # gateway, notification, scheduler, health
|-- ai-service/            # Python strategy, signal, backtest, execution
|-- docker/
`-- docs/

trading-bot-full/
|-- frontend/              # monitoring dashboard
|-- backend/               # gateway, notification, scheduler, WebSocket
|-- ai-service/            # Python trading engine
|-- docker/
`-- docs/
```

## Full profile

```text
full/
|-- frontend/
|-- backend/
|-- ai-service/
|-- prisma/                # only when schema is centralized at root
|-- docker/
`-- docs/
```

Inside each service, follow its framework's native layout. Add feature folders when the feature exists; do not pre-create generic layers for future use.
