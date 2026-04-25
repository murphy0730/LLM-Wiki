#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <destination-dir>" >&2
  exit 2
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC="$ROOT_DIR/templates/llmwiki-starter"
DEST="$1"

if [ -e "$DEST" ] && [ "$(find "$DEST" -mindepth 1 -maxdepth 1 | head -n 1)" != "" ]; then
  echo "error: destination exists and is not empty: $DEST" >&2
  exit 1
fi

mkdir -p "$DEST"
cp -R "$SRC"/. "$DEST"/

echo "Initialized LLM Wiki starter at: $DEST"
echo "Next steps:"
echo "1. Put source files under raw/books, raw/articles, or raw/notes"
echo "2. Configure your agent to read CLAUDE.md or copy its content into the agent's project rules file"
echo "3. Run your extraction workflow"
echo "4. Start recon, then ingest chapter by chapter"
