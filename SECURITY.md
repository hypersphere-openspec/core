# Security & Verification Policy

## Supported Artifacts

Security, soundness, and reproducibility reports apply to the active **`v1.0.0`** baseline of **HyperSphere OpenSpec**:

| Component | Path | Verification Tier |
| :--- | :--- | :--- |
| Formal Kernel (`Cubical Agda --safe`) | [`appendices/appendix_b_fibration.agda`](appendices/appendix_b_fibration.agda) | Tier 1 (`--cubical --safe --guardedness`, 0 postulates) |
| `Kāraka-CSP` Uniqueness Harness | [`appendices/appendix_a_karaka_csp.py`](appendices/appendix_a_karaka_csp.py) | Tier 2 (`Python / SciPy`) |
| Zero-Allocation Yannakakis Runtime | [`appendices/appendix_c_yannakakis.jl`](appendices/appendix_c_yannakakis.jl) | Tier 2 (`Julia >= 1.12`) |
| Single-Pass D2NN Wave Simulator | [`appendices/appendix_d_d2nn_asm.py`](appendices/appendix_d_d2nn_asm.py) | Tier 2 (`PyTorch`, academic verification only) |

---

## Reporting Vulnerabilities & Soundness Issues

* **Non-Sensitive Bugs & Documentation Issues:** Open a standard issue in the repository issue tracker.
* **Formal Soundness, Memory Safety, or Security Advisories:** Please report sensitive vulnerabilities privately via **GitHub Security Advisories** (`Security → Advisories → Report a vulnerability` on [`github.com/hypersphere-openspec/core`](https://github.com/hypersphere-openspec/core)) or directly to the maintainer contact at `alexanderalovygin@gmail.com`.

When reporting an issue, please include:
1. Affected file path, commit hash or release tag, and toolchain versions (`Agda`, `cubical`, `Python`, `Julia`, `PyTorch`).
2. Minimal reproducible input or test script demonstrating the failure or soundness discrepancy.
3. Observed vs. expected behavior under the OpenSpec specification.

---

## Release Integrity

Official releases are published exclusively from [`github.com/hypersphere-openspec/core`](https://github.com/hypersphere-openspec/core) and archived on **Zenodo** with automated Continuous Integration checks documented in [`.github/workflows/ci.yml`](.github/workflows/ci.yml) and [`docs/verify.md`](docs/verify.md). Always confirm that the formal kernel passes `--cubical --safe --guardedness` with zero postulates before trusting derived rule sets.