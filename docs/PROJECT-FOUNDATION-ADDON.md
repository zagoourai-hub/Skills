# Project Foundation add-on

This additive extension leaves every v6.0 file unchanged and adds one universal skill for all 12 profiles.

## Install

Windows:

```powershell
pwsh -ExecutionPolicy Bypass -File .\install-plus-project-foundation.ps1 -ProjectDir "D:\Project\MyApp" -Profile nextjs-fullstack -Choice 3
```

Linux, macOS, or Git Bash:

```bash
bash install-plus-project-foundation.sh /path/to/project --profile nextjs-fullstack --target 3
```

The wrapper runs the original installer first, then copies the complete structured skill folder to the selected AI target. Existing skills, profiles, constitutions, and installers are not replaced.

Invoke the installed skill with `$project-foundation`, or ask the AI to initialize project documentation, organize the project structure, scaffold a new project, or begin the first PRD. The skill creates the missing `docs/` baseline from real repository evidence and keeps existing content.
