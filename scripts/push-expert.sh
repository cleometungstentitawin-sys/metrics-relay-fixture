#!/usr/bin/env bash
# Push to cleometungstentitawin-sys/metrics-relay-fixture (task 160t1354 recording).
set -euo pipefail
cd "$(dirname "$0")/.."
export METRICS_RELAY_GITHUB=cleometungstentitawin-sys/metrics-relay-fixture
exec ./scripts/push-origin.sh "$@"