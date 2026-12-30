#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if command -v node >/dev/null 2>&1; then
  node -e '
    const fs = require("node:fs");
    for (const f of ["entry.json", "default.project.json"]) {
      JSON.parse(fs.readFileSync(f, "utf8"));
    }
  '
fi

MISSING=0
if command -v stylua >/dev/null 2>&1; then
  stylua --check src tests
else
  MISSING=1
fi

if command -v selene >/dev/null 2>&1; then
  selene src tests
else
  MISSING=1
fi

if command -v lune >/dev/null 2>&1 && [[ -f tests/run.luau ]]; then
  lune run tests/run.luau
else
  MISSING=1
fi

if command -v rojo >/dev/null 2>&1; then
  mkdir -p build
  rojo build default.project.json -o build/game.rbxl
else
  MISSING=1
fi

if [[ "$MISSING" -eq 1 ]]; then
  echo "Note: One or more Rokit tools (stylua, selene, lune, rojo) are not installed on PATH; ran JSON/structural validation only."
fi
