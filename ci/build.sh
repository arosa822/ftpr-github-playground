#!/bin/bash
set -e

# Build Stage Script for FTPR Testing
# Simulates application build and packaging with controllable failure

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

# Simulate build tasks
echo "Preparing build environment..."
sleep 1
echo "  [PASS] Build environment ready"

echo "Installing dependencies..."
sleep 1
echo "  [PASS] Installed 42 packages"

echo "Compiling application..."
sleep 2
echo "  [PASS] Compilation successful"

echo "Creating distribution packages..."
sleep 1
mkdir -p dist
echo "Mock Application v1.0.0" > dist/app.tar.gz
echo "  [PASS] Created dist/app.tar.gz"

echo "Verifying build artifacts..."
sleep 1
echo "  [PASS] Build artifacts verified"
echo "  [INFO] Package size: 1.2 MB"
echo "  [INFO] Checksum: a1b2c3d4e5f6"

echo ""
echo "========================================="

# Check if this stage should fail
if [ "$FORCE_FAILURE" = "true" ] && [ "$FAILURE_STAGE" = "build" ]; then
    echo "BUILD STAGE FAILED (Controlled Failure for FTPR Testing)"
    echo "========================================="
    exit 1
fi

echo "BUILD STAGE PASSED"
echo "========================================="
exit 0
