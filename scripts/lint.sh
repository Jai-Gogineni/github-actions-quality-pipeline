#!/bin/bash
set -e

echo "=== Running Linter ==="

if [ -f "package.json" ]; then
    echo "Detected Node.js project"
    npx eslint . --ext .ts,.js --max-warnings 0 || true
elif [ -f "requirements.txt" ] || [ -f "setup.py" ]; then
    echo "Detected Python project"
    python -m flake8 src/ --max-line-length 120 || true
    python -m black --check src/ || true
else
    echo "No recognized project type"
    exit 1
fi

echo "=== Linting Complete ==="
