#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ -d .git ]]; then
  echo "Already a git repo. Remove .git first if you want a clean re-init."
  exit 1
fi

npm ci

git init -b main
git add .
git commit -m "main01: baseline main line with primary production deploy"

git checkout -b release/stabilization

node <<'NODE'
const fs = require("fs");
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"));
pkg.version = "1.4.2-hotfix.1";
fs.writeFileSync("package.json", JSON.stringify(pkg, null, 2) + "\n");

const cfg = `"use strict";

/**
 * Runtime configuration for the metrics relay fixture.
 * Stabilization branch carries production-only tuning not yet on main.
 */
module.exports = {
  port: Number(process.env.PORT) || 3000,
  serviceName: "metrics-relay",
  appVersion: process.env.APP_VERSION || "1.4.2-hotfix.1",
  upstreamTimeoutMs: Number(process.env.UPSTREAM_TIMEOUT_MS) || 8000,
  logLevel: process.env.LOG_LEVEL || "debug",
};
`;
fs.writeFileSync("src/config.js", cfg);
NODE

mkdir -p .github/workflows
cp scripts/templates/deploy-production-stabilization.yml .github/workflows/deploy-production-stabilization.yml

git add package.json src/config.js .github/workflows/deploy-production-stabilization.yml
git commit -m "stab04: add stabilization-only production deploy workflow and hotfix config"

git checkout main

echo "Done. Branches:"
echo "  main @ $(git rev-parse --short main) — main deploy workflow only"
echo "  release/stabilization @ $(git rev-parse --short release/stabilization) — second prod workflow + hotfix"