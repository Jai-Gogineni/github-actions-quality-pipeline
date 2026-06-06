#!/bin/bash
set -e

echo "=== Running Tests ==="

if [ -f "package.json" ]; then
    echo "Detected Node.js project"
    npx jest --coverage --passWithNoTests
elif [ -f "requirements.txt" ] || [ -f "setup.py" ]; then
    echo "Detected Python project"
    python -m pytest tests/ -v --tb=short
else
    echo "No recognized project type"
    exit 1
fi

echo "=== Tests Complete ==="
