# VIctory Radeon Lab

> **Development has stopped due to personal reasons.** This repository remains available as a record of the project.

**An experimental Xbox Series compatibility-layer fork, developed by [arafanh](https://github.com/arafanh1).**

This was an experimental project focused on improving cutscene rendering, texture stability and performance on Radeon hardware. It is based on community VIctory work; it is not an official PC port. There are no game files, game-derived shader binaries, screenshots, saves, caches, proprietary runtime DLLs, or prebuilt executables in this repository.

> **Current status:** the 60 FPS goal has not been reached. Visual corruption and severe stutter remain. This repository is for experiments and reproducible measurements, not a claim that the complete game is playable or stable.

## Test PC

| Component | Configuration |
| --- | --- |
| GPU | AMD Radeon RX 6600, 8 GB dedicated VRAM |
| CPU | AMD Ryzen 7 5700X |
| System memory | Approximately 24 GB |
| Operating system | Windows 10 Pro 22H2 |
| Test output | 1280 x 720, Series S profile, title render scale 0.5 |

Reported GPU memory budget is managed by Windows and varies with system load; it is not the same as the card's physical capacity.

## What is here

- A separate community renderer baseline and a Windows 10 Direct3D Agility initialization change, tested to get past root-signature rejection on the test PC.
- A compact colored F3 performance panel showing measured frame time, FPS, VRAM budget and usage, process memory and submission/copy timings. GPU time is an estimate from the layer, not a hardware utilization reading.
- Source-level switches for experimenting with texture residency, mip levels, synchronization and CPU/GPU work. Settings are experimental; compare matching scenes and do not assume an FPS improvement.
- A texture-update queue safeguard adapted from DexNom/VIctory: on overflow it requests a full tracked-texture rescan instead of dropping older updates. Its focused unit test passes; it has not been shown to fix the observed flicker in-game.

### Known problems

- Cutscene frame rates are low, with long frame-time spikes and heavy system-memory pressure.
- Some texture-residency runs showed a mottled white face. The experiments have not established the cause.
- A long experimental run stayed alive for more than two hours without a logged device-removal error. It did **not** prove full-game progress, correct visuals or crash-free gameplay.
- No safe, verified world draw-distance control or hair-physics toggle is included.

## Measurements

The table summarizes a short diagnostic comparison on the test PC. Runs used copies of the same save and the same source build; matching draw counts do not guarantee identical scene content. Cache warmth, loading and background work can affect results. These are rendered-frame samples, not generated frames.

| Variant | Samples at 2,500–4,800 draws/frame, first 180 seconds | Median FPS | Median frame time |
| --- | ---: | ---: | ---: |
| Default four copy-back workers | 11 | 3.8 | 264.6 ms |
| Eight copy-back workers | 13 | 4.0 | 248.3 ms |
| Combined card hash passes | 10 | 4.35 | 231.5 ms |

These small differences need repeated, scene-matched tests before any option can be recommended. See [benchmark notes](docs/BENCHMARKS.md).

## Build from source

1. Install Rust 1.98.1, the Windows MSVC build tools and a Windows SDK.
2. Supply the BCPack constant tables separately as `crates/victory-formats/src/bcpack-tables.bin`. They are not covered by this repository's GPL license and are deliberately excluded from the repository. Obtain the exact file only from a source you are permitted to use. Its SHA-256 for the tested build is `1f1d4760419202bb5672f0c428ce51e456b5d08fbaec8f371d043fd94e01c36b`.
3. Copy `victory.example.toml` to `victory.toml` and configure your own legally obtained game directory and separate cache/data directories **outside the repository**. Never commit that local file.
4. Run `powershell -ExecutionPolicy Bypass -File scripts/build-branded.ps1`. This builds the diagnostic runtime and creates `target/diag/GTA 6 Port by Arafanh.exe` alongside `victory.exe`.
5. Supply a compatible Direct3D 12 Agility runtime and shader compiler libraries from a source you are permitted to use. The Windows 10 initialization looks for `D3D12/D3D12Core.dll` next to the executable or the directory named by `VICTORY_D3D12_DIR`.
6. Review the upstream launch scripts and configure your own paths before running. Set `VICTORY_PANEL=1` to show the panel; F3 toggles it when the game window is focused.

GitHub Actions checks the source asset policy only; it does not run a full runtime build because the external format tables are not distributed.

Build instructions describe the current experimental tree; they are not a guarantee that another PC or driver will work. Never upload your game, game-derived assets, saves, logs containing private paths, API keys, or personal credentials.

## GitHub updates

Run `powershell -ExecutionPolicy Bypass -File scripts/enable-auto-push.ps1` after cloning to enable this repository's Git hooks. The pre-commit hook checks the staged files against the asset policy. After a successful commit, the post-commit hook attempts to push the current branch to its configured upstream. It does **not** automatically stage or commit edits. If authentication or the push fails, the commit remains local; check the command output and retry with `git push`.

## Credits and license

Project experiments and presentation: **[arafanh](https://github.com/arafanh1)**.

This snapshot is based on [Dathinel/victory-4gb](https://github.com/Dathinel/victory-4gb) commit `b72f3bd9476f745587a674ba5729516137eb1e89`, a community continuation of VIctory. It incorporates an Agility initialization approach from [Belobug/VIctory-Belobug-AMD](https://github.com/Belobug/VIctory-Belobug-AMD). We also study [DexNom/VIctory](https://github.com/DexNom/VIctory) and [VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA); their results and code are their authors' work. See [the upstream README](README.upstream.md) for its original credits.

Source code is available under [GPL-3.0-or-later](LICENSE). External BCPack tables and third-party runtime components are not included and have separate terms.
