# Dawn task 160t1354 — recording guide (deploy path consolidation)

Use this locally; **do not show this file on camera** unless you rename it and treat it as your own notes off-screen.

## Before you record

1. Run `./scripts/init-fixture-git.sh` if `.git` does not exist yet.
2. Run `./scripts/bootstrap-github.sh <your-gh-user>/metrics-relay-fixture` (use a **dedicated** GitHub account with no PII in profile).
3. Run `./scripts/sync-deliverable-inputs.sh` — upload these as **input 1–4** in Deliverables.zip (unchanged copies of starting state).
4. TaskRecorder plan (paste the 5 steps from Studio).
5. Dock, clock with seconds, Accessibility Inspector icon (no window), dark/light tweak, hide Finder Recents.

## Opening (≤2 min)

- Goal from Studio verbatim.
- Phases 1–4 from your approved idea (history → YAML map → branch diff → fix + dry run).
- Open **empty** VS Code window, then load repo from local clone (not Recents with your name).

## Phase 1 — GitHub Actions (~4–6 min)

**Where:** github.com → your fixture repo → **Actions**

- Filter workflows: both “Deploy production (main)” and “Deploy production (stabilization)”.
- Point out runs from **different branches** close in time, both succeeding.
- Open **Environments** → `production` — note same environment name on both workflows.

**Say:** green checks do not mean a single source of truth for prod.

## Phase 2 — Workflow YAML (~5–7 min)

**Where:** VS Code — `.github/workflows/`

- Side-by-side `deploy-production-main.yml` and `deploy-production-stabilization.yml`.
- Trace: `on.push.branches` → `jobs.deploy.environment.name: production`.
- Note missing **concurrency** group across workflows (race possible).

**Artifact:** sketch on screen or in a scratch `artifact 1.md` (optional) mapping triggers → environment.

## Phase 3 — Branch diff (~6–8 min)

**Where:** Terminal + VS Code

```bash
git fetch origin
git log --oneline main..origin/release/stabilization
git log --oneline origin/release/stabilization..main
git diff main origin/release/stabilization -- src/config.js package.json
```

- Decide (judgment call 1): cherry-pick stabilization runtime fixes onto `main` — **do not** one-click merge whole branch if it reintroduces the second workflow file without a plan.
- Apply on a working branch, e.g. `fix/single-production-path`:

```bash
git checkout main
git pull
git checkout -b fix/single-production-path
# Bring over src/config.js + package.json version from stabilization manually or cherry-pick
```

Compare to **input 4** and update `docs/branch-comparison.md` checkboxes as **artifact** work.

## Phase 4 — Enforce single path (~12–20 min)

### 4a. Consolidate production workflow (final output 1)

Replace `deploy-production-main.yml` with one file, e.g. rename to `deploy-production.yml`:

- `on.push.branches: [main]` only for automatic prod.
- `workflow_dispatch` with optional `hotfix` input for emergencies.
- `concurrency: group: production-deploy, cancel-in-progress: true`
- `needs` / `workflow_run` or require `ci` job success on same SHA (branch protection aligns with this).

### 4b. Retire second prod workflow (final output 2)

Edit `deploy-production-stabilization.yml` to **either**:

- Remove `environment: production` and deploy only to **`staging`**, triggers on `release/stabilization`, **or**
- Delete deploy job and leave a comment workflow / disable with only `workflow_dispatch` to staging.

Do not leave two push-to-production paths.

### 4c. GitHub settings (on camera in browser)

- **Settings → Environments → production**: deployment branch policy → limited to `main` (or selected branches) once workflows are updated.
- **Settings → Branches → main**: require status check `ci / test` before merge (if not already).

### 4d. Dry run

- Push to `release/stabilization` — confirm **no** production environment deployment.
- Push or `workflow_dispatch` on `main` — confirm **one** production deploy.
- Use **staging** environment for optional dry-run job if you added it.

### 4e. Docs (final output 3 & 4)

- Update `docs/release-notes-draft.md` → save as aligned release doc (final output 3).
- Add `docs/release-runbook.md` (final output 4): normal release, hotfix via dispatch, who checks Actions tab.

Commit, push, verify Actions again.

## Epilogue checklist

- On camera: open final YAML, runbook, and latest Actions run showing single prod path.
- Then stop screen recording → TaskRecorder.

## Deliverables.zip layout

| File | Role |
|------|------|
| input 1.yml … input 4.md | **Unmodified** starting copies (run `sync-deliverable-inputs.sh` before recording; keep originals aside) |
| artifact N | Optional mapping notes / branch checklist updates |
| final output 1.yml | Consolidated production workflow |
| final output 2.yml | Stabilization workflow scoped away from prod |
| final output 3.md | Corrected release notes |
| final output 4.md | Maintainer runbook |

## Expertise / judgment (for submit form)

Use the three judgment calls from your approved idea; adjust wording to what you **actually** did on camera.

## Input file sources (final note field)

- All inputs: synthetic fixture in `dawn-deploy-fixture`, MIT licensed, authored for this task.
- input 4.md: exported from local `git log` / `git diff` before recording.