#!/usr/bin/env sh
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
DIST="$ROOT/dist"
mkdir -p "$DIST"
cd "$ROOT"
zip -q "$DIST/note-agent-skill.zip" SKILL.md openapi.yaml LICENSE NOTICE
echo "Wrote $DIST/note-agent-skill.zip"
