# Release notes — cycle 2025.11 (DRAFT — wrong vs production)

**Maintainers:** synthetic fixture only. This draft assumed `main` at `1.4.0` is what users hit in production.

## Shipped (claimed)

- Metrics relay `1.4.0` on production
- Default upstream timeout 5s
- Log level `info` in production config

## Known issues (claimed)

- Stabilization branch “retired last month” — **incorrect**: `release/stabilization` still auto-deploys on push.

## What production actually served (as of last check)

| Source | Version / behavior |
|--------|---------------------|
| Last main deploy | `1.4.0`, timeout 5s |
| Last stabilization deploy | `1.4.2-hotfix.1`, timeout 8s, log `debug` |

Release notes and on-call runbooks disagree until we pick **one** enforced production path.