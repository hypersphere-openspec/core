# Verification Hub & 1-Click Reproducibility

* [Project Portal](index.md) · [Main Overview](../README.md) · [Deep-Dive Explainer](explainer.md) · [Architecture Overview](ARCHITECTURE_OVERVIEW.md) · [Public Roadmap](../ROADMAP.md)

---

## Verification Tiers Policy

HyperSphere OpenSpec enforces a strict epistemic separation across three verification tiers so that formal proofs, executed benchmarks, and TRL 3 hardware feasibility studies are never conflated:

1. **Tier 1 · Machine-Verified Formal Kernel:** Checked by `Cubical Agda v2.8.0.2` (`cubical v0.9`) with `--cubical --safe --guardedness` and **zero postulates** ([`appendices/appendix_b_fibration.agda`](../appendices/appendix_b_fibration.agda)).
2. **Tier 2 · Executed Software & Wave-Optical Harnesses:** Independently runnable Python, Julia, and PyTorch scripts and notebooks verifying `Kāraka-CSP` role uniqueness (`Appendix A`), zero-allocation `hw = 1` Yannakakis inference (`Appendix C`), single-pass ASM D2NN wave optics (`Appendix D`), and field intensity maps (`Notebook 04`).
3. **Tier 3 · TRL 3 Hardware Design Studies & Protocol Extensions:** Analytical and physical design blueprints for the **SKPU** (`2T2R HfO_x` ReRAM) and **D2NN** (strained `AlN` Merging-BIC + `4f-VECSEL`), plus architectural protocol extensions ($\mathcal{F}$ sheaf federation and $\mathsf{hcomp}(\partial\mathbf{Box})$ cross-science synthesis).

---

## 1-Click Google Colab Launchpad

All five notebooks execute directly in a standard **Google Colab** browser session without local toolchain setup (Notebooks `00–03` use standard `Python 3 (CPU)` runtimes; Notebooks `02` and `04` also support optional `T4 GPU` acceleration):

| Notebook | Appendix / Artifact | Colab Runtime | Verified Benchmark Result | Launch |
| :--- | :--- | :--- | :--- | :--- |
| **[`00_Verify_Karaka_CSP.ipynb`](../notebooks/00_Verify_Karaka_CSP.ipynb)** | Appendix A (`Python / SciPy`) | `Python 3 (CPU)` | Collapses **`720`** worst-case syncretic ties to **`1` unique optimum** `(6, 5, 4, 3, 2, 1)` ($H = 0$), matching Hungarian LP (`exit 0`) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/00_Verify_Karaka_CSP.ipynb) |
| **[`01_Verify_Cubical_Agda.ipynb`](../notebooks/01_Verify_Cubical_Agda.ipynb)** | Appendix B (`Cubical Agda v2.8.0.2`) | `Python 3 (CPU)` | Installs `Agda v2.8.0.2` + `cubical v0.9`; checks `--cubical --safe --guardedness` with **0 postulates** (`~28.6 s` cold build, `exit 0`) | [![Open In Colab](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/01_Verify_Cubical_Agda.ipynb) |
| **[`02_Verify_D2NN_ASM.ipynb`](../notebooks/02_Verify_D2NN_ASM.ipynb)** | Appendix D (`PyTorch v2.14.1` ASM) | `Python 3 (CPU)` or `T4 GPU` | `2048×2048` grid: `I_cav(Hetu)=17.70 MW/cm²`, `I_cav(Abhāva)=1.038 GW/cm²`, `Q_eff=2490.7`, **`CR=22.61 dB`**, **`75.72 dB`** port isolation, **`ER=28.35 dB`**, **`77.23 dB`** ABM dump, **`Q_min=2422.5`** | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/02_Verify_D2NN_ASM.ipynb) |
| **[`03_Verify_Yannakakis_Julia.ipynb`](../notebooks/03_Verify_Yannakakis_Julia.ipynb)** | Appendix C (`Julia v1.12.6`) | `Python 3 (CPU)` | Installs `Julia` via `juliaup`; **`10.04 ms`**, **`0 B` heap allocs** over `1.3M` facts (`6.42%` selectivity, `13,666` witnesses); **`×5.51` speedup** vs. `55.38 ms / 20.04 MB` baseline | [![Open In Colab](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/03_Verify_Yannakakis_Julia.ipynb) |
| **[`04_Plot_D2NN_Intensity_Maps.ipynb`](../notebooks/04_Plot_D2NN_Intensity_Maps.ipynb)** | Visualization (`Appendix D` fields) | `Python 3 (CPU)` or `T4 GPU` | Exports `300 DPI PNG` and vector `PDF` intensity maps matching [`docs/figures/`](figures/) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/04_Plot_D2NN_Intensity_Maps.ipynb) |

> [!NOTE]
> **Academic Verification Notice for Appendix D & Notebook 04:** [`appendix_d_d2nn_asm.py`](../appendices/appendix_d_d2nn_asm.py) and [`04_Plot_D2NN_Intensity_Maps.ipynb`](../notebooks/04_Plot_D2NN_Intensity_Maps.ipynb) are provided solely for non-commercial scientific verification and reproducibility; see [`NOTICE`](../NOTICE) for hardware patent boundaries.

---

## Automated Continuous Integration (GitHub Actions)

Every push and pull request is verified automatically by [`.github/workflows/ci.yml`](../.github/workflows/ci.yml), running four independent jobs on `ubuntu-latest`:
1. **`verify-appendix-a`:** Executes `python3 appendices/appendix_a_karaka_csp.py` with `numpy` and `scipy`.
2. **`verify-appendix-b`:** Sets up `Agda v2.8.0.2` + `agda/cubical v0.9`, mounts `appendices/appendix_b_fibration.agda` at `HyperSphere/Core/FibrationNavyaNyaya.agda`, and checks `--cubical --safe --guardedness`.
3. **`verify-appendix-c`:** Installs Julia + `BenchmarkTools` and runs `julia appendices/appendix_c_yannakakis.jl`, asserting `0` heap allocations and exact witness count parity against the Set-Join baseline.
4. **`verify-appendix-d`:** Installs `torch` + `numpy` and executes `python3 appendices/appendix_d_d2nn_asm.py` on CPU.

---

## Local CLI Verification

### Appendix A · Kāraka-CSP (`Python 3`)
```bash
pip install numpy scipy
python3 appendices/appendix_a_karaka_csp.py
```

### Appendix B · Formal Kernel (`Cubical Agda v2.8.0.2` + `cubical v0.9`)
Because Agda requires the file path to match the declared module name `HyperSphere.Core.FibrationNavyaNyaya`, copy or symlink `appendices/appendix_b_fibration.agda` into a temporary module tree with `agda/cubical v0.9` registered:
```bash
mkdir -p /tmp/hs_agda/HyperSphere/Core
cp appendices/appendix_b_fibration.agda /tmp/hs_agda/HyperSphere/Core/FibrationNavyaNyaya.agda
cd /tmp/hs_agda
agda --cubical --safe --guardedness HyperSphere/Core/FibrationNavyaNyaya.agda
```

### Appendix C · Zero-Allocation Yannakakis (`Julia >= 1.12`)
```bash
julia -e 'using Pkg; Pkg.add("BenchmarkTools")'
julia appendices/appendix_c_yannakakis.jl
```

### Appendix D · Single-Pass D2NN ASM (`PyTorch`)
```bash
pip install torch numpy
python3 appendices/appendix_d_d2nn_asm.py
```

---

## Archived Output Visualization

![D2NN Wavefront Intensity Maps](figures/d2nn_intensity_maps_300dpi.png)

*Generated by [`04_Plot_D2NN_Intensity_Maps.ipynb`](../notebooks/04_Plot_D2NN_Intensity_Maps.ipynb): [`d2nn_intensity_maps_300dpi.png`](figures/d2nn_intensity_maps_300dpi.png) and [`d2nn_intensity_maps.pdf`](figures/d2nn_intensity_maps.pdf).*