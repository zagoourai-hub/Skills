#!/usr/bin/env bash
# Additive wrapper: runs the original v6.0 installer, then installs project-foundation.
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR=""
PROFILE=""
CHOICE=""

while [ $# -gt 0 ]; do
  case "$1" in
    --profile) PROFILE="$2"; shift 2 ;;
    --target) CHOICE="$2"; shift 2 ;;
    *) [ -z "$PROJECT_DIR" ] && PROJECT_DIR="$1"; shift ;;
  esac
done

[ -n "$PROJECT_DIR" ] || PROJECT_DIR="$(pwd)"
[ -d "$PROJECT_DIR" ] || { echo "[ERROR] Folder project tidak ditemukan: $PROJECT_DIR" >&2; exit 1; }
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"

if [ -z "$PROFILE" ]; then
  profiles=()
  i=1
  for file in "$SCRIPT_DIR"/profiles/*.txt; do
    profiles+=("$(basename "$file" .txt)")
    printf '  %s) %s\n' "$i" "$(head -1 "$file" | sed 's/^# Profile: //')"
    i=$((i + 1))
  done
  read -r -p "Pilih profile (nomor): " number
  PROFILE="${profiles[$((number - 1))]:-}"
fi
[ -f "$SCRIPT_DIR/profiles/$PROFILE.txt" ] || { echo "[ERROR] Profile tidak valid: $PROFILE" >&2; exit 1; }

if [ -z "$CHOICE" ]; then read -r -p "Target: 1) Claude  2) Codex/Antigravity  3) Keduanya [3]: " CHOICE; fi
[ -n "$CHOICE" ] || CHOICE="3"
case "$CHOICE" in 1|2|3) ;; *) echo "[ERROR] Target tidak valid" >&2; exit 1 ;; esac

bash "$SCRIPT_DIR/install.sh" "$PROJECT_DIR" --profile "$PROFILE" --target "$CHOICE"

skill_source="$SCRIPT_DIR/core/project-foundation"
[ -f "$skill_source/SKILL.md" ] || { echo "[ERROR] project-foundation tidak ditemukan" >&2; exit 1; }

install_project_foundation() {
  destination="$PROJECT_DIR/$1/project-foundation"
  mkdir -p "$destination"
  cp -R "$skill_source"/. "$destination"/
  echo "  OK  project-foundation -> $2"
}

echo ""
echo "[Add-on] Installing project-foundation for profile '$PROFILE'..."
case "$CHOICE" in
  1) install_project_foundation ".claude/skills" "Claude Code" ;;
  2) install_project_foundation ".agents/skills" "Codex/Antigravity" ;;
  3) install_project_foundation ".claude/skills" "Claude Code"; install_project_foundation ".agents/skills" "Codex/Antigravity" ;;
esac
