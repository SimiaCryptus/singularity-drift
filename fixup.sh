#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if command -v stylua >/dev/null 2>&1; then
  stylua src tests
else
  echo "stylua not installed on PATH; skipping Luau formatting (install via 'rokit install')."
fi
