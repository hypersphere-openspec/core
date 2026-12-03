# Architecture Overview

* [Project Portal](index.md) · [Main Overview](../README.md) · [Deep-Dive Explainer](explainer.md) · [Ecosystem & Spheres](ECOSYSTEM_AND_SPHERES.md) · [Verification Hub](verify.md) · [Public Roadmap](../ROADMAP.md)

---

## End-to-End Deterministic Stack

HyperSphere separates optional fuzzy natural-language drafting from a strictly deterministic, four-layer deduction pipeline compiled over typed $n$-ary knowledge hyperedges $e = \langle \mathcal{R}_ e, \mathbf{X}_ e, \mathcal{C}_ e \rangle$:

```text
  [1. PĀṆINI 3-CTRS / KĀRAKA-CSP]  Deterministic morphosyntax + TU 6-role binding (H = 0)
                 │
                 ▼
  [2. NAVYA-NYĀYA LINTER]          D_∞ join-semilattice, non-vacuity witnesses, Abhāva,
                 │                  & schema-invariant Pratibandhaka tuple masks
                 ▼
  [3. CUBICAL AGDA TCB (OFFLINE)]  isProp Grothendieck fibrations & 2D Kan coherence squares
                 │                  (0 postulates in --safe mode; zero runtime latency)
                 ▼
  [4. α-ACYCLIC RUNTIME (hw = 1)]  Context Slicing + 2-pass Yannakakis in Word-RAM O(m·|E|·d_max)
                 │
                 ├──► Commodity Software Execution Today (Julia 0 B heap allocs, 10.04 ms)
                 └──► TRL 3 Physical Ceilings: SKPU (2T2R IMC) & D2NN (AlN BIC + 4f-VECSEL)
```

---

## 1. Layer 1 · Pāṇinian 3-CTRS & Totally Unimodular `Kāraka-CSP`

* **Generative Morphosyntax (`3-CTRS`):** Classical Sanskrit inflectional synthesis is formalized as an oriented Deterministic 3-CTRS $\mathcal{G}_ {\text{Pāṇini}} = \langle \Sigma, \mathcal{V}_ {\text{meta}}, \mathcal{D}, \mathcal{G}_ {\text{gaṇa}}, \mathcal{S}_ {\text{śiva}}, \mathcal{R}_ {\text{sūtra}} \rangle$ (`42` canonical *Śivasūtra* phonemes across `43` slots + `14` *it* markers = `57` elements, plus derived *ayogavāha*).
* **Conflict Resolution & Category Semantics:**
  * *Paribhāṣā* lattice (Nāgeśabhaṭṭa, *Paribhāṣā 38 + 55*): $\operatorname{Apavāda} \succ \operatorname{Antaraṅga} \succ \operatorname{Nitya} \succ \operatorname{Para} \succ \operatorname{Pūrva}$.
  * Phantom-type elision (`1.1.62`) guarded by negative stem-blocking (`1.1.63` *na lumatāṅgasya* for *luk/ślu/lup*).
  * Conditioned Double-Pushout (DPO) spans in the rooted-tree subcategory $\mathbf{TreeStem}$ inside $\mathbf{AGraphs}_ {\text{ATG}}$ for the *Ābhīya* segment (`6.4.22`), paired with the strictly unidirectional *Tripādī* cascade (`8.2.1`, 295 sūtras) and cross-stratum *siddha* interfaces $\mathcal{I}_ {\text{exc}}$.
  * **Theorem 1** establishes strong operational termination via lexicographic measure $\Phi \in \mathbb{N}^5$ along an acyclic feeding DAG and global confluence under priority-governed reduction.
* **Inverse Parsing (`WFST^-1` + `Kāraka-CSP`):**
  * Factorizes into $\operatorname{WFST}_ {\text{siddha}}^{-1} \circ \operatorname{WFST}_ {\text{tripādī}}^{-1}$ ($W_ {\text{lattice}} \le 5$ design target on isolated transitions) feeding a bipartite **totally unimodular (TU)** `Kāraka-CSP` polytope (**Lemma 1**) over six canonical roles (*Apādāna*, *Sampradāna*, *Karaṇa*, *Adhikaraṇa*, *Karman*, *Kartṛ*) plus a residual slot (`j = 0`).
  * **Theorem 2** establishes $\mathcal{O}(L + N_ {\text{words}}^3)$ complexity ($\mathcal{O}(L)$ on bounded-capacity elementary clauses). Positional base-$(N_ {\text{words}}+1)$ tie-breaking eliminates permutation degeneracies ($H = 0$), verified by [`appendices/appendix_a_karaka_csp.py`](../appendices/appendix_a_karaka_csp.py) collapsing **`720`** worst-case syncretic ties to **`1`** unique optimum matching the Hungarian LP.
  * **Language-Agnostic Role Interface:** Domain contributors require no Sanskrit knowledge; the six-role *Kāraka* frame serves as a universal $n$-ary schema for structured interfaces and constrained modern-language parsers.

---

## 2. Layer 2 · Navya-Nyāya Intensional Epistemology

* **Relational Triad & Delimiter Semilattice:** Every claim binds $\langle \text{Viśeṣya}, \text{Prakāra}, \text{Saṃsarga} \rangle$ (*Saṃyoga*, *Samavāya*, *Svarūpa*) under a contextual coordinate $\alpha = \langle \alpha_ {\text{dharma}}, \alpha_ {\text{sambandha}}, \alpha_ {\text{deśa}}, \alpha_ {\text{kāla}} \rangle$ in the bounded join-semilattice $\langle \mathcal{D}_ \infty, \sqcup, \sqsubseteq, \bot, \top \rangle$ built atop inductive primitive chains $\mathcal{D}_ {\text{chain}} = \mu X.(\mathcal{D}_ 0 \oplus (\mathcal{D}_ 0 \times X))$ (*akhaṇḍopādhi*). Incompatible merges collapse associatively to $\top$, while $\mathsf{ValidDelimiter}$ rejects *vyadhikaraṇa* fallacies constructively.
* **Non-Vacuous Invariable Pervasion (*Siddhānta-lakṣaṇa Vyāpti*):** Gaṅgeśa's quantifier-free rule schema requires three constructive witnesses—`PrasiddhaHetu`, `PrasiddhaSādhya`, and `PrasiddhaPratiyogin`—and unifies standard and universal (*Kevalānvayin*) predicates in `CanonicalVyapti`.
* **Typed Absence (`Abhāva`) & Cognitive Blockers (`Pratibandhaka`):** Negation is a first-class typed record under Locally Closed World Assumption (LCWA) semantics with involutive double-absence (*dvitīyābhāva*) restricted to static relational absence (*atyantābhāva*) at fixed slices $\sigma$. Stratified *Pratibandhaka* barriers (*Bādha* / *Satpratipakṣa*) act purely as instance-level tuple masks $\mathcal{R}_ e^{\text{eff}} = \mathcal{R}_ e \cap \mathcal{M}_ {\text{allow}}(e)$, preserving schema $\alpha$-acyclicity and unitary hypertree width (**Theorem 3**).

---

## 3. Layer 3 · Cubical Type Theory Offline TCB (`Cubical Agda --safe`)

* **Grothendieck Fibrations (`isProp`):** Predication is modeled as a $(-1)$-truncated Grothendieck fibration over a base type of contextualized loci $\mathcal{B}$, with every `Predicate` carrying an explicit intensional descriptor bundle (`prop-id`, `rel`, `delim`). Truncating fibers to `isProp` prevents Voevodsky's univalence from collapsing locus and property ("Mountain $\neq$ Fire") or extensionally co-extensive predicates.
* **2D Kan Syllogisms (*Pañcāvayava*):** Five-membered syllogistic inference compiles into an explicit 2D Kan coherence square (`pancavayava-kan-square-correct` / `pancavayava-kan-square-pathp`)—a vertical 2-cell in the category of elements $\int_ {\mathcal{B}} S$. **Theorem 4** establishes definitional transport reduction (`pancavayava-refl-transport = refl`) and proof uniqueness grounded in *Pakṣadharmatā*; **Theorem 5** proves holonomy invariance across non-homotopic paths in $\mathcal{B}$ ($\pi_ 1(\mathcal{B}, l_ 0) \neq 0$); **Theorem 6** (`lift-vyapti` / `lift-canonical-vyapti`) constructively lifts Gaṅgeśa's negative law under decidability `DecInhere`.
* **Offline Certification (`TCB`):** Mechanized in `Cubical Agda v2.8.0.2` (`cubical v0.9`, `--cubical --safe --guardedness`, **0 postulates**, [`appendices/appendix_b_fibration.agda`](../appendices/appendix_b_fibration.agda)). Agda runs strictly offline at rule-compilation time—never on live runtime queries.
* **Protocol Extensions Beyond `--safe` Kernel:** Open-box coboundary synthesis $\mathsf{hcomp}(\partial\mathbf{Box})$ and the federated sheaf $\mathcal{F} : \mathbf{Open}(\mathcal{X})^{\text{op}} \to \mathbf{HyperGraph}$ are specified as architectural extensions for follow-on mechanization.

---

## 4. Layer 4 · $\alpha$-Acyclic Runtime (`hw = 1`) & Commodity Execution

* **Context Slicing & Acyclicity:** Evaluating queries as homotopy limits in $\mathbf{cSet}$ collapses to exact relational natural joins over discrete `isSet` IDs. **Lemma 3** (*Context Slicing*) factors contextual delimiter qualifiers out of equijoin keys into a parametric slice $\alpha^*$, eliminating cross-branch cycles so $\operatorname{GYO}(\widetilde{\mathcal{H}}_ {\text{core}}) = (\emptyset, \emptyset)$ (**Theorem 7**) and $\mathsf{hw}(\widetilde{\mathcal{H}}_ {\text{core}}) \equiv 1$ (**Theorem 8**) without triggering the Cheeseman $\mathcal{O}(2^n)$ phase transition.
* **Linear Word-RAM Execution:** **Theorem 9** proves $\mathcal{O}(m \cdot \lvert \mathcal{E} \rvert \cdot d_ {\max})$ inference complexity via two-pass Yannakakis semi-join reduction over dense-indexed bitvectors with sparse dirty-index resets.
* **Executed Julia CPU Benchmark ([`appendices/appendix_c_yannakakis.jl`](../appendices/appendix_c_yannakakis.jl)):** On a 13-node branching join tree (`1.3M` facts, `6.42% ≤ 7%` per-table selectivity, `13,666` witnesses) on `Intel(R) Xeon(R) CPU @ 2.20GHz` (`Julia v1.12.6`), execution finishes in **`10.04 ms`** with **`0 bytes` of heap allocations**—a **`×5.51` speedup** over an allocating Set-Join baseline (`55.38 ms`, `20.04 MB` heap) on the exact same CPU.

---

## 5. Silicon SKPU Architecture (`TRL 3` Design Study · Patent `a202607324`)

* **Complementary `2T2R` IMC Cell & Data-Invariant Current:** Pairs of $\text{TiN}/\text{HfO}_ x/\text{TaO}_ x/\text{TiN}$ memristors ($R_ {\text{on, eff}} \approx 40\text{ k}\Omega$, $R_ {\text{off}} \approx 4\text{ M}\Omega$) encode *Vidhi* vs. *Abhāva* complementarily $(G^+, G^-)$ with a dedicated Source Line ($V_ {\text{SL}} = 200\text{ mV}$). **Theorem 10** enforces data-state-invariant nominal row current ($I_ {\text{row, nom}} \approx 323.2\ \mu\text{A}$, $\partial I_ {\text{row, nom}}/\partial \mathbf{x} \equiv 0$), bounding total dynamic ground bounce (with $3\sigma$ `12%` dispersion, $\tau_ {\text{rise, SL}} = 100\text{ ps}$, and wire crosstalk) to **`13.90 mV < 18 mV`**.
* **Array Segmentation, Isolation & Endurance:** `64 × 64` sub-arrays ($0.50 \times 0.80\ \mu\text{m}$ nominal 28/22 nm pitch, dual-sided $H$-Tree with $\Delta t_ {\text{skew}} \le 0.38\text{ ps}$ and $\tau_ {RC,\text{wire}} \approx 24.2\text{ fs}$) keep total `IR-drop` at **`1.98% < 2.0%`**. Deep N-Well pockets isolate analog ground, $-0.25\text{ V}$ unselected WL cutoff achieves $I_ {\text{on}}/I_ {\text{leak}} \ge 1.78 \times 10^8$ at $+85^\circ\text{C}$, $850\text{ nm}$ BEOL oxide bounds selector self-heating to $< 0.08\text{ K}$, and Eyring read endurance exceeds $> 10^{12}$ cycles (subject to tunneling-gap field verification).
* **Readout Periphery & Metastability Recovery:** An `8:1` column MUX (actively clamping unselected bitlines to $0\text{ V}$ during read and applying write-inhibit biasing during 8-bit interleaved programming) achieves **`74.9%` array efficiency** and drives a differential Folded-Cascode TIA ($f_ {-3\text{dB}} \approx 212.2\text{ MHz}$, $V_ {\text{EE}} = -0.9\text{ V}$) with Auto-Zeroing CDS ($C_ {\text{AZ}} = 50\text{ fF}$, $\ge 18.6\text{ dB}$ RTN suppression, $\text{SNR}_ {\text{actual}} \approx 43.3\text{ dB}$). Analytical steady-bias active-read energy is **`~25.2 pJ` per 8-TIA slice** (`~3.15 pJ/predicate`) at a **`15–20 ns`** slice cycle. A StrongARM latch with a **`65 ps`** clock-gated XOR metastability detector maps unresolved outputs deterministically to $\bot \to \text{Abhāva}$ under LCWA.

---

## 6. All-Optical D2NN Architecture (`TRL 3` + Executed ASM · Patent `a202607325`)

* **Quantum Exclusion of Interband TPA & Material Stack:** Three symmetric $\text{MgO:LiNbO}_ 3$ paraboloids ($f = z_ {\text{gap}} = 1.25\text{ mm}$, $\theta_ {\text{lens}} = 5.27^\circ$, $R_ {\text{lens}} = 115.3\ \mu\text{m}$, $\ge 64\text{ dB}$ geometric input isolation) couple through epitaxial **single-crystal strained $\text{AlN}$** ($\varepsilon_ {xx} \approx -0.45\%$, $E_ g^{\text{QP}}(358\text{ K}) \approx 6.170\text{ eV} > 2h\nu = 6.123\text{ eV}$ at $405\text{ nm}$, $\beta_ {\text{TPA, interband}} \approx 0.00\text{ cm/GW}$, $N_ {\text{ox}} < 5 \times 10^{17}\text{ cm}^{-3}$, negligible 3PA; explicitly noting excitonic/sub-bandgap defect caveats at $405\text{ nm}$ alongside an interband- and exciton-TPA-free **`450–532 nm`** spectral window). Stress-relieved $\text{MoS}_ 2$ micro-islands ($\le 10 \times 10\ \mu\text{m}^2$) encapsulated in $\text{hBN}$ prevent delamination.
* **Merging BIC, Acoustic Damping & Angular Dumping:** An 8-vortex momentum-space **Merging-BIC** with bidirectional non-diffractive pitch cutoff ($\Lambda_ {\max}$) enforces $Q \propto k_ \parallel^{-6}$, sustaining $Q \ge 2420$ across $\pm 6^\circ$; $\text{Ti/Pt}$ heaters provide $\pm 0.065\text{ nm}$ tuning; sapphire bulk coupling damps SAWs in $< 100\text{ ps}$. The spectrally/polarization-orthogonal *Abhāva* beam enters at `-6.84°`, clears the `5.27°` relay diaphragm, and dumps into a 20th-order `ABM` sink (`-71.4 dB` analytical).
* **4f-Confocal `VECSEL` Loop & Executed Wave Optics:** A wide-aperture `GaN/InGaN` VECSEL ($D \ge 2.5\text{ mm}$, $+11.2\text{ dB}$ small-signal gain, $\tau_ {\text{carrier}} \approx 120\text{ ps} < t_ {\text{pass}} = 196.5\text{ ps}$, `0.05 nm` ASE filter, `50 ps` adiabatic pulse preventing time-refraction spectral walk-off) preserves $> 10^5$ parallel modes across a `0.5 mm` field with $\operatorname{OSNR}_ 5 \approx 34.8\text{ dB}$, projecting **`959.3 ps` (`≈ 0.96 ns`)** end-to-end 5-step syllogism latency at **`0.6 pJ`** circulating signal energy per channel per pass (`120–150 nJ` shared SDM pump). Single-pass `PyTorch v2.14.1+cpu` ASM simulation ([`appendices/appendix_d_d2nn_asm.py`](../appendices/appendix_d_d2nn_asm.py), $2048 \times 2048$ grid) confirms **`CR = 22.61 dB`**, **`75.72 dB`** inside-aperture port isolation, **`ER = 28.35 dB`**, **`77.23 dB`** ABM dump, and **`Q_min = 2422.5`** (`Q_eff = 2490.7`).