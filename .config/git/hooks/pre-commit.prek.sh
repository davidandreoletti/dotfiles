#!/usr/bin/env bash
set -e

# Run repository-local pre-commit if configured
if command -v prek >/dev/null 2>&1; then
    prek hook-impl --hook-type=pre-commit --skip-on-missing-config -- "$@"
fi
