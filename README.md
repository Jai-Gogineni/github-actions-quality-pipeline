# GitHub Actions Quality Pipeline

[![CI](https://github.com/Jai-Gogineni/github-actions-quality-pipeline/actions/workflows/ci.yml/badge.svg)](https://github.com/Jai-Gogineni/github-actions-quality-pipeline/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-Reusable-2088FF.svg)](https://docs.github.com/en/actions)

Reusable GitHub Actions workflows for quality pipelines including linting, testing, security scanning, and deployment with quality gates.

## Architecture

```mermaid
graph TB
    subgraph Trigger
        PR[Pull Request] --> QP[Quality Pipeline]
        PUSH[Push to Main] --> QP
    end

    subgraph Quality Gates
        QP --> LINT[Lint Stage]
        LINT --> TEST[Test Stage]
        TEST --> SEC[Security Scan]
    end

    subgraph Security
        SEC --> TRIVY[Trivy Scanner]
        SEC --> SNYK[Snyk Audit]
        SEC --> SECRETS[Secret Detection]
    end

    subgraph Deploy
        SEC -->|Pass| PRE[Pre-Deploy Checks]
        PRE --> DEPLOY[Deploy]
        DEPLOY --> POST[Post-Deploy Validation]
        POST -->|Fail| ROLL[Auto Rollback]
    end
```

## Quick Start

```bash
git clone https://github.com/Jai-Gogineni/github-actions-quality-pipeline.git
cd github-actions-quality-pipeline
# Copy a template to your project
cp templates/node-pipeline.yml ../your-project/.github/workflows/
```

## Project Structure

```
├── .github/workflows/
│   ├── quality-pipeline.yml      # Reusable workflow
│   ├── security-scan.yml         # Trivy + Snyk
│   ├── deploy-with-gates.yml     # Deploy + approval gates
│   └── ci.yml                    # ShellCheck on scripts
├── scripts/
│   ├── lint.sh                   # Language-aware linting
│   ├── test.sh                   # Language-aware testing
│   └── security-scan.sh          # Secret & dependency scanning
├── templates/
│   ├── node-pipeline.yml         # Node.js template
│   └── python-pipeline.yml       # Python template
└── README.md
```

## Features

- **Reusable Workflows** — Call from any repo with `workflow_call`
- **Multi-Language** — Node.js and Python support built-in
- **Security Scanning** — Trivy, Snyk, and secret detection
- **Deploy Gates** — Pre/post deploy checks with auto-rollback
- **Templates** — Ready-to-use pipeline configs

## License

MIT
