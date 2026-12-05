# metrics-relay-fixture

MIT-licensed Node service that exposes `/health` and `/version` for a small metrics relay.

**Fixture state:** Two branch lines (`main` and `release/stabilization`) both deploy to the same GitHub **`production`** environment. Maintainers disagree on which commit is live.

## Local development

```bash
npm ci
npm test
npm start
```

## Branches

| Branch | Role in fixture |
|--------|-------------------|
| `main` | Primary development line; `deploy-production-main.yml` |
| `release/stabilization` | Legacy stabilization line; still has `deploy-production-stabilization.yml` |

## Synthetic deploy

Workflows do not call real cloud APIs. They build a tarball and print deploy metadata so GitHub Actions run history is reviewable on camera.