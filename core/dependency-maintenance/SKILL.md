---
name: dependency-maintenance
description: Audit, troubleshoot, and safely maintain project dependencies across Node.js and Python projects. Trigger automatically when the user asks about outdated packages, dependency vulnerabilities, CVEs, version conflicts, peer dependency errors, lockfile drift, package upgrades, dependency cleanup, or adding and removing packages. Default to read-only audit and recommendations. Modify manifests, lockfiles, installed packages, runtimes, or package-manager configuration only when the user explicitly requests the change.
---

# Dependency Maintenance

Preserve reproducibility first. Use the repository's existing package manager and make the smallest dependency change that solves the actual problem.

## Modes

| Mode | Writes files | Permission |
|---|---:|---|
| `audit` | No | Default for ambiguous requests |
| `security-audit` | No | May auto-trigger for vulnerability questions |
| `safe-upgrade` | Yes | Require explicit upgrade request |
| `major-plan` | No | Default for major-version requests unless implementation is explicit |
| `major-upgrade` | Yes | Require explicit package and upgrade scope |
| `cleanup` | Yes | Require explicit removal request |

Installing this skill in every profile does not make it run during unrelated coding work.

## Workflow

1. Inspect repository state before any package-manager command:

   ```text
   git status --short
   manifests, lockfiles, workspace files, runtime pins, Dockerfiles, and CI files
   package-manager name and version
   validation scripts per service
   ```

2. Detect the authoritative package manager from `packageManager`, lockfiles, and workspace configuration. Never mix managers or generate a second lockfile.
3. Read [package-managers.md](references/package-managers.md) for ecosystem-specific commands.
4. Run read-only checks from each relevant workspace or service root. Treat audit commands that exit nonzero because they found issues as successful scans with findings.
5. Classify findings by urgency and risk:

   ```text
   exploitable security issue
   broken or incompatible dependency graph
   unsupported runtime or framework
   safe patch/minor update
   major update requiring migration
   suspected unused dependency requiring code search
   ```

6. For current versions, CVE remediation, or major upgrades, verify the registry metadata and official package/framework release notes. Do not rely on remembered latest versions.
7. Stop after the report unless the user explicitly requested changes.
8. If changes are authorized, update one coherent dependency group at a time, keep the existing manager and lockfile, then run the smallest complete validation gate.
9. Report manifest and lockfile changes, verification results, remaining findings, and deferred major upgrades.

## Read-only audit

Include:

- direct versus transitive dependency;
- production versus development scope;
- installed, declared, wanted, and latest versions when the manager exposes them;
- advisory ID, severity, affected path, reachable feature when discoverable, and available fix;
- peer/engine/runtime incompatibilities;
- lockfile consistency and duplicate lockfiles;
- suspicious unused packages only after searching imports, scripts, configuration, plugins, dynamic loading, and build tooling.

Do not label a dependency unused from an import scan alone. Config-driven packages and CLIs often have no source import.

## Change gate

Proceed only within the explicit scope:

- `upgrade dependencies` means compatible patch/minor updates within declared constraints unless the user says `latest`, `major`, or names a target version.
- Apply security fixes narrowly. Explain when the only fix is major, an override, a fork, or package replacement.
- For coupled packages such as framework cores, adapters, plugins, types, and generated clients, upgrade the compatible group together.
- Read the official migration guide before changing a major framework, runtime, ORM, build tool, or test runner.
- Preserve private registries, workspace protocols, patches, overrides, optional groups, platform markers, and runtime constraints.
- Update `docs/SETUP.md`, `docs/ARCHITECTURE.md`, or `docs/DECISIONS.md` only when the effective setup or architecture changed.

## Prohibited shortcuts

- Never run `npm audit fix --force` or an equivalent forced major upgrade.
- Never delete a lockfile or dependency directory to hide a resolver error.
- Never hand-edit generated lockfiles.
- Never mass-upgrade unrelated packages while fixing one conflict or advisory.
- Never weaken tests, type checking, engines, peer constraints, or security controls to make an upgrade pass.
- Never add a new dependency-management tool when the repository's manager can do the job.
- Never upgrade global tools, system runtimes, base images, CI actions, or production deployments unless explicitly included.
- Never expose registry tokens or credentials in commands, logs, or reports.
- Never commit or publish automatically.

## Verification gate

After an authorized change:

1. Confirm only the intended manifest and lockfile changed.
2. Validate lockfile and dependency-tree consistency with the existing manager.
3. Run the repository's available checks in the affected service:

   ```text
   typecheck
   lint
   unit/integration tests
   build
   targeted runtime or browser smoke test when behavior changed
   ```

4. Re-run the relevant security audit for security work.
5. Search for removed or renamed APIs when a package changed behavior.

If validation fails, diagnose the shared root cause. Revert only this skill's own attempted change when safe; never discard unrelated user work.

## Report

```text
Mode:
Package manager and workspace:
Findings by severity:
Changes made or proposed:
Manifest/lockfile impact:
Validation commands and results:
Deferred major upgrades or blockers:
Official sources checked:
```
