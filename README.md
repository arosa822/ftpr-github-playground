# FTPR GitHub Testing Playground

A controlled testing environment for the First-Time Pass Rate (FTPR) metric scraping initiative using GitHub Actions.

## Project Structure

```
/
├── .github/
│   └── workflows/
│       └── ci.yml              # GitHub Actions workflow configuration
├── mock_config.json            # Configuration to control pipeline behavior
├── ci/
│   ├── lint.sh                # Lint stage script
│   ├── test.sh                # Test stage script
│   └── build.sh               # Build stage script
└── src/
    └── main.py                # Minimal mock Python application
```

## Pipeline Jobs

The CI pipeline consists of three mocked jobs:

1. **Lint** - Code quality and security checks

2. **Test** - Unit and integration tests (runs after Lint)

3. **Build** - Application build and packaging (runs after Test)

## Controlling Pipeline Behavior

Edit `mock_config.json` to control which stage fails:

### All Stages Pass
```json
{
  "force_failure": false,
  "failure_stage": null
}
```

### Fail at Lint Stage
```json
{
  "force_failure": true,
  "failure_stage": "lint"
}
```

### Fail at Test Stage
```json
{
  "force_failure": true,
  "failure_stage": "test"
}
```

### Fail at Build Stage
```json
{
  "force_failure": true,
  "failure_stage": "build"
}
```

## Testing Scenarios

### Scenario 1: First-Time Pass
1. Set `force_failure: false` in `mock_config.json`
2. Commit changes to a new branch
3. Create a Pull Request
4. All three jobs should pass on first commit

### Scenario 2: Lint Failure
1. Set `force_failure: true` and `failure_stage: "lint"`
2. Commit and create PR
3. Lint job fails, test and build jobs do not run

### Scenario 3: Test Failure (FTPR Failure)
1. Set `force_failure: true` and `failure_stage: "test"`
2. Commit and create PR
3. Lint passes, test fails, build does not run

### Scenario 4: Build Failure (FTPR Failure)
1. Set `force_failure: true` and `failure_stage: "build"`
2. Commit and create PR
3. Lint and test pass, build fails

## Local Testing

Test the scripts locally before pushing:

```bash
# Test all stages passing
bash ci/lint.sh
bash ci/test.sh
bash ci/build.sh

# Test lint failure
# Edit mock_config.json first
bash ci/lint.sh  # Should exit with code 1
```

## GitHub API Testing

Use this project to test your scraping layer's ability to:

1. Query GitHub API for workflow run status
2. Identify first commit in a Pull Request
3. Determine job statuses (passed/failed)
4. Calculate FTPR based on first commit results
5. Handle different failure scenarios

## GitHub Actions Features

This workflow demonstrates:

- **Job Dependencies**: Test depends on Lint, Build depends on Test
- **Artifacts**: JUnit reports, coverage reports, and build artifacts
- **Test Reporting**: Uses `dorny/test-reporter` for test visualization
- **Coverage Reporting**: Uses `irongut/CodeCoverageSummary` for coverage badges
- **Always Run**: Artifact uploads run even on failure (`if: always()`)

## Integration Points

This mock environment supports testing integration with:

- **GitHub Actions API** - Workflow and job status queries
- **Apache DevLake** - Metric data ingestion
- **n8n** - Workflow automation and data processing

## FTPR Definition

**First-Time Pass Rate (FTPR)** = Success when all three mandatory jobs (lint, test, build) pass on the first commit of a Pull Request.

- FTPR = 100% when all jobs pass on first commit
- FTPR = 0% when any job fails on first commit

## GitHub API Endpoints

Useful API endpoints for metric scraping:

```bash
# List workflow runs for a repository
GET /repos/{owner}/{repo}/actions/runs

# Get a specific workflow run
GET /repos/{owner}/{repo}/actions/runs/{run_id}

# List jobs for a workflow run
GET /repos/{owner}/{repo}/actions/runs/{run_id}/jobs

# Get job details
GET /repos/{owner}/{repo}/actions/jobs/{job_id}

# List pull request commits
GET /repos/{owner}/{repo}/pulls/{pull_number}/commits
```

## Artifacts

The workflow generates and uploads:

1. **lint-report.xml** - JUnit format test results from lint checks
2. **test-report.xml** - JUnit format test results from unit/integration tests
3. **coverage.xml** - Cobertura format coverage report
4. **dist/** - Build artifacts (mock application package)

All artifacts are retained for 7 days.
