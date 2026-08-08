#!/usr/bin/env bash
# Zagoour Skills v6.0 Final - cumulative profile installer.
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
  echo "Zagoour Skills v6.0 Final"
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

if [ "$PROFILE" = "nextjs-fullstack" ]; then
  bash "$SCRIPT_DIR/install-nextjs-fullstack-ai.sh" "$PROJECT_DIR" --target "$CHOICE"
else
  bash "$SCRIPT_DIR/install-plus-dependency-maintenance.sh" "$PROJECT_DIR" --profile "$PROFILE" --target "$CHOICE"
fi
