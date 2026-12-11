#!/usr/bin/env bash
# Zip input + final output files for Studio upload (not in repo root).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEL="$ROOT/deliverables"
OUT="${1:-$HOME/Downloads/Deliverables-160t1354.zip}"

for f in "input 1.yml" "input 2.yml" "input 3.md" "input 4.md" \
  "final output 1.yml" "final output 2.yml" "final output 3.md" "final output 4.md"; do
  [[ -f "$DEL/$f" ]] || { echo "Missing $DEL/$f — run sync + copy-deliverable-finals (or manual cp) first."; exit 1; }
done

rm -f "$ROOT/Deliverables.zip" "$OUT"
(cd "$DEL" && zip -r "$OUT" .)
echo "Created $OUT (8 files: input 1–4 + final 1–4)"