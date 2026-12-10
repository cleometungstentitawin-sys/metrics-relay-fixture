# Release Runbook

## This runbook describes the steps to release a new version of the `metrics-relay-fixture` application. It includes instructions for both production and staging (stabilization) deployments.

# Production release 
- The production release workflow is triggered by a push to the `main` branch. It includes the following steps:
  - Checkout the code
  - Set up Node.js environment
  - Install dependencies using `npm ci`
  - Run tests using `npm test`
  - Build the release artifact
  - Publish the artifact to production (synthetic)
  - Log the deployment details

# Staging (stabilization) release
- The staging release workflow is also triggered by a push to the `main` branch. It includes the following steps:
  - Checkout the code
  - Set up Node.js environment
  - Install dependencies using `npm ci`
  - Run tests using `npm test`
  - Build the release artifact
  - Publish the artifact to staging (synthetic)
  - Log the deployment details  

# Troubleshooting
- If the production deployment fails, check the logs for errors and ensure that all required status checks have passed before attempting to redeploy.
- If the staging deployment fails, check the logs for errors and ensure that the staging environment is correctly configured.  