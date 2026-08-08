# Next.js fullstack AI add-on

This additive installer keeps all previous entries unchanged and reuses the existing `stacks/ai-service/SKILL.md` for the `nextjs-fullstack` profile.

Windows:

```powershell
pwsh -ExecutionPolicy Bypass -File .\install-nextjs-fullstack-ai.ps1 -ProjectDir "D:\Project\MyApp" -Choice 3
```

Linux, macOS, or Git Bash:

```bash
bash install-nextjs-fullstack-ai.sh /path/to/project --target 3
```

The installer includes the normal `nextjs-fullstack` skills, `project-foundation`, `dependency-maintenance`, and `ai-service`. Installing `ai-service` does not create a separate service automatically; the AI chooses a Next.js-native module or a separate Node.js/Python service only when the project requirements need it.
