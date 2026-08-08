---
name: project-foundation
description: Create and maintain a tidy, profile-aware project structure and a complete docs/ knowledge base. Use for any Zagoour profile when starting or scaffolding a project, organizing folders, creating project documentation, beginning the first PRD, or repairing missing/stale docs such as ARCHITECTURE.md, DECISIONS.md, OPERATIONS.md, README.md, SETUP.md, PRD.md, and PRD.tasks.md. On existing repositories, inspect first and add only what is missing unless the user explicitly requests a reorganization.
---

# Project Foundation

Build a useful project map, not a pile of empty folders. Keep the repository's real structure and its documentation aligned for every Zagoour profile.

## Workflow

1. Inspect `AGENTS.md`, `CLAUDE.md`, profile clues, manifests, and existing files with `rg --files`.
2. Identify the active profile. If it is unclear, infer the nearest profile from the stack and state the assumption.
3. Read [profile-structures.md](references/profile-structures.md) for the matching canonical structure.
4. Read [docs-schema.md](references/docs-schema.md) before creating or updating `docs/`.
5. For a new project, use the matching profile structure as the target while implementing real files.
6. For an existing project, preserve working paths. Do not move or rename code solely to match the canonical tree without explicit approval.
7. Create missing documentation and populate it from repository evidence. Never overwrite useful existing content.
8. Verify every documented command, path, port, service name, and environment key against the repository.
9. Finish by listing created/updated docs, detected profile, and unresolved facts.

## Required `docs/` baseline

Create these files for every profile when they are missing:

```text
docs/
|-- README.md
|-- ARCHITECTURE.md
|-- DECISIONS.md
|-- OPERATIONS.md
|-- SETUP.md
|-- PRD.md
|-- PRD.tasks.md
|-- SECURITY.md
`-- TESTING.md
```

Add only the relevant conditional files:

```text
docs/
|-- API.md             # HTTP, RPC, CLI, webhook, or public integration contract
|-- DATA-MODEL.md      # database, durable state, or schema exists
|-- DEPLOYMENT.md      # deployment/container/CI path exists
|-- AI.md              # model, prompt, tool, retrieval, or provider behavior exists
|-- TRADING.md         # trading profile only
|-- UI.md              # meaningful frontend/design system exists
`-- runbooks/          # create only when a real operational procedure exists
```

Keep `PRD.md` and `PRD.tasks.md` at the `docs/` root for compatibility with `execute-prd` and `loop-engineering`. For named PRDs, use `docs/PRD-<name>.md` and `docs/PRD-<name>.tasks.md`.

## Documentation rules

- Write current repository facts, not generic tutorials.
- Make `docs/README.md` the index linking every documentation file.
- Record architectural decisions append-only in `DECISIONS.md`; do not rewrite history silently.
- Keep secrets and secret values out of docs. Document variable names and where values come from.
- Use `Unknown` plus the exact verification needed when evidence is missing. Do not invent commands or infrastructure.
- Update only documents affected by the code change. Avoid churn in unrelated files.
- Keep commands copy-pasteable and specify their working directory.
- Prefer one canonical location for each fact; link to it instead of duplicating long sections.

## Structure rules

- Reuse the profile structure already declared in root `AGENTS.md` or `CLAUDE.md` when it differs from the reference.
- Do not create empty speculative layers, placeholder services, or duplicate `utils` folders.
- Put shared cross-service documentation in root `docs/`; keep service-specific implementation notes near that service only when necessary.
- Keep generated output, caches, dependencies, secrets, and runtime data outside source folders and out of Git.
- Add a new top-level folder only when it owns real code or operational files.

## Existing repository safety

Before changing structure:

```text
1. Map current import, script, build, Docker, and CI paths.
2. Search every caller/reference of any path considered for relocation.
3. Prefer documenting the existing valid layout.
4. Ask before a cross-folder move that changes imports, deployment, or persisted paths.
```

This skill may add missing docs automatically when project setup or first-PRD work is requested. It must not perform a broad reorganization merely because the repository differs cosmetically from the reference.
