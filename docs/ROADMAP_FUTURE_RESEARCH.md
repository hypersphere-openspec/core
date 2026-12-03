# Future Research Agenda (`WP1–WP4`)

* [Project Portal](index.md) · [Main Overview](../README.md) · [Public Roadmap](../ROADMAP.md) · [Architecture Overview](ARCHITECTURE_OVERVIEW.md) · [Ecosystem & Spheres](ECOSYSTEM_AND_SPHERES.md) · [Verification Hub](verify.md)

---

This document outlines open mathematical, systems, microelectronic, and nanophotonic research problems extending the frozen **HyperSphere OpenSpec `v1.0.0`** baseline. While the formal core (`Appendix B`) is machine-verified in `--safe` Cubical Agda and core harnesses (`Appendices A, C, D`) are executed, the workstreams below define the community research frontier across follow-on tracks.

---

## Track 1 · Formal Epistemology, Pāṇinian Compilation & Acyclic Engines (`WP1 + WP2`)

### 1.1. Mechanizing Extended Formal Modules in `--safe` Cubical Agda (`WP1`)
* **Delimiter Join-Semilattice ($\mathcal{D}_ \infty$):** Mechanize $\mathcal{D}_ \infty = \mu X.(\mathcal{D}_ 0 \oplus (\mathcal{D}_ 0 \times X))$ in `HyperSphere.Core.Delimiters` (associativity, commutativity, idempotence, Rees-quotient conflict collapse $\to \top$, and upward monotonicity of $\mathsf{Inhere}$ across compatible refinements).
* **Context Slicing & Stratified Barriers:** Mechanize Lemma 3 (*Context Slicing*) over `isSet`-truncated relation tables and formalize end-to-end *Pratibandhaka* defeat scenarios (*Bādha* and *Satpratipakṣa*) preserving schema $\alpha$-acyclicity.
* **Cross-Science Synthesis (`hcomp`) & Sheaf Federation ($\mathcal{F}$):** Move the two architectural protocol extensions from specification to `--safe` mechanization: (i) open-box coboundary filling $\mathsf{hcomp}(\partial\mathbf{Box})$ for locating structural gaps across intersecting domain spheres and isolating minimal *experimentum crucis* hypotheses, and (ii) the sheaf of knowledge hypergraphs $\mathcal{F} : \mathbf{Open}(\mathcal{X})^{\text{op}} \to \mathbf{HyperGraph}$ with verified overlap gluing and cryptographic sphere-signing primitives.

### 1.2. Morphosemantic Compilers & Language-Agnostic Front-Ends (`WP2`)
* **Corpus Evaluation on Historical Sanskrit:** Implement the full factored inverse cascade $\operatorname{WFST}_ {\text{siddha}}^{-1} \circ \operatorname{WFST}_ {\text{tripādī}}^{-1}$ with `1.1.63` elision guards, Nāgeśabhaṭṭa's lattice (`38 + 55`), DPO `TreeStem` (`6.4.22`), and TU `Kāraka-CSP` (including Pass-2 lexicographic bitmask fixing for multi-capacity $c_ j > 1$ clauses), and evaluate lattice width ($W_ {\text{lattice}} \le 5$), runtime scaling, and uniqueness ($H = 0$) on **DCS / Sanskrit Heritage** corpora ($N \ge 500\text{--}1000$).
* **Constrained Modern-Language Front-Ends & No-Code Studio:** Develop grammar-constrained `Kāraka-CSP` parsers for modern scientific English and other natural languages, paired with a browser/desktop **No-Code Authoring Studio** integrating a Navya-Nyāya epistemological linter and GYO $\alpha$-acyclicity advisor for clinicians, physicists, and engineers.

### 1.3. Comparative Engine Benchmarks & Drift Audits (`WP2`)
* **Extended Julia Engine:** Add complete *free-connex* constant-delay witness enumeration and `Arrow / mmap` zero-copy persistence to [`appendix_c_yannakakis.jl`](../appendices/appendix_c_yannakakis.jl).
* **Cross-Engine & Cross-Hardware Benchmarking:** Benchmark HyperSphere across 4 join-tree topologies × 4 selectivities ($0.5\%, 2\%, 5\%, 10\%$) against **DuckDB**, **SQLite**, **Soufflé Datalog**, and **SWI-Prolog**, alongside cross-platform latency/energy profiling (`CPU / GPU / CPU+GPU / NPU`: `p50/p99`, QPS, Watts, mJ/Query).
* **Stochastic Drift Stress Tests:** Construct adversarial multi-hop reasoning benchmarks ($L = 3 \dots 25$) embedding *vyadhikaraṇa*, *āśrayāsiddhi*, *kevalānvayin*, and *bādha* edge cases to quantify `0%` verified-KB drift vs. exponential decay in frontier autoregressive LLMs.

---

## Track 2 · Silicon SKPU Verification & Modular Domain-ROM Banks (`WP3`, `TRL 3 → 5+`)

*Note: Physical SKPU circuit architectures are Patents Pending ([`NOTICE`](../NOTICE)); this track covers open-PDK simulation, validation, and architectural modeling.*

### 2.1. Open-PDK Transistor-Level & Post-Layout PEX Validation
* **Open-Source SPICE Netlists:** Build reproducible `ngspice` / `OpenVAF` / `Xyce` netlist generators targeting open PDKs (**`IHP SG13G2+MEMRES`**, **`SKY130`**, and **`GF180MCU`**) with calibrated $\text{HfO}_ x$ ReRAM compact models.
* **Statistical & Corner Sign-Off:** Validate `64 × 64` segmented clusters with H-Tree RLC parasitics ($\partial I_ {\text{row, nom}}/\partial \mathbf{x} \equiv 0$, $V_ {\text{bounce, total}} < 18\text{ mV}$, $\text{IR-drop} < 2.0\%$), 1000-run Monte Carlo ($\sigma_ G/\mu_ G = 12\%$ + Pelgrom transistor mismatch), multi-corner PVT ($-40^\circ\text{C}$ to $+85^\circ\text{C}$), transient-noise (`trnoise`) AZ-CDS verification ($\ge 18.6\text{ dB}$ RTN suppression, $\text{SNR} \ge 30\text{ dB}$, CMFB phase margin $\ge 60^\circ$, capacitive divider $C_ {\text{AZ}}/(C_ {\text{AZ}} + C_ {gs,M1})$), `65 ps`-scaled StrongARM XOR metastability resolution, and closed-loop `write-verify` calibration.
* **Post-Layout PEX (`8 × 8` Tile):** Generate open physical layouts (`KLayout` / `Magic`) including dual-MIM $C_ {\text{AZ}}$ capacitors and Deep N-Well isolation pockets to extract post-layout RC parasitics and compare FoM against contemporary CIM and CiROM macros.

### 2.2. Reliability Physics, Alternative Substrates & Modular ROM Banks
* **Tunneling-Gap Endurance & Alternative Memories:** Quantify localized tunneling-gap ($g_ {\text{gap}} \approx 0.6\text{--}1.0\text{ nm}$) electric-field enhancement in Eyring read-disturb kinetics and benchmark alternative complementary substrates (`FeFET/FTJ`, `PCM`, `SOT/STT-MRAM`, pure CMOS `SRAM/TCAM/mask-ROM`).
* **Write-Protected Domain-ROM Banks/Chiplets:** Model modular read-only SKPU banks/chiplets carrying certified public commons spheres—preserving $64 \times 64$ analog summation strictly on-die while exchanging digital predicate bitvectors over standard host/chiplet interconnects (`UCIe / CXL / PCIe`) with locally writable private arrays.

---

## Track 3 · Photonic D2NN Full-Wave Validation & Exchangeable Spheres (`WP4`, `TRL 3 → 5+`)

*Note: Physical D2NN optical architectures are Patents Pending ([`NOTICE`](../NOTICE)); this track covers numerical full-wave modeling and academic simulation.*

### 3.1. Full-Wave 3D RCWA & Finite-Aperture 3D FDTD Cross-Validation
* **Cross-Solver Benchmarking:** Independently validate the strained-$\text{AlN}$ Merging-BIC stack (`Al2O3 / AlN / hBN-MoS2-hBN` + symmetry-restoring layer) using **3D RCWA** (`TORCWA` / `FMMAX` / `legume`) and **finite-aperture 3D FDTD** (`Meep`), verifying grid convergence against analytical asymptotics.
* **Finite-Waist & Cutoff Optimization:** Map bidirectional substrate diffraction cutoffs ($\Lambda_ {\max}$), sixth-order $Q(k_ \parallel) \propto k_ \parallel^{-6}$ dispersion, lateral photonic-crystal confinement across the focused Gaussian spot ($2w_ {f,\text{sig}} \approx 12.2\ \mu\text{m}$), pillar fabrication tolerances ($\Delta D$), sapphire SAW damping ($< 100\text{ ps}$), and $\text{Ti/Pt}$ microheater tuning ($\pm 0.065\text{ nm}$).

### 3.2. Spectral Windows, Multi-Pass Loop & Optical Cartridge Routing
* **$405\text{ nm}$ vs. $450\text{--}532\text{ nm}$ Spectral Characterization:** Quantify excitonic and $N_ {\text{ox}} / V_ {\text{Al}}$ mid-gap defect-assisted TPA/FCA/FCR near $405\text{ nm}$ versus the interband- and exciton-TPA-free **$450\text{--}532\text{ nm}$** operating window, alongside alternative wide-bandgap hosts ($\text{Si}_ 3\text{N}_ 4$, $\text{TiO}_ 2$, $\text{Ta}_ 2\text{O}_ 5$, $\text{HfO}_ 2$, ENZ).
* **Closed 5-Pass `4f-VECSEL + ABM` Dynamics:** Couple complex 3D RCWA Jones matrices into a 5-pass multi-channel ($8 \times 8$ / $16 \times 16$ SDM) loop simulation incorporating Frantz–Nodvik gain recovery ($\tau_ {\text{carrier}} \approx 120\text{ ps} < t_ {\text{pass}} = 196.5\text{ ps}$), ASE noise accumulation ($\operatorname{OSNR}_ 5$), $50\text{ ps}$ adiabatic pulse propagation, and inter-port diffractive crosstalk ($\le -20\text{ dB}$).
* **Collimated-Plane Optical Cartridge Routing:** Model optical routing elements placed in the collimated plane of the $4\text{f}$ telecentric relay to switch passive, zero-static-power exchangeable phase-mask crystal cartridges encoding distinct domain spheres through a shared Merging-BIC + VECSEL nonlinear core.