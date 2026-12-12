# Release Runbook

## Production
1. Create a PR to main.
2. Wait for the test check in the ci workflow.
3. Merge the PR.
4. Verify Actions → Deploy production (main).
5. Confirm the production publish target.

## Staging
1. Fetch the latest expert branches.
2. Synchronize release/stabilization with merged main using the approved procedure.
3. Push the stabilization branch.
4. Verify Actions → Deploy staging (stabilization).
5. Confirm DEPLOY_TARGET=staging.

## Troubleshooting
- Read failed job logs in GitHub Actions.
- Confirm the branch trigger.
- Confirm the actual GitHub Environment.
- Verify production and staging targets separately.
- Check the staging history file when investigating staging deployments.