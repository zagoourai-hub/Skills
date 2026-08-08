# Dependency Maintenance add-on

This additive extension keeps all previous v6.0 entries unchanged and installs `dependency-maintenance` for every profile together with the earlier `project-foundation` add-on.

## Install

Windows:

```powershell
pwsh -ExecutionPolicy Bypass -File .\install-plus-dependency-maintenance.ps1 -ProjectDir "D:\Project\MyApp" -Profile nextjs-fullstack -Choice 3
```

Linux, macOS, or Git Bash:

```bash
bash install-plus-dependency-maintenance.sh /path/to/project --profile nextjs-fullstack --target 3
```

The selected profile receives the complete structured skill folder in `.claude/skills`, `.agents/skills`, or both. Use `$dependency-maintenance` manually, or ask about outdated packages, vulnerabilities, dependency conflicts, lockfile drift, or upgrades. Audit is read-only by default; dependency and lockfile changes require an explicit request.
