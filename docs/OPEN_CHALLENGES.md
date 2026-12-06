# Open Research Challenges & Call for Contributions

**HyperSphere OpenSpec** is designed as a foundational, community-built knowledge commons. 
To foster independent research, master's/doctoral theses, and grant-funded sub-projects without corporate paywalls, this catalog details **15 concrete research challenges** spanning logic, computational linguistics, database systems, and hardware verification.

Researchers and student teams are warmly invited to tackle any challenge, publish their findings independently, and cite the baseline specification ([Zenodo: 10.5281/zenodo.24805150](https://doi.org/10.5281/zenodo.24805150) / arXiv).

---

## Track 1: Formal Logic & Type Theory (Agda / CTT)

* **Challenge 1.1 (`agda-d-inf`):** Complete formalization of the delimiter semilattice $\mathcal{D}_\infty$ (Rees quotient over the conflict ideal $I_{\text{conf}}$) with machine-checked proofs of associativity, commutativity, and monotonicity in `--safe` Cubical Agda.
* **Challenge 1.2 (`agda-context-slicing`):** Machine-verify Lemma 3 (Guarded Context Slicing) over discrete `isSet` table types, confirming that relational selection pushdown preserves $\alpha$-acyclicity.
* **Challenge 1.3 (`agda-badha-barriers`):** Mechanize stratified *Pratibandhaka* (*Bādha* / *Satpratipakṣa*) instance-level filtering in Cubical Agda without altering schema acyclicity.
* **Challenge 1.4 (`agda-hcomp-box`):** Construct an operational `--safe` prototype for interdisciplinary hypothesis synthesis via open-box boundary filling $\mathsf{hcomp}(\partial\mathbf{Box})$.

---

## Track 2: Computational Linguistics & Semantic Parsing (Python / Rust)

* **Challenge 2.1 (`karaka-vidyut`):** Integrate the totally unimodular `Kāraka-CSP` solver with the open-source Pāṇinian engine `vidyut-prakriya` to create an end-to-end Sanskrit sentence parser.
* **Challenge 2.2 (`dcs-corpus-benchmark`):** Run the factorized transducer cascade on $N = 1{,}000$ sentences from the *Digital Corpus of Sanskrit* (DCS) / *Sanskrit Heritage*, measuring lattice width ($W_{\text{lattice}} \le 5$) and role-assignment uniqueness ($H = 0$).
* **Challenge 2.3 (`multilingual-karaka`):** Implement a multilingual dependency-to-Kāraka mapping pipeline (English, German, Ukrainian) converting Universal Dependencies into the 6 canonical semantic roles.
* **Challenge 2.4 (`no-code-studio`):** Build a lightweight browser-based graphical schema editor (`Svelte` / `React` + `XYFlow`) for non-programmers with automatic GYO cycle detection.

---

## Track 3: High-Performance Database Systems & Hypergraphs (Julia / Rust)

* **Challenge 3.1 (`julia-nary-joins`):** Extend `HyperSphereJoin.jl` to arbitrary $n$-ary hyperedges with composite separator keys and zero-allocation memory-mapped storage (`Arrow.jl` / `mmap`).
* **Challenge 3.2 (`db-benchmarks`):** Benchmark the zero-allocation Yannakakis implementation against DuckDB, SQLite, Soufflé Datalog, and SWI-Prolog across 4 join-tree topologies at scale ($>10^7$ facts).
* **Challenge 3.3 (`free-connex-enum`):** Implement a constant-delay, output-linear enumerator for *free-connex* acyclic queries with minimal memory footprint.
* **Challenge 3.4 (`llm-drift-eval`):** Conduct an empirical evaluation comparing unconstrained LLM multi-step reasoning drift ($L = 3\dots 25$) against the deterministic HyperSphere pipeline on deceptive epistemic trap datasets.

---

## Track 4: Open Hardware Modeling (SPICE / Photonics, Academic Verification)

* **Challenge 4.1 (`sky130-reram-spice`):** Develop open-source `ngspice` / `OpenVAF` netlists for the complementary 2T2R SKPU memory macro targeting the open **SkyWater SKY130** or **IHP SG13G2+MEMRES** PDKs with 1000-run Monte Carlo and PVT corners.
* **Challenge 4.2 (`meep-bic-3d`):** Perform 3D FDTD simulations in `Meep` of the finite-waist ($w = 12.2\ \mu\text{m}$) Gaussian beam interaction with the strained single-crystal $\text{AlN}$ Merging-BIC metasurface, quantifying out-of-plane scattering loss.
* **Challenge 4.3 (`torcwa-convergence`):** Cross-validate 3D RCWA (`TORCWA` / `FMMAX` / `legume`) against 3D FDTD for 8-vortex Merging-BICs at $\lambda = 450\text{--}532\text{ nm}$ across $\pm 6^\circ$ incidence.

---

## Submitting Your Work

Have you made progress on any of these challenges? 
* Open an issue using the [Research Challenge Submission Template](https://github.com/hypersphere-openspec/core/issues/new?template=research_challenge.yml).
* Start a thread in [GitHub Discussions](https://github.com/hypersphere-openspec/core/discussions).
