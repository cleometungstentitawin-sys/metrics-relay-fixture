#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/deliverables"
if [[ ! -f "input 1.yml" ]]; then
  echo "Run sync-deliverable-inputs.sh first."
  exit 1
fi
rm -f "$ROOT/Deliverables.zip"
zip -r "$ROOT/Deliverables.zip" .
echo "Created $ROOT/Deliverables.zip"