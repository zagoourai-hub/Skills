#!/bin/bash
# ============================================================
# Loop Engineering Installer v6.0 skill-only
# Tidak mengubah CLAUDE.md, AGENTS.md, profile, constitution, atau skill lama.
# Hanya memasang core/loop-engineering/SKILL.md ke .claude/.agents.
# ============================================================
set -e

GREEN='\033[0;32m'; BLUE='\033[0;34m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR=""
CHOICE=""

while [ $# -gt 0 ]; do
  case "$1" in
    --target) CHOICE="$2"; shift 2 ;;
    *) [ -z "$PROJECT_DIR" ] && PROJECT_DIR="$1"; shift ;;
  esac
done

fail() {
  echo -e "${RED}[ERROR] $1${NC}"
  exit 1
}

install_skill() {
  local base="$1"
  local label="$2"
  local src="$SCRIPT_DIR/core/loop-engineering/SKILL.md"
  [ -f "$src" ] || fail "Skill source tidak ditemukan: $src"
  local dest="$PROJECT_DIR/$base/loop-engineering"
  mkdir -p "$dest"
  cp "$src" "$dest/SKILL.md"
  echo -e "${GREEN}OK skill loop-engineering -> $label: $dest${NC}"
}

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Loop Engineering Installer                ║${NC}"
echo -e "${BLUE}║  Skill only - tidak ubah CLAUDE/AGENTS     ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
echo ""

[ -z "$PROJECT_DIR" ] && PROJECT_DIR="$(pwd)"
[ -d "$PROJECT_DIR" ] || fail "Folder project tidak ditemukan: $PROJECT_DIR"
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"

echo -e "${YELLOW}Project:${NC} $PROJECT_DIR"
echo ""

if [ -z "$CHOICE" ]; then
  echo "Install skill loop-engineering ke:"
  echo "  1) Claude Code saja (.claude/skills)"
  echo "  2) Codex / Antigravity saja (.agents/skills)"
  echo "  3) Keduanya"
  read -p "Pilih target skill (1/2/3): " CHOICE
fi
[ -z "$CHOICE" ] && CHOICE="3"

case "$CHOICE" in
  1) install_skill ".claude/skills" "Claude Code" ;;
  2) install_skill ".agents/skills" "Codex/Antigravity" ;;
  3) install_skill ".claude/skills" "Claude Code"; install_skill ".agents/skills" "Codex/Antigravity" ;;
  *) fail "Pilihan target skill tidak valid" ;;
esac

echo ""
echo -e "${BLUE}Selesai.${NC}"
echo "Catatan: installer ini tidak menyentuh CLAUDE.md atau AGENTS.md."
echo "Loop-engineering tetap manual. Aktif hanya kalau kamu prompt: 'Gunakan skill loop-engineering'."
