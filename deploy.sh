#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

echo "Roblox Open Cloud publishing requires explicit approval via './scripts/publish.ps1 -ConfirmPublish'; skipping automated deploy."
exit 0
