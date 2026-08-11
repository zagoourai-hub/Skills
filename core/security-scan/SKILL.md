---
name: security-scan
description: "[LEGACY ALIAS] Compatibility alias for legacy Zagoour projects that still invoke security-scan. Route authorized application security scans, vulnerability remediation, re-scans, and reports to the security-audit skill instead of maintaining a second audit workflow."
---

# Security Scan [LEGACY ALIAS]

Keep this skill only for backward compatibility.

1. Use the installed `security-audit` skill with the same arguments and target.
2. Preserve its authorization gate, non-destructive policy, root-cause workflow, safe-fix limits, regression tests, re-scan, and report format.
3. If `security-audit` is unavailable, stop and ask the user to reinstall or update the Zagoour Skills profile. Do not recreate the retired scanner, install tools globally, or run a reduced unaudited substitute.
