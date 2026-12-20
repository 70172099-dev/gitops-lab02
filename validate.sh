#!/usr/bin/env bash
set -e

echo "Starting repository validation..."

test -f README.md || { echo "Missing README.md"; exit 1; }
test -d src || { echo "Missing src directory"; exit 1; }
test -d tests || { echo "Missing tests directory"; exit 1; }
test -f src/app.txt || { echo "Missing src/app.txt"; exit 1; }
test -f tests/test.txt || { echo "Missing tests/test.txt"; exit 1; }

echo "All required files and directories are present."
echo "Validation passed!"