# Contributing to HyperSphere OpenSpec

Contributions to **HyperSphere OpenSpec** are welcome across formal verification (`WP1`), parsers and domain knowledge spheres (`WP2`), and open-source simulation & modeling suites (`WP3–WP4`). See [`ROADMAP.md`](ROADMAP.md) and [`docs/ROADMAP_FUTURE_RESEARCH.md`](docs/ROADMAP_FUTURE_RESEARCH.md) for open milestones.

---

## Core Engineering Principles

1. **Strict Core Determinism:** Reasoning pipelines inside the core must remain deterministic. Optional probabilistic LLM components belong strictly at the unverified natural-language input or verbalization boundary—never inside verified proof checking or hypergraph inference.
2. **Machine-Verified Formal Core (`--safe`):** Any change to [`appendices/appendix_b_fibration.agda`](appendices/appendix_b_fibration.agda) or extended Agda modules must compile cleanly in `Cubical Agda v2.8.0.2` (`cubical v0.9`) with `--cubical --safe --guardedness` and **zero postulates**.
3. **Zero-Allocation Hot Path:** Changes to the Julia runtime ([`appendices/appendix_c_yannakakis.jl`](appendices/appendix_c_yannakakis.jl)) must preserve **0 bytes** of dynamic heap allocations (`allocs == 0`, `memory == 0`) during the two-pass Yannakakis loop and maintain output parity with the reference baseline.
4. **Verification Tier Integrity:** Keep clear boundaries between **Tier 1** (machine-checked Agda proofs), **Tier 2** (executed Python/Julia/ASM benchmarks), and **Tier 3** (TRL 3 SKPU/D2NN analytical design targets and protocol extensions). Do not present simulation outputs or TRL 3 projections as fabricated silicon or optical measurements.
5. **License & IP Hygiene:**
   * All contributions to OpenSpec interfaces, software, formalizations, and open domain spheres are submitted under the **Apache License, Version 2.0** ([`LICENSE`](LICENSE)) accompanied by [`NOTICE`](NOTICE).
   * Do not submit proprietary third-party foundry PDKs, NDA-restricted materials, or unauthorized copyrighted datasets.
   * Respect the IP boundaries in [`NOTICE`](NOTICE): [`appendices/appendix_d_d2nn_asm.py`](appendices/appendix_d_d2nn_asm.py) and [`notebooks/04_Plot_D2NN_Intensity_Maps.ipynb`](notebooks/04_Plot_D2NN_Intensity_Maps.ipynb) are for non-commercial academic verification only, and physical **SKPU** and **D2NN** hardware embodiments are **Patents Pending**.

---

## Pull Request Checklist

Before opening a pull request, verify all affected harnesses locally (see [`docs/verify.md`](docs/verify.md) for full instructions) and ensure [`.github/workflows/ci.yml`](.github/workflows/ci.yml) passes:

1. **Role Uniqueness (`Appendix A`):**
   ```bash
   python3 appendices/appendix_a_karaka_csp.py
   ```
2. **Formal Kernel (`Appendix B`, `--safe`):**
   ```bash
   mkdir -p /tmp/hs_agda/HyperSphere/Core
   cp appendices/appendix_b_fibration.agda /tmp/hs_agda/HyperSphere/Core/FibrationNavyaNyaya.agda
   cd /tmp/hs_agda && agda --cubical --safe --guardedness HyperSphere/Core/FibrationNavyaNyaya.agda
   ```
3. **CPU Inference Engine (`Appendix C`):**
   ```bash
   julia appendices/appendix_c_yannakakis.jl
   ```
4. **Wave-Optical Simulator (`Appendix D`, if modified):**
   ```bash
   python3 appendices/appendix_d_d2nn_asm.py
   ```
5. Update corresponding documentation or Colab notebooks (`notebooks/00–04`) if interfaces, metrics, or schema definitions change.

---

## Community Standards

All contributors are expected to uphold scientific rigor and respectful collaboration as outlined in [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md). For vulnerability or formal soundness issues, see [`SECURITY.md`](SECURITY.md).