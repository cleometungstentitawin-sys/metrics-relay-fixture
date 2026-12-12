# Release notes — 1.4.2-hotfix.1

Synthetic fixture only (not production customer data).

## What changed
- Production deploys only from main via deploy-production.yml (concurrency + npm test before publish).
- release/stabilization deploys to staging, not production (DEPLOY_TARGET=staging).
- Version 1.4.2-hotfix.1; default upstream timeout 8000 ms.

## GitHub
- Production environment: deploy from main only.
- main branch: pull request required; status check test must pass.