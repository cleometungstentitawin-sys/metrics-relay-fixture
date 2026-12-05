#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEL="$ROOT/deliverables"
mkdir -p "$DEL"

cp "$ROOT/.github/workflows/deploy-production-main.yml" "$DEL/input 1.yml"
cp "$ROOT/scripts/templates/deploy-production-stabilization.yml" "$DEL/input 2.yml"
cp "$ROOT/docs/release-notes-draft.md" "$DEL/input 3.md"
cp "$ROOT/docs/branch-comparison.md" "$DEL/input 4.md"

echo "Wrote deliverables/input 1–4"