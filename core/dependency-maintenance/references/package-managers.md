# Package-manager commands

Use only the manager already selected by the repository. Check `<manager> --version` and `<manager> <command> --help` when the installed major version differs from its current documentation.

## Contents

- [Detection order](#detection-order)
- [npm](#npm)
- [pnpm](#pnpm)
- [Yarn](#yarn)
- [uv](#uv)
- [pip and requirements files](#pip-and-requirements-files)
- [Poetry](#poetry)
- [Other managers](#other-managers)

## Detection order

1. `packageManager` field or runtime pin.
2. Workspace configuration.
3. Existing lockfile.
4. Manifest only when no lockfile or manager declaration exists.

Conflicting lockfiles are a finding. Do not choose one by deleting the others.

## npm

Read-only:

```bash
npm outdated
npm audit
npm ls --all
```

Authorized targeted update:

```bash
npm update <package>
npm install <package>@<explicit-version>
```

Use workspaces from their configured root. Never use `npm audit fix --force`.

## pnpm

Read-only:

```bash
pnpm outdated -r
pnpm audit
pnpm list -r --depth Infinity
```

Authorized targeted update:

```bash
pnpm up <package>
pnpm up <package>@<explicit-version>
```

Do not add `--latest` unless a major/latest upgrade is explicitly requested.

## Yarn

Detect Classic versus Modern from `packageManager`, `.yarnrc.yml`, and `yarn --version`.

Yarn Classic read-only:

```bash
yarn outdated
yarn audit
```

Yarn Modern read-only security audit:

```bash
yarn npm audit -A -R
```

For Modern Yarn, query targeted package metadata with `yarn npm info <package>`; do not introduce a separate bulk-update checker. Authorized upgrades use `yarn up <package>@<version>` after confirming the installed Yarn help.

## uv

Read-only and lock-safe:

```bash
uv lock --check
uv tree --locked
```

Authorized targeted update:

```bash
uv lock --upgrade-package <package>
uv sync --locked
```

Use `uv add "<package><constraint>" --upgrade-package <package>` when the declared constraint must change. Do not edit `uv.lock` manually.

## pip and requirements files

Environment inspection:

```bash
python -m pip check
python -m pip list --outdated
```

Treat the repository's requirements/constraints input and lock-generation command as authoritative. Do not upgrade only the active environment and pretend the project was updated. Use `pip-audit` only if already available or explicitly approved for one-off installation.

## Poetry

Read-only:

```bash
poetry check --lock
poetry show --outdated
poetry show --tree
```

Authorized targeted update:

```bash
poetry update <package>
poetry add "<package>@<explicit-version>"
```

## Other managers

Inspect the checked-in declaration, lockfile, installed CLI help, and official documentation. Keep audit read-only and targeted. Do not guess commands or install a replacement manager.
