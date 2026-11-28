# Benchmark and visual notes

Experiments by **arafanh with ChatGPT**. Results are from a single RX 6600 / Ryzen 7 5700X / approximately 24 GB RAM system on Windows 10, using Series S 720p output and render scale 0.5. Results are exploratory, not a claim of full-game compatibility.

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
