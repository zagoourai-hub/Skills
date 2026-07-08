#!/bin/bash
# ============================================================
# Zagoour Skills Installer v6.0 (Layered + Profile)
# Install skill sesuai profile project ke Claude Code / Codex / Antigravity
# ============================================================
set -e

GREEN='\033[0;32m'; BLUE='\033[0;34m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Zagoour Skills Installer v6.0          ║${NC}"
echo -e "${BLUE}║  Layered + Profile                      ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
echo ""

# --- Argumen ---
PROJECT_DIR=""
PROFILE=""
CHOICE=""
while [ $# -gt 0 ]; do
  case "$1" in
    --profile) PROFILE="$2"; shift 2 ;;
    --target)  CHOICE="$2"; shift 2 ;;   # 1=claude 2=codex 3=both
    *) [ -z "$PROJECT_DIR" ] && PROJECT_DIR="$1"; shift ;;
  esac
done

[ -z "$PROJECT_DIR" ] && PROJECT_DIR="$(pwd)"
if [ ! -d "$PROJECT_DIR" ]; then
  echo -e "${RED}[ERROR] Folder project tidak ditemukan: $PROJECT_DIR${NC}"; exit 1
fi

# --- Pilih profile kalau belum ---
if [ -z "$PROFILE" ]; then
  echo "Profile tersedia:"
  i=1; PROFILES=()
  for f in "$SCRIPT_DIR"/profiles/*.txt; do
    name="$(basename "$f" .txt)"; PROFILES+=("$name")
    desc="$(head -1 "$f" | sed 's/# Profile: //')"
    echo -e "  ${GREEN}$i${NC}) $desc"; i=$((i+1))
  done
  echo ""
  read -p "Pilih profile (nomor): " pnum
  PROFILE="${PROFILES[$((pnum-1))]}"
fi

PROFILE_FILE="$SCRIPT_DIR/profiles/$PROFILE.txt"
if [ ! -f "$PROFILE_FILE" ]; then
  echo -e "${RED}[ERROR] Profile '$PROFILE' tidak ada.${NC}"
  echo "Pilihan: $(ls "$SCRIPT_DIR/profiles" | sed 's/.txt//' | tr '\n' ' ')"
  exit 1
fi

echo -e "${YELLOW}Project:${NC} $PROJECT_DIR"
echo -e "${YELLOW}Profile:${NC} $PROFILE"
echo ""

# --- Pilih target CLI ---
if [ -z "$CHOICE" ]; then
  echo "Install untuk: 1) Claude Code  2) Codex CLI  3) Keduanya"
  read -p "Pilih (1/2/3): " CHOICE
fi
[ -z "$CHOICE" ] && CHOICE="3"

# --- Baca daftar skill dari profile (abaikan komentar & baris kosong) ---
SKILLS=()
while IFS= read -r line; do
  line="$(echo "$line" | sed 's/#.*//' | xargs)"   # buang komentar + trim
  [ -n "$line" ] && SKILLS+=("$line")
done < "$PROFILE_FILE"

# --- Auto-include loop-engineering jika tersedia ---
# Skill ini tetap manual saat dipakai oleh agent, tapi ikut terpasang saat install.sh dijalankan.
LOOP_SKILL="core/loop-engineering"
if [ -f "$SCRIPT_DIR/$LOOP_SKILL/SKILL.md" ]; then
  loop_exists="0"
  for skill in "${SKILLS[@]}"; do
    if [ "$skill" = "$LOOP_SKILL" ]; then
      loop_exists="1"
      break
    fi
  done
  if [ "$loop_exists" = "0" ]; then
    SKILLS+=("$LOOP_SKILL")
  fi
fi

# --- Fungsi install ke satu target ---
install_to() {
  local base="$1" label="$2"
  echo -e "\n${GREEN}[$label]${NC} Installing ${#SKILLS[@]} skill..."
  for path in "${SKILLS[@]}"; do
    local name="$(basename "$path")"
    local src="$SCRIPT_DIR/$path/SKILL.md"
    if [ ! -f "$src" ]; then echo -e "  ${YELLOW}[SKIP] $path (tidak ada)${NC}"; continue; fi
    mkdir -p "$PROJECT_DIR/$base/$name"
    cp "$src" "$PROJECT_DIR/$base/$name/SKILL.md"
    echo -e "  ✓ $name"
  done
}

case "$CHOICE" in
  1) install_to ".claude/skills" "Claude Code" ;;
  2) install_to ".agents/skills" "Codex/Antigravity" ;;
  3) install_to ".claude/skills" "Claude Code"; install_to ".agents/skills" "Codex/Antigravity" ;;
  *) echo -e "${RED}Pilihan tidak valid${NC}"; exit 1 ;;
esac

# --- Salin constitution (per-profile kalau ada, fallback ke global) + .mcp.json ---
echo -e "\n${GREEN}[Constitution]${NC} Menyalin standar ($PROFILE)..."
CONST_DIR="$SCRIPT_DIR/constitution/$PROFILE"
if [ ! -d "$CONST_DIR" ]; then
  echo -e "  ${RED}[ERROR] Constitution untuk profile '$PROFILE' tidak ditemukan: $CONST_DIR${NC}"
  echo -e "  ${YELLOW}Installer dihentikan agar CLAUDE.md/AGENTS.md tidak salah profile.${NC}"
  exit 1
fi
for f in CLAUDE.md AGENTS.md; do
  if [ -f "$CONST_DIR/$f" ]; then
    cp "$CONST_DIR/$f" "$PROJECT_DIR/$f" && echo -e "  ✓ $f (profile: $PROFILE)"
  else
    echo -e "  ${RED}[ERROR] $f untuk profile '$PROFILE' tidak ditemukan.${NC}"
    exit 1
  fi
done
if [ -f "$SCRIPT_DIR/.mcp.json" ]; then
  if [ -f "$PROJECT_DIR/.mcp.json" ]; then
    echo -e "  ${YELLOW}⚠ .mcp.json sudah ada — dilewati${NC}"
  else
    cp "$SCRIPT_DIR/.mcp.json" "$PROJECT_DIR/.mcp.json"; echo -e "  ✓ .mcp.json"
  fi
fi

echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}Selesai!${NC} Profile '$PROFILE' → ${#SKILLS[@]} skill terinstall."
echo -e "${YELLOW}Berikutnya:${NC} cd \"$PROJECT_DIR\" && npm run dev && claude"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
