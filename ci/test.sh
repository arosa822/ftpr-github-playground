#!/bin/bash
set -e

# Test Stage Script for FTPR Testing
# Simulates unit and integration tests with controllable failure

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

# Simulate testing tasks
echo "Running unit tests..."
sleep 2
echo "  [PASS] test_calculator_add"
echo "  [PASS] test_calculator_subtract"
echo "  [PASS] test_calculator_multiply"
echo "  [PASS] test_calculator_divide"
echo "  12 tests passed in 1.23s"

echo "Running integration tests..."
sleep 2
echo "  [PASS] test_api_endpoint_health"
echo "  [PASS] test_api_endpoint_users"
echo "  [PASS] test_database_connection"
echo "  8 tests passed in 1.45s"

echo "Generating coverage report..."
sleep 1
echo "  Coverage: 87%"
echo "  TOTAL: 87%"

# Generate mock JUnit report
cat > test-report.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<testsuites>
  <testsuite name="unit_tests" tests="12" failures="0" errors="0" time="1.23">
    <testcase name="test_calculator_add" classname="test_calculator" time="0.1"/>
    <testcase name="test_calculator_subtract" classname="test_calculator" time="0.1"/>
    <testcase name="test_calculator_multiply" classname="test_calculator" time="0.1"/>
    <testcase name="test_calculator_divide" classname="test_calculator" time="0.1"/>
  </testsuite>
  <testsuite name="integration_tests" tests="8" failures="0" errors="0" time="1.45">
    <testcase name="test_api_endpoint_health" classname="test_api" time="0.3"/>
    <testcase name="test_api_endpoint_users" classname="test_api" time="0.4"/>
    <testcase name="test_database_connection" classname="test_db" time="0.5"/>
  </testsuite>
</testsuites>
EOF

# Generate mock coverage report
cat > coverage.xml << 'EOF'
<?xml version="1.0" ?>
<coverage version="6.5.0" timestamp="1675622400000" lines-valid="150" lines-covered="130" line-rate="0.87" branches-covered="0" branches-valid="0" branch-rate="0" complexity="0">
  <packages>
    <package name="src" line-rate="0.87" branch-rate="0" complexity="0">
      <classes>
        <class name="main.py" filename="src/main.py" line-rate="0.87" branch-rate="0" complexity="0">
          <methods/>
          <lines>
            <line number="1" hits="1"/>
          </lines>
        </class>
      </classes>
    </package>
  </packages>
</coverage>
EOF

echo ""
echo "========================================="

# Check if this stage should fail
if [ "$FORCE_FAILURE" = "true" ] && [ "$FAILURE_STAGE" = "test" ]; then
    echo "TEST STAGE FAILED (Controlled Failure for FTPR Testing)"
    echo "========================================="
    exit 1
fi

echo "TEST STAGE PASSED"
echo "========================================="
exit 0
