#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${ROOT_DIR}/governance-capture"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"

install_link() {
  local target_dir="$1"
  local target_path="${target_dir}/governance-capture"

  mkdir -p "${target_dir}"
  rm -rf "${target_path}"
  ln -s "${SOURCE_DIR}" "${target_path}"
  printf 'linked %s -> %s\n' "${target_path}" "${SOURCE_DIR}"
}

install_link "$HOME/.claude/skills"
install_link "$HOME/.agents/skills"
install_link "${CODEX_HOME_DIR}/skills"
