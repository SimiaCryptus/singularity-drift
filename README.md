# Singularity Drift — Supernonlinear Gravity Obby

An 8-stage cosmic Roblox obstacle course built with strict vanilla Luau, where **gravity is a live 3D nonlinear vector field** $\vec{g}(\vec{x}, \vec{v}, t)$, paired with **analytical moving platforms** and **nonlinear trampolines**.

## Gameplay Highlights

- **8 Distinct Supernonlinear Gravity Stages:**
  1. **The Breathing Well (`tidal_pulse`)** — Temporal-spatial $\sin^4(\omega t + k y)$ magnitude breathing (`0.24G` feather-float troughs to `1.9G` crushes) with swaying field tilt.
  2. **Orbital Planetoids (`radial_core`)** — Inverse-power $r^{-p}$ spherical attraction enabling full 360° walking around floating worlds and orbiting moon platforms.
  3. **Helical Corkscrew (`helical_corkscrew`)** — Continuous 450° helical gravity twist turning walls and ceilings into walkable floors down a neon tunnel.
  4. **Phase-Flip Mirror Hall (`phase_flip` trampolines)** — Magenta trampolines invert personal gravity polarity (`+G` $\leftrightarrow$ `-G`) to bounce between floor and ceiling islands.
  5. **Magnetic Dipole Arch (`magnetic_dipole`)** — True 3D two-pole magnetic vector lines curving mid-air trajectories across Lissajous and pendulum platforms.
  6. **Lorentz Velocity Warp (`lorentz_velocity`)** — Velocity-coupled gravity ($\vec{v} \times \vec{B}$ lateral deflection + quadratic speed-lift) banking high-speed launches onto tilted wall-glide ribbons.
  7. **Wave Interference & Resonance (`standing_wave` + `resonance_chain` trampolines)** — Traveling signed-quadratic waves ($\cos\phi|\cos\phi|$) that crest into upward anti-gravity swells while chaining Emerald trampolines up to `1.90x` boost.
  8. **Binary Singularity Gauntlet (`binary_singularity`)** — Time-orbiting twin singularity cores + Lorentz swirl + tidal pulse leading to **The Singularity Crown**.
- **4 Nonlinear Trampoline Types:** Hyper Bounce (`elastic_boost` with superlinear impact amplification), Vector Cannon (`vector_cannon`), Phase Flip (`phase_flip`), and Resonance Combo (`resonance_chain`).
- **4 Analytical Moving Platform Types:** Linear Oscillator, 3D Orbital Ring (including radial planetoid orientation), 3D Lissajous Figure-8, and 3D Pendulum Arc.
- **Full 3D Character & Camera Orientation:** Built on Roblox's `ControllerManager` (`UpDirection`), manual `ControllerPartSensor` spherecasting, `VectorForce` field cancellation, Input Action System (`InputContext`/`InputAction`/`InputBinding`), modular Audio API (`AudioPlayer` $\to$ `Wire` $\to$ `AudioDeviceOutput`), live 3D streamline motes, and a `Gravity-Aligned` / `World-Horizon` toggleable orbit camera.

## Controls

| Action | Keyboard & Mouse | Gamepad | Touch |
| ------ | ---------------- | ------- | ----- |
| Move | `WASD` / Arrow Keys | Left Stick | Virtual Thumbstick |
| Look / Zoom | Right-Click Drag / Scroll | Right Stick | Drag / Pinch |
| Gravity Jump | `Space` | `ButtonA` | `JUMP` Button |
| Checkpoint Reset | `R` | `ButtonY` | `RESET` Button |
| Toggle Camera Horizon | `C` | `ButtonX` | `GRAV CAM` Button |
| Practice Stage Skip | `[` / `]` | `DPadLeft` / `DPadRight` | `PREV` / `NEXT` Buttons |

*(Warping back to Stage 1 starts a fresh unassisted speedrun timer.)*

## Standard Commands

All CLI tools (`rojo`, `luau-lsp`, `selene`, `stylua`, `lune`) are pinned in [`rokit.toml`](./rokit.toml).

| Script | Purpose |
| ------ | ------- |
| `.\scripts\check.ps1` | Run StyLua format check, Selene lint, Rojo sourcemap, and `luau-lsp analyze` (pass `-Fix` to auto-format) |
| `.\scripts\test.ps1` | Run standalone headless Lune unit tests (`tests/run.luau`) |
| `.\scripts\build.ps1` | Generate `sourcemap.json` and build `build/game.rbxl` |
| `rojo serve` | Live-sync `src/` into Roblox Studio for visual playtesting |
| `.\scripts\publish.ps1 -ConfirmPublish` | Build and upload via Roblox Open Cloud (explicit approval required) |

## Documentation & Releases

- **Player Guide:** [`COGNOTIK.md`](./COGNOTIK.md)
- **Repo & Toolchain Guide:** [`TOOLCHAIN.md`](./TOOLCHAIN.md) *(setup, `rojo serve`, Lune tests, `.rbxl` builds, and releasing)*
- **Latest `.rbxl` Release:** [GitHub Releases](https://github.com/SimiaCryptus/singularity-drift/releases)
