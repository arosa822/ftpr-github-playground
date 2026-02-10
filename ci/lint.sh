#!/bin/bash
set -e

# Lint Stage Script for FTPR Testing
# Simulates linting and security scanning with controllable failure

CONFIG_FILE="mock_config.json"

echo "Reading configuration from $CONFIG_FILE"

# Check if config file exists
if [ ! -f "$CONFIG_FILE" ]; then
    echo "ERROR: Configuration file not found: $CONFIG_FILE"
    exit 1
fi

# Parse configuration without jq (for portability)
FORCE_FAILURE=$(grep -o '"force_failure"[[:space:]]*:[[:space:]]*[a-z]*' "$CONFIG_FILE" | grep -o '[a-z]*$')
FAILURE_STAGE=$(grep -o '"failure_stage"[[:space:]]*:[[:space:]]*"[^"]*"' "$CONFIG_FILE" | sed 's/.*"\([^"]*\)".*/\1/')
[ -z "$FAILURE_STAGE" ] && FAILURE_STAGE="null"

echo "Configuration:"
echo "  - Force Failure: $FORCE_FAILURE"
echo "  - Failure Stage: $FAILURE_STAGE"
echo ""

# Simulate linting tasks
echo "Running code style checks..."
sleep 1
echo "  [PASS] PEP8 compliance check passed"

echo "Running flake8..."
sleep 1
echo "  [PASS] No style violations found"

echo "Running security scan (bandit)..."
sleep 1
echo "  [PASS] No security issues detected"

echo "Running dependency vulnerability scan..."
sleep 1
echo "  [PASS] All dependencies are secure"

# Generate mock JUnit report
cat > lint-report.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<testsuites>
  <testsuite name="lint" tests="4" failures="0" errors="0" time="4.0">
    <testcase name="pep8_check" classname="lint" time="1.0"/>
    <testcase name="flake8_check" classname="lint" time="1.0"/>
    <testcase name="security_scan" classname="lint" time="1.0"/>
    <testcase name="dependency_scan" classname="lint" time="1.0"/>
  </testsuite>
</testsuites>
EOF

echo ""
echo "========================================="

# Check if this stage should fail
if [ "$FORCE_FAILURE" = "true" ] && [ "$FAILURE_STAGE" = "lint" ]; then
    echo "LINT STAGE FAILED (Controlled Failure for FTPR Testing)"
    echo "========================================="
    exit 1
fi

echo "LINT STAGE PASSED"
echo "========================================="
exit 0
