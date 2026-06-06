#!/bin/bash
set -e

echo "=== Running Security Scan ==="

# Check for secrets in codebase
echo "Checking for hardcoded secrets..."
if grep -rn "AKIA[0-9A-Z]\{16\}" . --include="*.py" --include="*.ts" --include="*.js" 2>/dev/null; then
    echo "ERROR: Potential AWS access key found"
    exit 1
fi

# Check dependencies for vulnerabilities
if [ -f "package.json" ]; then
    echo "Auditing npm dependencies..."
    npm audit --audit-level=high || true
elif [ -f "requirements.txt" ]; then
    echo "Checking Python dependencies..."
    pip-audit -r requirements.txt || true
fi

echo "=== Security Scan Complete ==="
