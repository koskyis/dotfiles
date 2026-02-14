#!/usr/bin/env bash
# ~/.emacs.d/init.elをコピーしてくる
set -euo pipefail

SRC="${HOME}/.emacs.d/init.el"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DEST_DEFAULT="${REPO_ROOT}/emacs.d/init.el"
DEST="${1:-${DEST_DEFAULT}}"

if [[ ! -f "${SRC}" ]]; then
  echo "Error: source file not found: ${SRC}" >&2
  exit 1
fi

mkdir -p "$(dirname "${DEST}")"
cp "${SRC}" "${DEST}"

echo "Copied: ${SRC} -> ${DEST}"
