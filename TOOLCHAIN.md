# How to Use This Project, Repo & Toolchain (Singularity Drift)

This guide explains how to open, playtest, modify, validate, build, and release **Singularity Drift** (`SimiaCryptus/singularity-drift`) using the standard SimiaCryptus Roblox Luau toolchain.

---

## 1. Quick Play (No CLI Setup Required)

Every tagged release publishes a pre-built `.rbxl` place file on GitHub:

1. Open [GitHub Releases](https://github.com/SimiaCryptus/singularity-drift/releases) and download `singularity-drift.rbxl` (plus optional `singularity-drift.rbxl.sha256` checksum).
2. Double-click `singularity-drift.rbxl` to open it directly in **Roblox Studio**.
3. Press **F5** (Play) to playtest immediately.

---

## 2. Local Development Setup

### Prerequisites

- **[Roblox Studio](https://create.roblox.com/)** — Visual debugging, 3D inspection, and playtesting.
- **[Git](https://git-scm.com/)** — Version control.
- **[Rokit](https://github.com/rojo-rbx/rokit)** — Toolchain manager that installs exact pinned versions from [`rokit.toml`](./rokit.toml).

### Install Pinned CLI Tools

Clone the repository and let Rokit install the pinned toolchain (`rojo`, `luau-lsp`, `selene`, `stylua`, `lune`, `wally`):

```bash
git clone https://github.com/SimiaCryptus/singularity-drift.git
cd singularity-drift
rokit install
```

> **Note:** Make sure `~/.rokit/bin` (Linux/macOS) or `%USERPROFILE%\.rokit\bin` (Windows) is on your `PATH`.

---

## 3. Live-Syncing with Roblox Studio (`rojo serve`)

Rojo syncs your local `src/` files directly into a live Roblox Studio session so you can edit code in your IDE and playtest immediately:

1. Start the Rojo server from the repository root:
   ```bash
   rojo serve
   ```
2. Open **Roblox Studio** (blank Baseplate or an existing place).
3. Install the **Rojo** plugin (once, via `rojo plugin install` or the Roblox Creator Store).
4. Click **Rojo → Connect** in Studio (defaults to `localhost:34872`).
5. Press **F5** to playtest. Edits to `src/` sync automatically.

---

## 4. Standard Commands

### Cross-Platform Shell Wrappers (Linux / macOS / Git Bash / WSL)

| Command | What it does |
| :--- | :--- |
| `./fixup.sh` | Auto-formats Luau code in `src/` and `tests/` with StyLua |
| `./validate.sh` | Validates `entry.json` / `default.project.json`, checks StyLua & Selene, runs Lune tests, and builds `build/game.rbxl` (non-mutating) |
| `./deploy.sh` | Safe no-op reminder — Roblox Open Cloud publishing always requires explicit approval |

### Windows PowerShell Scripts (`scripts/`)

| Command | What it does |
| :--- | :--- |
| `.\scripts\check.ps1` | StyLua check, Selene lint, Rojo sourcemap, and Luau LSP typecheck (pass `-Fix` to auto-format, `-DownloadTypes` once to fetch Roblox `globalTypes.d.luau`) |
| `.\scripts\test.ps1` | Runs headless Luau unit tests via `lune run tests/run.luau` |
| `.\scripts\build.ps1` | Generates `sourcemap.json` and builds `build/game.rbxl` |
| `.\scripts\publish.ps1 -ConfirmPublish` | Builds and uploads to Roblox Open Cloud (requires explicit confirmation and env vars) |

### Direct CLI Equivalents

```bash
stylua --check src tests
selene src
rojo sourcemap default.project.json --output sourcemap.json
luau-lsp analyze --platform=roblox --sourcemap=sourcemap.json --definitions=.luau-types/globalTypes.d.luau src
lune run tests/run.luau
rojo build default.project.json --output build/singularity-drift.rbxl
```

---

## 5. Repository Layout

```text
singularity-drift/
├── README.md                 # Developer overview & feature highlights
├── COGNOTIK.md               # Player-facing catalog guide (jargon-free)
├── TOOLCHAIN.md              # This guide (setup, workflow, CI, releasing)
├── entry.json                # Catalog sidecar compiled by SimiaCryptus/Roblox
├── AGENTS.md                 # Project-level rules for AI coding agents
├── rokit.toml                # Pinned CLI tool versions
├── default.project.json      # Rojo DataModel mapping
├── selene.toml               # Roblox static analysis config
├── stylua.toml               # Luau formatting config
├── .luaurc                   # Strict Luau LSP settings & Lune aliases
├── .github/workflows/ci.yml  # GitHub Actions CI + Release workflow
├── scripts/                  # PowerShell automation scripts
├── src/
│   ├── shared/               # Pure --!strict Luau modules (ReplicatedStorage.Shared)
│   ├── server/               # Authoritative server scripts (ServerScriptService.Server)
│   └── client/               # Client controllers & HUD (StarterPlayerScripts)
└── tests/
    └── run.luau              # Standalone Lune unit test suite
```

### Coding Invariants

- Every `.luau` file under `src/` and `tests/` begins with `--!strict`.
- Core rules, math, and state transitions live in pure `src/shared/` modules with zero Roblox service dependencies so Lune can test them headlessly in milliseconds.
- Gameplay state, economy, and persistence are server-authoritative (`src/server/`).

---

## 6. CI/CD & Cutting a Release

### Automated CI (Every Push & PR)

[`.github/workflows/ci.yml`](./.github/workflows/ci.yml) runs on `ubuntu-latest` with a cached Rokit toolchain:

1. Validates `entry.json` and `default.project.json`
2. Runs `stylua --check`, `selene src`, `rojo sourcemap`, and `luau-lsp analyze`
3. Runs `lune run tests/run.luau`
4. Builds `build/singularity-drift.rbxl` and uploads it as a workflow artifact

### Publishing a GitHub Release

Push a semantic version tag starting with `v` (or run the workflow manually via **Actions → CI → Run workflow** with a `release_tag`):

```bash
git tag -a v0.2.0 -m "v0.2.0 release"
git push origin v0.2.0
```

GitHub Actions automatically builds, tests, generates `singularity-drift.rbxl.sha256`, and publishes a GitHub Release with both files attached.

### Optional: Automated Roblox Open Cloud Publishing

To also upload the built `.rbxl` directly to Roblox during a tagged release, configure these three **Repository Secrets** under **Settings → Secrets and variables → Actions**:

- `ROBLOX_OPEN_CLOUD_API_KEY` — Open Cloud API key with `universe-places:write` permission
- `ROBLOX_UNIVERSE_ID` — Target Roblox Universe ID
- `ROBLOX_PLACE_ID` — Target Roblox Place ID

If those secrets are not set, the Open Cloud step skips cleanly without failing the GitHub Release.
