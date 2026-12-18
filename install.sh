#!/usr/bin/env bash
# Instala agent-skills: clona o actualiza el repo y enlaza sus skills.
# Uso: ./install.sh [--uninstall]
#      curl -fsSL https://raw.githubusercontent.com/AlexGonRod/agent-skills/main/install.sh | bash
set -euo pipefail

REPO_URL="${AGENT_SKILLS_REPO:-https://github.com/AlexGonRod/agent-skills.git}"
STORE="${AGENT_SKILLS_HOME:-${XDG_DATA_HOME:-$HOME/.local/share}/agent-skills}"
SELF="${BASH_SOURCE[0]:-}"

if [[ -n $SELF ]]; then
  ROOT="$(cd -- "$(dirname -- "$SELF")" && pwd -P)"
  if [[ -d "$ROOT/skills" && -f "$ROOT/scripts/link.sh" ]]; then
    exec bash "$ROOT/scripts/link.sh" "$@"
  fi
fi

if [[ -d "$STORE/.git" ]]; then
  git -C "$STORE" pull --ff-only --quiet
else
  mkdir -p "$(dirname -- "$STORE")"
  git clone --quiet --depth 1 "$REPO_URL" "$STORE"
fi
exec bash "$STORE/scripts/link.sh" "$@"
