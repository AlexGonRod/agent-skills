#!/usr/bin/env bash
# Enlaza las skills del repo en Claude Code, pi y OpenCode.
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
SRC="$ROOT/skills"
MODE=install

case "${1:-}" in
  "") ;;
  --uninstall) MODE=uninstall ;;
  -h|--help) echo "Uso: install.sh [--uninstall]"; exit 0 ;;
  *) echo "Opción desconocida: $1 (usa --help)" >&2; exit 2 ;;
esac

TARGETS=(
  "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
  "${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}/skills"
  "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills"
)

shopt -s nullglob
SKILLS=()
for dir in "$SRC"/*/; do
  [[ -f "$dir/SKILL.md" ]] && SKILLS+=("$(basename "$dir")")
done
if (( ${#SKILLS[@]} == 0 )); then
  echo "No se encontraron skills en $SRC" >&2
  exit 1
fi

for target in "${TARGETS[@]}"; do
  for skill in "${SKILLS[@]}"; do
    dest="$target/$skill"
    if [[ $MODE == uninstall ]]; then
      [[ -L $dest ]] && rm "$dest"
      continue
    fi
    if [[ -e $dest && ! -L $dest ]]; then
      echo "Aviso: $dest existe y no es un symlink; se omite" >&2
      continue
    fi
    mkdir -p "$target"
    ln -sfn "$SRC/$skill" "$dest"
  done
  echo "$MODE: ${#SKILLS[@]} skills en $target"
done
