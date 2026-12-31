#!/usr/bin/env bash
# UNBEATABLE PT-BR - instalador para Steam Deck / Linux (jogo via Proton)
# Uso:
#   ./install.sh [--force] [PASTA_UNBEATABLE_Data]
#   ./install.sh --restore [PASTA_UNBEATABLE_Data]
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$HERE/files"

# nome| caminho relativo dentro de UNBEATABLE_Data
FILES=(
  "catalog.bin|StreamingAssets/aa/catalog.bin"
  "localization-string-tables-english_assets_all.bundle|StreamingAssets/aa/StandaloneWindows64/localization-string-tables-english_assets_all.bundle"
  "localization-locales_assets_all.bundle|StreamingAssets/aa/StandaloneWindows64/localization-locales_assets_all.bundle"
  "Assembly-CSharp.dll|Managed/Assembly-CSharp.dll"
)

declare -A ORIG=(
  [catalog.bin]=f8a74c5b79f0a665ccc48b96ba56055d
  [localization-string-tables-english_assets_all.bundle]=2f528f73564b51a1ce38b99f12073fc0
  [localization-locales_assets_all.bundle]=c823e48d34288b3a1e6d5de66c1fb223
  [Assembly-CSharp.dll]=9024c4679f7855e553bf62ea83d28e8a
)
declare -A PATCHED=(
  [catalog.bin]=942b0c925b91f830422c661e06f2d4b1
  [localization-string-tables-english_assets_all.bundle]=7957aa8eeee084a08a75f6262c76acc2
  [localization-locales_assets_all.bundle]=660404a6d024b22ad2617a3a712c922d
  [Assembly-CSharp.dll]=34ae05bc1f8bf07d82d6c20c81cda61c
)

MODE=install
FORCE=0
DATA=""
for a in "$@"; do
  case "$a" in
    --restore) MODE=restore ;;
    --force) FORCE=1 ;;
    -h|--help) sed -n '2,5p' "$0"; exit 0 ;;
    *) DATA="$a" ;;
  esac
done

md5() { md5sum "$1" | cut -d' ' -f1 | tr -d '\\'; }

find_data() {
  local g
  for g in \
    "$HOME/Games/UnbeatablejDJPO/UNBEATABLE_Data" \
    "$HOME/Games/UNBEATABLE/UNBEATABLE_Data" \
    "/run/media/deck/SD Deck/Games/UnbeatablejDJPO/UNBEATABLE_Data"; do
    if [ -f "$g/StreamingAssets/aa/catalog.bin" ]; then echo "$g"; return 0; fi
  done
  local roots=()
  [ -d /run/media ] && roots+=(/run/media)
  [ -d "$HOME/Games" ] && roots+=("$HOME/Games")
  [ -d "$HOME/.local/share/Heroic" ] && roots+=("$HOME/.local/share/Heroic")
  [ -d "$HOME/.config/heroic" ] && roots+=("$HOME/.config/heroic")
  [ -d "$HOME/.var/app/com.heroicgameslauncher.hgl" ] && roots+=("$HOME/.var/app/com.heroicgameslauncher.hgl")
  local r d found
  for r in "${roots[@]}"; do
    found="$(find "$r" -maxdepth 6 -type d -name UNBEATABLE_Data 2>/dev/null | while IFS= read -r d; do [ -f "$d/StreamingAssets/aa/catalog.bin" ] && echo "$d"; done | head -n 1)"
    if [ -n "$found" ]; then echo "$found"; return 0; fi
  done
  return 1
}

if [ -z "$DATA" ]; then DATA="$(find_data || true)"; fi
DATA="${DATA%/}"
if [ -z "$DATA" ] || [ ! -f "$DATA/StreamingAssets/aa/catalog.bin" ]; then
  echo "Nao encontrei a pasta UNBEATABLE_Data (com StreamingAssets/aa/catalog.bin)."
  echo "Passe o caminho na linha de comando, por exemplo:"
  echo "  ./install.sh \"/run/media/deck/SD Deck/Games/UnbeatablejDJPO/UNBEATABLE_Data\""
  exit 1
fi

GAME_DIR="$(dirname "$DATA")"
BACKUP="$GAME_DIR/UNBEATABLE_ptbr_backup"

if [ "$MODE" = restore ]; then
  n=0
  for entry in "${FILES[@]}"; do
    name="${entry%%|*}"
    rel="${entry#*|}"
    if [ -f "$BACKUP/$name" ]; then
      cp -f "$BACKUP/$name" "$DATA/$rel"
      echo "restaurado: $rel"
      n=$((n + 1))
    fi
  done
  if [ "$n" -gt 0 ]; then echo "Pronto: $n arquivo(s) original(is) de volta."; else echo "Nenhum backup em $BACKUP"; fi
  exit 0
fi

if pgrep -fi 'UNBEATABLE\.exe' >/dev/null 2>&1; then
  echo "Feche o jogo antes de instalar (UNBEATABLE.exe esta rodando)."
  exit 1
fi

applied=0
skipped=0
for entry in "${FILES[@]}"; do
  name="${entry%%|*}"
  rel="${entry#*|}"
  dst="$DATA/$rel"
  if [ ! -f "$dst" ]; then echo "ERRO: nao existe $dst"; exit 1; fi
  cur="$(md5 "$dst")"
  if [ "$cur" = "${PATCHED[$name]}" ]; then
    echo "ja instalado: $rel"
    skipped=$((skipped + 1))
    continue
  fi
  if [ "$cur" != "${ORIG[$name]}" ] && [ "$FORCE" -ne 1 ]; then
    echo "AVISO: $rel nao e a versao esperada do build 2.6.1-rc-1 (md5 $cur) - arquivo mantido como esta."
    echo "       Use --force para aplicar mesmo assim."
    continue
  fi
  mkdir -p "$BACKUP"
  if [ ! -f "$BACKUP/$name" ]; then cp -p "$dst" "$BACKUP/$name"; fi
  cp -f "$SRC/$name" "$dst"
  echo "aplicado: $rel"
  applied=$((applied + 1))
done

echo
echo "Instalacao concluida ($applied aplicado(s), $skipped ja estava(m) instalado(s))."
echo "Backup dos originais em: $BACKUP"
echo "Desinstalar: ./install.sh --restore"
