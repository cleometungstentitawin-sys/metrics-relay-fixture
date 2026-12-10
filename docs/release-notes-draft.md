# Relase Notes - 1.4.2-hotfix.1

## Deployment

- Consolidated production deployment into one workflow through the main branch,
- added the production-deploy concurrency group to prevent overlapping production runs.
- added npm ci and npm test steps to the production deployment workflow to ensure that the build is valid before deploying.
- Removed the stabilization deployment workflow and replaced it with a staging deployment workflow that runs on the main branch. The staging deployment workflow is now used to test the production deployment workflow before deploying to production.
- Updated the staging deployment URL, target, publishing steps, and history log to reflect the new staging deployment workflow.

## Configuration

- Updated the packaage and application fallback version to 1.4.2-hotfix.1.
- Updated the upstread timeout to 8000ms from 5000ms.
- Preserved the App_Version and UpstreamTimeoutMs environment variables to allow for overriding the default values.

## Repository Protection

- Restricted the main branch to require status checks to pass before merging, including the production deployment workflow and the staging deployment workflow.
- Added the required ci test check for change targeting main.
