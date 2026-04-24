#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
PROJECTS_DIR="$(cd "$TEMPLATE_ROOT/.." && pwd)"

usage() {
  echo "Usage: bash scripts/create-domain-wiki.sh <domain-wiki-name>" >&2
  echo "Example: bash scripts/create-domain-wiki.sh subsidy-wiki" >&2
}

if [[ $# -ne 1 ]]; then
  usage
  exit 1
fi

TARGET_NAME="$1"
TARGET_DIR="$PROJECTS_DIR/$TARGET_NAME"

if [[ "$TARGET_NAME" == *"/"* || "$TARGET_NAME" == "." || "$TARGET_NAME" == ".." ]]; then
  echo "Invalid target name: $TARGET_NAME" >&2
  exit 1
fi

if [[ -e "$TARGET_DIR" ]]; then
  echo "Target already exists: $TARGET_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

rsync -a \
  --exclude='.git' \
  --exclude='.DS_Store' \
  --exclude='.obsidian/workspace.json' \
  "$TEMPLATE_ROOT/" \
  "$TARGET_DIR/"

echo "Created: $TARGET_DIR"
echo
echo "Next steps:"
echo "  1. Open $TARGET_DIR as an Obsidian vault."
echo "  2. Add vault '$TARGET_NAME' to Obsidian Web Clipper."
echo "  3. Set Web Clipper folder to raw/articles."
echo "  4. Run: cd \"$TARGET_DIR\" && git init"
