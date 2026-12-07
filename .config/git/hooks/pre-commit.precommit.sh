#!/usr/bin/env bash
set -e

# Run repository-local pre-commit if configured
if [ -f ".pre-commit-config.yaml" ] && command -v pre-commit >/dev/null 2>&1; then
    pre-commit run --hook-stage pre-commit
fi
