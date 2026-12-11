#!/usr/bin/env bash
# Restore frozen task inputs into deliverables/ (160t1354).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEL="$ROOT/deliverables"
BASELINE="${DELIVERABLES_BASELINE:-a951a41}"
mkdir -p "$DEL"

for f in "input 1.yml" "input 2.yml" "input 3.md" "input 4.md"; do
  git -C "$ROOT" show "${BASELINE}:deliverables/${f}" > "$DEL/$f"
done

echo "Wrote deliverables/input 1–4 from baseline ${BASELINE}"