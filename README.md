# hEDS research graph

How could different changes in tissue biology lead to similar experiences? This graph follows six genetic leads through three layers of physiology. Every complete pathway remains a hypothesis. No entry can diagnose hypermobile Ehlers-Danlos syndrome (hEDS), establish a genotype or select a treatment.

[Download the offline explorer](https://github.com/BRBCoffeeDebuff/hEDS-Research/raw/refs/heads/main/explorer.html) and open the saved file in a browser. Use **Symptoms** to trace an experience upstream, **Investigations** to follow a gene, or **Convergence** to compare routes. External publications need an internet connection.

## Symptom studies, tests and medication evidence

[Human study results](reports/human-evidence.md) · [Clinical questions, assessments and condition-specific treatment studies](reports/evaluation.md)

The evidence review records 110 observations from 31 human studies. Eighteen experiences have direct symptom data, 22 have related measurements only and three still lack a suitable result. Open **Symptoms** in the offline explorer to see the populations, original measures, numbers, source locations and limitations. Select a pathway to see which part a clinician can assess and where testing stops. Study counts can include several papers from an overlapping sample.

Eleven medication examples come from trials or guidelines for separately assessed conditions. None has been shown in the reviewed studies to correct a complete hEDS genetic pathway. The examples are discussion aids. They are not a prescribing guide or a comprehensive treatment list.

## Research index

| Question | Where to start |
| --- | --- |
| What did researchers actually identify? | [Genetic evidence register](reports/candidates.md) · KLK15 and 14 further candidates, including nine with no symptom pathway assigned |
| How could it affect tissue? | [KLK15](reports/KLK15.md) · [TNXB](reports/TNXB.md) · [MIA3](reports/MIA3.md) · [SLC39A13](reports/SLC39A13.md) · [CFDP1](reports/CFDP1.md) · [KCP](reports/KCP.md) |
| Which hypotheses share a process or only a symptom? | [Convergence and clinical distinctions](reports/convergence.md) |
| What might change over time or contradict the explanation? | [Timing and counterevidence for each route](reports/time.md) |
| What overlaps with published hEDS descriptions? | [All 43 experiences and the clinical comparison](reports/all-symptoms.md) |
| How is the graph built? | [Methods, evidence rules and queries](METHODS.md) · [Source records](data) · [Combined graph](graph.json) |

There are 159 routes. Of these, 68 stop before an experience can be proposed. The rest yield 96 possible links to 43 distinct experiences. The original clinical comparison and added studies together cover 19 directly, with 21 related and three unmatched. Tendon pain has a direct clinical reference but only related measurements in the study review. The original comparison is preserved for reproducibility. These counts describe this research collection. They do not measure likelihood, prevalence or the number of independent genetic discoveries.

For example, a joint giving way could reflect reduced restraint by a ligament. Collagen modification, export and organization are different candidate routes to that process. Examining joint movement may help localize the functional problem. It cannot tell a clinician which protein is responsible. [Compare the routes](reports/convergence.md#how-a-joint-resists-a-sudden-load).

## Rebuild

Run `python3 build.py` and `python3 test_atlas.py` from the repository root with Python 3.10 or newer. The build produces the two JSON exports, reports, the offline explorer and SQL for a fresh database. The tests require no internet connection. The original KLK15 tables, reference records and detailed reports remain available below.

## Original KLK15 G226D investigation

**What changes in a tissue, how could that influence another system, and what might a person experience?** This first three-layer graph follows one candidate allele, KLK15 p.Gly226Asp. The human evidence includes segregation in two families. No complete human chain from the allele to a specific symptom has been demonstrated.

[Download the interactive graph](https://github.com/BRBCoffeeDebuff/hEDS-Research/raw/refs/heads/main/explorer.html) and open the saved HTML file in a browser. It works offline apart from source links. Choose **Original KLK15 explorer** to start with the blood–brain barrier, expand **Branch map**, or select **Symptoms** to trace an experience back to its possible mechanisms. The **Evidence** tab includes findings that could not support further inference.

### Read the KLK15 research

| Question | Material |
| --- | --- |
| What did the original authors measure? | [Study observations, interactions and serum signals](reports/evidence.md) · [Interpretation and methods](METHODS.md) |
| What are the local functions? | [Layer 1 · 34 roles](reports/layer-1.md) |
| What do those functions regulate? | [Layer 2 · 50 activities](reports/layer-2.md) |
| What changes further downstream? | [Layer 3 · 120 outcomes](reports/layer-3.md) · [27 system and tissue groupings](reports/systems.md) |
| How do the mechanisms connect? | [Complete paths](reports/cascades.md) · [Feedback, convergence and competing mechanisms](reports/connections.md) |
| Which experiences overlap with hEDS? | [37 possible symptoms and visible signs](reports/symptoms.md) · [hEDS comparison](reports/clinical.md) |
| What remains uncertain? | [Stopping points and next research questions](reports/gaps.md) · [Source register](reports/sources.md) |

### Walk through the blood–brain barrier example

**Starting observation.** In mice bearing the corresponding Klk15 G224D/+ variant, LOX partitioned differently between tail extract fractions. [Figure 5C](https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/#fig5) plots a higher ratio in mutants, while the Results text says lower. Neither direction would by itself give the amount of active enzyme beside a brain capillary.

1. **Local role of LOX.** Processing releases an active copper-dependent enzyme. It oxidizes selected lysines and creates reactive aldehydes. These help link collagen and elastin molecules. The enzyme also acts on surface proteins in some cell models. The first assumption is that G226D changes local effective activity at a relevant substrate. [LOX biochemistry](https://pubmed.ncbi.nlm.nih.gov/31488698/)
2. **PDGF responsiveness.** Binding of PDGF-BB brings receptor chains together. The activated receptors phosphorylate tyrosines that recruit signaling proteins. Experiments in vascular smooth muscle and fibroblasts link LOX activity to receptor binding and persistence of AKT and ERK signals. Weaker cellular responsiveness is possible without a fall in ligand concentration. Transferring this effect to brain pericytes is untested. [Receptor experiments, including Fig 9](https://pmc.ncbi.nlm.nih.gov/articles/PMC2527118/) · [PDGF signaling](https://pmc.ncbi.nlm.nih.gov/articles/PMC3721287/)
3. **Barrier behavior and consequences.** Endothelial PDGF-B helps maintain pericytes. If support falls sufficiently, some vessels may move more protein through endothelial vesicles. In other regions, disturbed junctions could also permit movement between cells. The cargo matters. Albumin can alter potassium buffering by astrocytes in injured cortex. Fibrinogen can stimulate microglia to eliminate synaptic spines in a different mouse disease model. A memory complaint is a distant projection requiring several unverified transfers. [Maintenance](https://pubmed.ncbi.nlm.nih.gov/34689641/) · [Vesicles](https://pubmed.ncbi.nlm.nih.gov/20944627/) · [Junctions](https://pmc.ncbi.nlm.nih.gov/articles/PMC10858745/) · [Albumin](https://pubmed.ncbi.nlm.nih.gov/17121744/) · [Fibrinogen](https://pubmed.ncbi.nlm.nih.gov/30737131/)

The [perfusion route](reports/cascades.md#oxygen) is separate. An [hEDS referral cohort](https://pubmed.ncbi.nlm.nih.gov/40843452/) linked an upright reduction in cerebral blood flow velocity with dizziness. It did not establish barrier leakage, a pericyte defect or a KLK15 mechanism. A report of brain fog cannot distinguish these alternatives.

### KLK15 scope and reuse

The graph is a curated research hypothesis set. The starting inventory includes all 23 interaction hits from Figure 3A and all 11 reported serum differences from Figure S8. Eight screen hits stop at a compartment or evidence gap. The other two context-only records describe family segregation and tissue expression. The downstream literature is open-ended. The counts describe this release, without implying exhaustive coverage of physiology or independent replication.

Run `python3 build.py` with Python 3.10 or newer. The source records under [data](data) generate [graph.json](graph.json), the standalone explorer, the reports and [rebuild.sql](rebuild.sql). The SQL loads a **fresh** PostgreSQL schema. Run `psql -v ON_ERROR_STOP=1 -f rebuild.sql` and then `psql -v ON_ERROR_STOP=1 -1 -f checks.sql` against the desired database. The rebuild will fail safely on existing tables. [Methods and query examples](METHODS.md) explain the graph and quality checks.

This material supports research discussions. The presence of G226D or an overlapping symptom cannot diagnose hEDS or predict an individual’s health.
