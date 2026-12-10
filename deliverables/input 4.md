# Branch comparison summary (exported before cutover)

Repo: `metrics-relay-fixture` (synthetic OSS fixture)  
Compared: `main` vs `release/stabilization`  
Generated: local export for Dawn input — not live customer data.

## Commits on `release/stabilization` not on `main`

| Commit (short) | Summary | Release-critical? |
|----------------|---------|-------------------|
| `stab01` | Bump `package.json` to `1.4.2-hotfix.1` | Yes — version string |
| `stab02` | Raise `UPSTREAM_TIMEOUT_MS` default to 8000 in `src/config.js` | Yes — runtime |
| `stab03` | Set default `LOG_LEVEL` to `debug` on stabilization line | Maybe — ops noise |
| `stab04` | Add `deploy-production-stabilization.yml` | Yes — **second prod path** |

## Commits on `main` not on `release/stabilization`

| Commit (short) | Summary | Release-critical? |
|----------------|---------|-------------------|
| `main01` | README: document public API `/version` | No — docs only |
| `main02` | Tighten eslint unused-vars | No — CI only |

## Workflow collision

Both branches register a workflow that uses GitHub Environment **`production`** on `push`.

## Reconciliation notes (to fill during task)

- [ ] Cherry-pick or merge stabilization runtime fixes into `main`
- [ ] Retire stabilization deploy workflow or restrict to non-prod environment
- [ ] Align release notes with single production commit