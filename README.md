<div align="center" markdown="1">

[![Preprint DOI](https://img.shields.io/badge/Preprint_DOI-10.5281%2Fzenodo.24805150-blue.svg?logo=zenodo)](https://doi.org/10.5281/zenodo.24805150)
[![Code DOI](https://img.shields.io/badge/Code_DOI-10.5281%2Fzenodo.24804998-blue.svg?logo=zenodo)](https://doi.org/10.5281/zenodo.24804998)
[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![CI](https://github.com/hypersphere-openspec/core/actions/workflows/ci.yml/badge.svg)](https://github.com/hypersphere-openspec/core/actions/workflows/ci.yml)


# HyperSphere OpenSpec

**Deterministic Neurosymbolic Intelligence, Cross-Science Synthesis, and Light-Speed Physical Computing**

[![CI Verification](https://img.shields.io/badge/CI-Automated_Harness-2ea44f?logo=githubactions&logoColor=white)](.github/workflows/ci.yml)
[![Formal Core](https://img.shields.io/badge/Cubical_Agda_2.8.0.2---safe_0_postulates-blue)](appendices/appendix_b_fibration.agda)
[![License: Apache 2.0](https://img.shields.io/badge/Spec_%26_Software-Apache_2.0-orange)](LICENSE)
[![Hardware IP](https://img.shields.io/badge/SKPU_%26_D2NN-Patents_Pending_(TRL_3)-purple)](NOTICE)

[Project Portal](docs/index.md) · [Deep-Dive Explainer](docs/explainer.md) · [Verification Hub](docs/verify.md) · [Public Roadmap](ROADMAP.md) · [Ecosystem & Spheres](docs/ECOSYSTEM_AND_SPHERES.md)

</div>

> [!NOTE]
> 🌐 **Live Documentation & Interactive Portal:**  
> Читайте интерактивную версию спецификации со всеми стилями и схемами на **[hypersphere-openspec.github.io/core](https://hypersphere-openspec.github.io/core/)**

---

## Why HyperSphere?

Contemporary artificial intelligence faces two compounding ceilings—one mathematical and one thermodynamic.

Unconstrained autoregressive LLMs predict tokens statistically rather than certifying derivations axiomatically. Even with a modest per-step error floor $\varepsilon > 0$, end-to-end validity across $L$ unverified reasoning steps decays **exponentially**:

$$P(\text{Valid}) \le (1 - \varepsilon)^L \le e^{-\varepsilon L} \xrightarrow[L \to \infty]{} 0$$

Meanwhile, von Neumann GPU inference repeatedly shuttles gigabytes of matrix weights across off-chip HBM for every generated token—consuming **$10\text{--}1000\text{ ms}$** and **$\sim 10^2\text{--}10^4\text{ mJ}$** per multi-step trajectory—while RL-guided provers rely on multi-day stochastic tactic search over external formalizers.

**HyperSphere OpenSpec** establishes an open, invariant architectural standard for **deterministic neurosymbolic intelligence**. By unifying knowledge representation and homotopic inference into a single **active homotopic substrate**, HyperSphere eliminates stochastic proof drift within verified knowledge bases, runs natively in software on any commodity CPU or GPU today, enables **systematic synthesis of new sciences at disciplinary intersections**, and defines co-designed silicon (**SKPU**) and photonic (**D2NN**) processor blueprints at **TRL 3** that bypass matrix-weight memory shuttling by orders of magnitude in both latency and energy.

---

## Two Meanings, One Architecture

The name **HyperSphere** captures both its collaborative ecosystem and its mathematical substrate (detailed in [docs/ECOSYSTEM_AND_SPHERES.md](docs/ECOSYSTEM_AND_SPHERES.md) and [docs/explainer.md](docs/explainer.md)):

1. **A Modular Federation of Knowledge Spheres (Global & Local):**
   * **Distributed Global Intelligence:** OpenSpec decouples *knowledge authoring* from *compute provisioning*. Research institutes, clinicians, engineers, and independent contributors worldwide can curate and publish verified domain **knowledge spheres**, while distributed compute nodes execute inference across them—forming a **collective universal intelligence** beyond any single corporate monopoly.
   * **Plug-and-Play Local Composition:** The exact same protocol runs privately on a laptop, lab workstation, or factory server. Anyone can compose the immutable core with selected public commons spheres and private local spheres — $\mathcal{H}_ {\text{custom}} = \mathcal{H}_ {\text{core}} \oplus \mathcal{S}_ {\text{public}} \oplus \mathcal{S}_ {\text{lab/factory}} \oplus \mathcal{S}_ {\text{personal}}$—without retraining weights, catastrophic forgetting, or external data leakage.
2. **A Higher-Order Hypergraph ("Hyper-Sphere"):**
   * Rather than flattening real-world events into 1D token chains or dyadic RDF/OWL triples, HyperSphere encodes modular domain hypergraphs whose atomic units are role-indexed $n$-ary hyperedges $e = \langle \mathcal{R}_ e, \mathbf{X}_ e, \mathcal{C}_ e \rangle$ binding participants, semantic roles, and validity delimiters directly.

---

## From Fact-Checking to Synthesizing New Sciences

Human knowledge is trapped in isolated silos—physics, chemistry, molecular biology, materials science, and medicine rarely speak a shared formal language, even though major breakthroughs emerge **at their intersections**. HyperSphere turns cross-disciplinary synthesis into a structured computational process:

1. **A Common Algebraic Language Across Disciplines ($\text{Kāraka} + \mathcal{D}_ \infty$):** Every scientific sphere maps onto a unified six-role $n$-ary predicate interface and a bounded join-semilattice of intensional delimiters ($\mathcal{D}_ \infty$). When merging heterogeneous spheres ($\mathcal{S}_ {\text{physics}} \oplus \mathcal{S}_ {\text{biology}} \oplus \mathcal{S}_ {\text{chemistry}}$), delimiter joins ($\alpha_ 1 \sqcup \alpha_ 2$) automatically reject incompatible regimes ($\to \top$), while compatible sections glue coherently via the sheaf protocol $\mathcal{F} : \mathbf{Open}(\mathcal{X})^{\text{op}} \to \mathbf{HyperGraph}$.
2. **Deep Cross-Domain Reasoning in Linear Time ($\mathsf{hw} = 1$):** Connecting facts across layered scientific hierarchies ordinarily triggers the Cheeseman constraint phase transition and an $\mathcal{O}(2^n)$ search explosion. Context Slicing (Lemma 3) factors cross-branch qualifiers out of equijoin keys, preserving $\alpha$-acyclicity $(\mathrm{GYO} = (\emptyset, \emptyset))$ and unitary hypertree width ($\mathsf{hw} = 1$). Multi-hop inference across stacked scientific spheres executes in **strictly linear Word-RAM time** $\mathcal{O}(m \cdot \lvert \mathcal{E} \rvert \cdot d_ {\max})$.
3. **Bridging Unknown Gaps via Open-Box Filling ($\mathsf{hcomp}(\partial\mathbf{Box})$ — Protocol Extension):** When verified spheres from multiple disciplines surround an unsolved problem, their established laws form the known walls of a multidimensional **open cubical boundary $\partial(\mathbf{Box})$**. As an architectural protocol extension beyond the mechanized `--safe` kernel, filling $\partial(\mathbf{Box})$ via $\mathsf{hcomp}$ synthesizes admissible candidate bridges and isolates competing hypotheses into decisive falsifiable experiments (*experimentum crucis*). Once experimentally confirmed, each verified bridge closes the boundary into a new invariant—systematically generating new scientific knowledge atop existing disciplines.

---

## Four-Layer Stack & Software-First Portability

```text
  [1. PĀṆINI 3-CTRS / KĀRAKA-CSP]  Zero input-role entropy (H = 0; 720 -> 1 tie collapse)
                 │                  (language-agnostic 6-role interface for any domain/language)
                 ▼
  [2. NAVYA-NYĀYA LOGIC]           Intensional linter: D_∞ delimiters, non-vacuity witnesses,
                 │                  typed absence (Abhāva), & schema-invariant blockers
                 ▼
  [3. CUBICAL TYPE THEORY (TCB)]   Offline proof certification in Cubical Agda (--safe):
                 │                  Grothendieck fibrations (isProp) & 2D Kan coherence squares
                 ▼
  [4. α-ACYCLIC RUNTIME (hw = 1)]  Commodity CPU/GPU execution today (0 heap allocs in Julia)
                                    + optional TRL 3 SKPU (2T2R) & D2NN (AlN BIC) ceilings
```

1. **Morphosemantics & Role Framing (`Pāṇini 3-CTRS` + `Kāraka-CSP`):** Generative Sanskrit morphosyntax is formalized as a terminating, confluent Deterministic 3-CTRS (*Paribhāṣā 38 + 55*, $\mathbf{TreeStem}$ conditioned DPO pushouts for `6.4.22`, unidirectional *Tripādī* `8.2.1`, measure $\Phi \in \mathbb{N}^5$). Inverse parsing factorizes into $\mathrm{WFST}_ {\text{siddha}}^{-1} \circ \mathrm{WFST}_ {\text{tripādī}}^{-1}$ ($W_ {\text{lattice}} \le 5$ target) plus a totally unimodular `Kāraka-CSP` solver running in $\mathcal{O}(L + N_ {\text{words}}^3)$ ($\mathcal{O}(L)$ on bounded-capacity clauses)—acting as a universal six-role interface that requires **no Sanskrit knowledge** from end users.
2. **Intensional Epistemology (`Navya-Nyāya`):** Gaṅgeśa's *Siddhānta-lakṣaṇa Vyāpti* enforces constructive existential witnesses (`PrasiddhaHetu`, `PrasiddhaSādhya`, `PrasiddhaPratiyogin`), eliminates vacuous rules, treats negation (`Abhāva`) as a first-class typed record under LCWA semantics, and prunes refuted branches via stratified instance-level `Pratibandhaka` (*Bādha* / *Satpratipakṣa*) masks without breaking $\alpha$-acyclicity.
3. **Topological Bytecode (`Cubical Agda TCB`):** Predication is modeled as a Grothendieck fibration over contextualized loci $\mathcal{B}$ with `isProp` fibers (preventing univalence from collapsing locus and property), lifting five-membered *Pañcāvayava* inference into path-invariant 2D Kan squares verified offline in `--safe` Cubical Agda—never adding proof-assistant latency to runtime queries.
4. **Software-First Execution on Commodity Hardware (`hw = 1`):** No custom silicon or optics is required to run HyperSphere. Compiled $\alpha$-acyclic join trees execute deterministically via two-pass Yannakakis semi-join reduction on everyday laptops, workstations, and servers—achieving **`10.04 ms`** with **`0 bytes` of heap allocations** over **`1.3M` facts** in Julia on a standard Xeon CPU.

For full layer internals, see [docs/ARCHITECTURE_OVERVIEW.md](docs/ARCHITECTURE_OVERVIEW.md).

---

## 1-Click Reproducibility & Verification Tiers

> [!IMPORTANT]
> HyperSphere maintains a strict separation between **Tier 1 (Machine-Verified Formal Kernel)**, **Tier 2 (Executed Software & Wave-Optical Harnesses)**, and **Tier 3 (TRL 3 Hardware Design Studies & Protocol Extensions)**.

| Tier / Component | Source Code | Interactive Notebook (1-Click) | Verified Result |
| :--- | :--- | :--- | :--- |
| **Tier 1 · Formal Kernel** (`Cubical Agda v2.8.0.2`, `cubical v0.9`, `--safe`) | [`appendices/appendix_b_fibration.agda`](appendices/appendix_b_fibration.agda) | [`01_Verify_Cubical_Agda.ipynb`](notebooks/01_Verify_Cubical_Agda.ipynb)<br>[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/01_Verify_Cubical_Agda.ipynb) | **0 postulates**; `lift-vyapti`, 2D Kan square, `pancavayava-holonomy-invariance`, `SmokeTestParvata` compile cleanly (`exit 0`) |
| **Tier 2 · Role Uniqueness** (`Python / SciPy` Kāraka-CSP) | [`appendices/appendix_a_karaka_csp.py`](appendices/appendix_a_karaka_csp.py) | [`00_Verify_Karaka_CSP.ipynb`](notebooks/00_Verify_Karaka_CSP.ipynb)<br>[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/00_Verify_Karaka_CSP.ipynb) | Collapses **`720`** worst-case syncretic ties to **`1` unique optimum** ($H = 0$), matching Hungarian LP (`exit 0`) |
| **Tier 2 · CPU Inference** (`Julia v1.12.6`, `Intel Xeon 2.20 GHz`) | [`appendices/appendix_c_yannakakis.jl`](appendices/appendix_c_yannakakis.jl) | [`03_Verify_Yannakakis_Julia.ipynb`](notebooks/03_Verify_Yannakakis_Julia.ipynb)<br>[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/03_Verify_Yannakakis_Julia.ipynb) | **`10.04 ms`**, **`0 B` heap allocs** over `1.3M` facts (`6.42%` selectivity, `13,666` witnesses); **`×5.51` speedup** vs. `55.38 ms / 20.04 MB` baseline |
| **Tier 2 · Single-Pass Optics** (`PyTorch v2.14.1+cpu` ASM) | [`appendices/appendix_d_d2nn_asm.py`](appendices/appendix_d_d2nn_asm.py) | [`02_Verify_D2NN_ASM.ipynb`](notebooks/02_Verify_D2NN_ASM.ipynb)<br>[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/02_Verify_D2NN_ASM.ipynb) | `2048×2048` grid: **`CR = 22.61 dB`**, **`75.72 dB`** port isolation, **`ER = 28.35 dB`**, **`77.23 dB`** ABM dump, **`Q_min = 2422.5`** |
| **Tier 2 · Field Visualization** (`300 DPI PNG / PDF` intensity maps) | Uses [`appendix_d_d2nn_asm.py`](appendices/appendix_d_d2nn_asm.py) outputs | [`04_Plot_D2NN_Intensity_Maps.ipynb`](notebooks/04_Plot_D2NN_Intensity_Maps.ipynb)<br>[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hypersphere-openspec/core/blob/main/notebooks/04_Plot_D2NN_Intensity_Maps.ipynb) | Generates publication-ready wavefront intensity maps archived in [`docs/figures/`](docs/figures/) |

All four harnesses are wired into automated CI ([`.github/workflows/ci.yml`](.github/workflows/ci.yml)) and mirrored in the interactive [Verification Hub](docs/verify.md).

---

## Physical Performance Ceiling: SKPU & D2NN (TRL 3)

While HyperSphere runs purely in software today, the **SKPU** and **D2NN** design studies demonstrate the physical efficiency ceiling unlocked when off-chip matrix-weight shuttling is eliminated altogether (compared against typical $10\text{--}1000\text{ ms}$, $10^2\text{--}10^4\text{ mJ}$ GPU LLM multi-step reasoning trajectories):

| Substrate & Status | Execution Physics | Latency | Energy | Logical Drift (Verified KB) |
| :--- | :--- | :--- | :--- | :--- |
| **Allocating Set-Join** *(Julia CPU, executed)* | Hash sets & heap buffers | `55.38 ms` (`1.3M` facts) | `20.04 MB` heap + GC | `0%` (untyped; GC jitter) |
| **HyperSphere Core** *(Julia CPU, executed, App. C)* | Two-pass Yannakakis (sparse bitvector reset) | **`10.04 ms`** (`×5.51`, `1.3M` facts) | **`0 B` heap** (`0` allocations) | **`0%`** (certified via `Agda --safe`) |
| **Silicon SKPU** *(2T2R $\text{HfO}_ x$ ReRAM 28/22 nm, TRL 3)* | Kirchhoff's Laws in-memory (`2T2R`) | **`15–20 ns`** per 8-TIA read slice *(8 cycles/row)* | **`~25.2 pJ`** per 8-TIA slice *(`~3.15 pJ/predicate`)* | **`0%`** (hardware LCWA; `SNR ≈ 43.3 dB`) |
| **Optical D2NN** *(Strained AlN BIC + 4f-VECSEL, TRL 3 + ASM)* | Helmholtz wave interference | **`0.96 ns`** *(`959.3 ps`, 5-step syllogism)* | **`0.6 pJ`** signal/ch/pass *(`120–150 nJ` shared SDM pump)* | **`0%`** (deterministic wave pass; `OSNR_5 ≈ 34.8 dB`) |

* **SKPU Architecture (TRL 3):** Complementary **2T2R** cells with a dedicated Source Line ($V_ {\text{SL}} = 200\text{ mV}$) maintain state-invariant steady-state row current ($\partial I_ {\text{row, nom}}/\partial \mathbf{x} \equiv 0$, $323.2\ \mu\text{A}$), containing total ground bounce at **`13.90 mV`** ($< 18\text{ mV}$). $64 \times 64$ segmentation limits IR-drop to **`1.98%`** ($< 2\%$), Deep N-Well pockets isolate analog ground, $-0.25\text{ V}$ negative wordline cutoff achieves $I_ {\text{on}}/I_ {\text{leak}} \ge 1.78 \times 10^8$ at $+85^\circ\text{C}$, `8:1` MUX with active $0\text{ V}$ clamping + AZ-CDS delivers **`74.9%`** array efficiency and $\ge 18.6\text{ dB}$ RTN suppression, and a StrongARM comparator with a `65 ps` hardware XOR metastability timeout maps unresolved comparisons safely to $\bot \to \text{Abhāva}$ (LCWA), with Eyring read endurance $> 10^{12}$ cycles (subject to tunneling-gap field verification).
* **D2NN Architecture (TRL 3 + Wave Optics):** Three centered $\text{MgO:LiNbO}_ 3$ paraboloids couple through **epitaxial strained $\text{AlN}$** ($\varepsilon_ {xx} \approx -0.45\%$, $E_ g^{\text{QP}}(358\text{ K}) \approx 6.170\text{ eV} > 2h\nu = 6.123\text{ eV}$ at $405\text{ nm}$, suppressing interband TPA $\beta_ {\text{TPA, interband}} \approx 0.00\text{ cm/GW}$ with $N_ {\text{ox}} < 5 \times 10^{17}\text{ cm}^{-3}$, explicit excitonic/sub-bandgap defect caveats at $405\text{ nm}$, and an interband/exciton-TPA-free **`450–532 nm`** window). Stress-relieved $\text{MoS}_ 2$ micro-islands ($\le 10 \times 10\ \mu\text{m}^2$) encapsulated in $\text{hBN}$ prevent delamination, an 8-vortex **Merging-BIC** ($Q \propto k_ \parallel^{-6}$) sustains $Q \ge 2420$ across $\pm 6^\circ$, sapphire bulk coupling damps SAWs in $< 100\text{ ps}$, the spectrally/polarization-orthogonal *Abhāva* beam at `-6.84°` exits past the `5.27°` relay aperture into a 20th-order `ABM` sink (`-71.4 dB` analytical), and a free-space **4f-confocal `VECSEL` loop** (`+11.2 dB`, $\tau_ {\text{carrier}} \approx 120\text{ ps} < t_ {\text{pass}} = 196.5\text{ ps}$, `0.05 nm` ASE filter, `50 ps` adiabatic pulse) preserves $> 10^5$ parallel spatial modes across a `0.5 mm` field.

---

## Public Roadmap

HyperSphere is developed openly around a **frozen invariant formal core** and **community-extensible work packages**. For full milestones, engineering deliverables, and open research topics, see [**ROADMAP.md**](ROADMAP.md) and the extended research agenda ([docs/ROADMAP_FUTURE_RESEARCH.md](docs/ROADMAP_FUTURE_RESEARCH.md)):

* **WP1 · Distributed Federation & Discovery Protocols:** Formalizing the hypergraph sheaf $\mathcal{F} : \mathbf{Open}(\mathcal{X})^{\text{op}} \to \mathbf{HyperGraph}$, cryptographic signing/verification of public spheres, distributed query routing across sphere hosts and compute nodes, and `--safe` Cubical Agda mechanization of the $\mathcal{D}_ \infty$ algebra and $\mathsf{hcomp}(\partial\mathbf{Box})$ cross-science synthesis.
* **WP2 · Multilingual Front-Ends & Domain Spheres:** Evaluating Sanskrit segmentation on DCS–Heritage corpora, building grammar-constrained `Kāraka-CSP` front-ends for modern languages, creating No-Code visual authoring studios for domain experts, and seeding open commons spheres (physics, chemistry, medicine, engineering).
* **WP3 · Silicon SKPU Prototyping:** Multi-corner PVT, `trnoise`, and 1000-run Monte-Carlo SPICE plus post-layout PEX on open-source PDKs (`SKY130` / `IHP SG13G2+MEMRES`), scaling toward modular write-protected domain-ROM banks/chiplets preserving on-die $64 \times 64$ summation over digital host/chiplet buses (`UCIe/CXL/PCIe`).
* **WP4 · Photonic D2NN Validation:** Multi-pass 4f+VECSEL numerical modeling, 3D FDTD / RCWA finite-aperture metasurface verification (`Meep` / `TORCWA`), `450–532 nm` optical-window testing, and collimated-plane optical routing across exchangeable passive phase-mask cartridges sharing the active nonlinear cavity.

---

## Repository Map

<details>
<summary><strong>Browse complete repository layout & links</strong></summary>

| Path | Description |
| :--- | :--- |
| [`ROADMAP.md`](ROADMAP.md) | Public engineering roadmap (`WP1–WP4`) and contribution milestones |
| [`docs/index.md`](docs/index.md) | Project portal landing page |
| [`docs/explainer.md`](docs/explainer.md) | Popular-science deep dive (*Intelligence at the Speed of Light*) |
| [`docs/verify.md`](docs/verify.md) | 1-Click Colab launchpad and CI verification summary |
| [`docs/ECOSYSTEM_AND_SPHERES.md`](docs/ECOSYSTEM_AND_SPHERES.md) | Global distributed intelligence vs. local sphere composition guide |
| [`docs/ROADMAP_FUTURE_RESEARCH.md`](docs/ROADMAP_FUTURE_RESEARCH.md) | Open research problems for follow-on papers & contributors |
| [`docs/ARCHITECTURE_OVERVIEW.md`](docs/ARCHITECTURE_OVERVIEW.md) | Concise cross-layer technical architecture summary |
| [`docs/figures/`](docs/figures/) | Publication-grade 300 DPI PNG / PDF wavefront intensity maps |
| [`appendices/appendix_a_karaka_csp.py`](appendices/appendix_a_karaka_csp.py) | Kāraka-CSP uniqueness verification (`Python / SciPy`) |
| [`appendices/appendix_b_fibration.agda`](appendices/appendix_b_fibration.agda) | Machine-verified Cubical Agda core (`--cubical --safe --guardedness`) |
| [`appendices/appendix_c_yannakakis.jl`](appendices/appendix_c_yannakakis.jl) | Zero-allocation two-pass Yannakakis benchmark (`Julia v1.12.6`) |
| [`appendices/appendix_d_d2nn_asm.py`](appendices/appendix_d_d2nn_asm.py) | Single-pass ASM D2NN wave simulator (`PyTorch v2.14.1`, academic verification only) |
| [`notebooks/`](notebooks/) | Five reproducible notebooks: [`00`](notebooks/00_Verify_Karaka_CSP.ipynb), [`01`](notebooks/01_Verify_Cubical_Agda.ipynb), [`02`](notebooks/02_Verify_D2NN_ASM.ipynb), [`03`](notebooks/03_Verify_Yannakakis_Julia.ipynb), [`04`](notebooks/04_Plot_D2NN_Intensity_Maps.ipynb) |
| [`paper/hypersphere_openspec.bib`](paper/hypersphere_openspec.bib) | Complete IEEE BibTeX bibliography (`[1]–[110]`) for the OpenSpec preprint |
| [`.github/workflows/ci.yml`](.github/workflows/ci.yml) | Continuous integration workflow running all verification suites |
| [`CITATION.cff`](CITATION.cff) | Standard academic citation metadata (Zenodo DOI / arXiv / ORCID) |
| [`CONTRIBUTING.md`](CONTRIBUTING.md), [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md), & [`SECURITY.md`](SECURITY.md) | Community contribution rules, code of conduct, and security reporting |
| [`LICENSE`](LICENSE) & [`NOTICE`](NOTICE) | Apache 2.0 software license, legal IP boundaries, and `Patents Pending` notice |

</details>

---

### Citation

If you use HyperSphere OpenSpec in academic research, please cite our specification:

```bibtex
@article{lovygin2026hypersphere,
  title     = {{HyperSphere OpenSpec}: A Deterministic Neurosymbolic {AI} and Universal Knowledge Architecture with Co-Designed Silicon ({SKPU}) and Photonic ({D2NN}) Processors},
  author    = {Lovygin, Alexander A.},
  journal   = {Preprint},
  year      = {2026},
  doi       = {10.5281/zenodo.24805150},
  url       = {https://github.com/hypersphere-openspec/core}
}
```

## Citation & Legal Boundary

* **Citation:** If you build upon the formal core, software runtime, or benchmarks, please cite this specification using [`CITATION.cff`](CITATION.cff).
* **License & IP Notice:**
  * **OpenSpec Interfaces & Reference Software ([`appendices/appendix_a_karaka_csp.py`](appendices/appendix_a_karaka_csp.py), [`appendices/appendix_b_fibration.agda`](appendices/appendix_b_fibration.agda), [`appendices/appendix_c_yannakakis.jl`](appendices/appendix_c_yannakakis.jl)):** Released under the **Apache License 2.0** ([`LICENSE`](LICENSE)) accompanied by [`NOTICE`](NOTICE).
  * **Wave-Optical Simulator ([`appendices/appendix_d_d2nn_asm.py`](appendices/appendix_d_d2nn_asm.py) & [`notebooks/04_Plot_D2NN_Intensity_Maps.ipynb`](notebooks/04_Plot_D2NN_Intensity_Maps.ipynb)):** Provided **solely for academic verification and reproducibility** without granting any license to fabricate or practice pending hardware apparatus or manufacturing-method claims.
  * **Physical Hardware Architectures (`SKPU` & `D2NN`):** Protected by priority patent filings (**Patents Pending**; filing details and legal boundaries are recorded in [`NOTICE`](NOTICE)).
