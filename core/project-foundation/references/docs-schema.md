# Documentation schema

Use this as the minimum heading contract. Omit sections that truly do not apply; never fill them with generic prose.

## `README.md`

- Project documentation index
- One-line purpose and detected profile
- Links grouped as product, engineering, and operations
- Documentation ownership and last verified date

## `ARCHITECTURE.md`

- System context and boundaries
- Repository/service map
- Runtime request or command flow
- Dependency and data flow
- Trust boundaries
- Constraints and known limits

## `DECISIONS.md`

For each decision: ID/date, status, context, decision, consequences, and superseded decision if any. Append new records; retain old decisions as history.

## `OPERATIONS.md`

- Services and health signals
- Start, stop, restart, and smoke-test commands
- Logs, metrics, alerts, backup/restore, and incident entry points
- Common failure symptoms linked to real runbooks

## `SETUP.md`

- Prerequisites with verified versions
- Environment variable names and source of values
- Install, database/bootstrap, development, and verification commands
- Platform-specific notes only when needed

## `PRD.md`

- Problem, users, scope, non-goals
- Functional and non-functional requirements
- Phases, acceptance criteria, dependencies, and risks

## `PRD.tasks.md`

- Source PRD and last update
- Tasks grouped by phase with stable IDs
- Status: `pending`, `in_progress`, `completed`, `blocked`, or `skipped`
- Acceptance check and verification evidence per completed task

## `SECURITY.md`

- Data classification and trust boundaries
- Authentication/authorization model
- Secret handling and security controls
- Reporting path, audit commands, and known accepted risks

## `TESTING.md`

- Test levels and locations
- Commands per service and required environment
- Fixtures/test data, coverage expectations, and manual smoke checks

## Conditional files

- `API.md`: base paths, auth, endpoint/command contracts, examples, errors, versioning
- `DATA-MODEL.md`: entities, relationships, ownership, migrations, retention, backup
- `DEPLOYMENT.md`: environments, CI/CD flow, config, rollout, rollback, verification
- `AI.md`: providers/models, prompt/tool flow, safety, evaluation, fallback, cost controls
- `TRADING.md`: market/data sources, strategy lifecycle, risk controls, order flow, recovery
- `UI.md`: routes, layout, component boundaries, design tokens, accessibility, responsive rules
- `runbooks/<incident>.md`: trigger, impact, diagnosis, mitigation, recovery, verification, escalation
