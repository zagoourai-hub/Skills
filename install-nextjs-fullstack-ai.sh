#!/usr/bin/env bash
# Additive nextjs-fullstack installer with the existing ai-service skill.
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR=""
CHOICE=""

while [ $# -gt 0 ]; do
  case "$1" in
    --target) CHOICE="$2"; shift 2 ;;
    *) [ -z "$PROJECT_DIR" ] && PROJECT_DIR="$1"; shift ;;
  esac
done

[ -n "$PROJECT_DIR" ] || PROJECT_DIR="$(pwd)"
[ -d "$PROJECT_DIR" ] || { echo "[ERROR] Folder project tidak ditemukan: $PROJECT_DIR" >&2; exit 1; }
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"
[ -n "$CHOICE" ] || CHOICE="3"
case "$CHOICE" in 1|2|3) ;; *) echo "[ERROR] Target tidak valid" >&2; exit 1 ;; esac

bash "$SCRIPT_DIR/install-plus-dependency-maintenance.sh" "$PROJECT_DIR" --profile nextjs-fullstack --target "$CHOICE"

skill_source="$SCRIPT_DIR/stacks/ai-service/SKILL.md"
[ -f "$skill_source" ] || { echo "[ERROR] ai-service tidak ditemukan" >&2; exit 1; }

install_ai_service() {
  destination="$PROJECT_DIR/$1/ai-service"
  mkdir -p "$destination"
  cp "$skill_source" "$destination/SKILL.md"
  echo "  OK  ai-service -> $2"
}

echo ""
echo "[Add-on] Installing ai-service for nextjs-fullstack..."
case "$CHOICE" in
  1) install_ai_service ".claude/skills" "Claude Code" ;;
  2) install_ai_service ".agents/skills" "Codex/Antigravity" ;;
  3) install_ai_service ".claude/skills" "Claude Code"; install_ai_service ".agents/skills" "Codex/Antigravity" ;;
esac
