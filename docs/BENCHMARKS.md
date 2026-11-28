# Benchmark and visual notes

Experiments by **arafanh**. Results are from a single RX 6600 / Ryzen 7 5700X / approximately 24 GB RAM system on Windows 10, using Series S 720p output and render scale 0.5. Results are exploratory, not a claim of full-game compatibility.

## Method

The compared runs used the same renderer build, separate copies of the same six save files verified by SHA-256 before the tests, and one shared isolated shader cache. The frame-rate log was sampled over the first 180 seconds and filtered to 2,500–4,800 draws per frame. The default run, 8-worker run and hash-pass run produced 11, 13 and 10 samples respectively. They may still differ in camera, scene timing, streaming and cache warmth; this is not a controlled scientific benchmark.

The median FPS values were 3.8, 4.0 and 4.35 respectively. Median frame times were 264.6 ms, 248.3 ms and 231.5 ms. A separate hash-pass experiment ran for roughly two hours with no logged GPU device removal before being stopped. Heavy-frame intervals after the first 10 minutes had median frame rates around 5.4–5.5 FPS. Actual gameplay progress, continuity, visual correctness and full-game stability were not established.

## Rendering

A short run with on-demand texture residency showed a visibly mottled white face while a similar control shot showed a face without that artifact. Shots were not exactly synchronized, so this is a correlation and an investigation target, not proof of cause. Other captures contained black frames near scene transitions. Continuous flicker and the reason for the black frames are still unverified.

## Next tests

- Compare the same saved state, camera and scene over multiple runs.
- Measure warm and cold loading separately and retain frame-time distributions.
- Investigate CPU snapshots, GPU-to-CPU copy-back and available system memory.
- Trace texture ownership, mip residency and publication order before changing scene visibility.
- Verify actual game progress, stability and visual quality before advertising performance.

## GPU buffer capacity exploratory comparison

Two short runs used byte-identical copied saves, on-demand texture levels disabled, and the same isolated build; the card-buffer cap changed from 256 to 512 MiB. In the first 180 seconds at 2,500–4,800 draws per frame, the 256 MiB run had 12 samples with medians of 3.0 FPS, 329.9 ms per frame and 88.8 ms copy-back. The 512 MiB run had 13 samples with medians of 6.4 FPS, 157.0 ms per frame and 44.6 ms copy-back. A repeat 512 MiB run from another identical save copy produced 11 samples with medians of 5.9 FPS, 168.1 ms per frame and 41.2 ms copy-back. A reverse-order 256 MiB repeat produced 13 samples with medians of 3.5 FPS, 284.4 ms per frame and 99.1 ms copy-back. The small samples were not camera-matched, runs took place on different days and caches and system load may have differed, so this is a lead to repeat, not a proven performance gain or a stable preset. System memory fell below 1 GiB free in a 512 MiB run.

The DexNom-derived remap-queue overflow safeguard passed a focused unit test, including an all-slots rescan check. The patched build reached the opening scene in a short capture-enabled smoke test; zero queue overflow rescans were reported before the run was stopped when free system memory fell below 0.5 GiB. Its effect on flicker, performance and long-term stability is not yet verified.

## Texture retry and alignment experiments

The texture queue preserves a newer retry deadline when a texture was previously held for lack of GPU memory. This is adapted from Dathinel/victory-4gb commit `2fed54b`, which credits the fxceless, TaynanGT, and DoubleGhosty lineage. Two focused tests pass. A short Radeon startup run ended at the system-memory cutoff before the heavy scene; the effect on real missing textures and FPS remains unverified.

`VICTORY_POOL_SMALL=0` opts into 64 KiB texture placement, following the switch in PSNBenchmark/VIctory-RTX3050. The default remains the existing 4 KiB placement where supported. The linked project reports possible AMD faults associated with 4 KiB placement but does not establish a cause; 64 KiB can use more VRAM. A short activation test did not reach the heavy scene, so neither visual correctness nor stability has been verified.

## Pipeline warmup and visibility trace

Using the same RX 6600 profile, an isolated copy of the cache and the branded executable, a prewarm of 2,826 pipelines previously drawn completed with no reported worker failures. The branded startup test read 1,864 shader translations from cache with no misses, but a pre-warmup run also had zero misses; no gameplay speedup has been established. Both scene tests ended at the available-RAM safety threshold, before representative sustained gameplay measurements.

One opening world frame submitted tree, grass, prop, meshlet and depth-pyramid occlusion passes, alongside 3,460 main-pass draws. This establishes that culling-related work was submitted, not whether its outputs or visibility distances are correct. The traced run has extra diagnostic overhead and is not an FPS benchmark.
