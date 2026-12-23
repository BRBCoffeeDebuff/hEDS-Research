# KLK variants in the June 2024 preprint

[Research Square v1](https://www.researchsquare.com/article/rs-4547888/v1) · [Figure S4](https://assets-eu.researchsquare.com/files/rs-4547888/v1/e36a4b7a8896499c620a8f36.jpg) · [Reproduce in Postgres](preprint.sql) · [Journal analysis](README.md)

**The clearest result in v1 is that the mouse equivalent of familial KLK15 p.Gly226Asp changes tendon structure and mechanics.** The authors observed smaller Achilles fibrils (84 versus 101 nm), greater transition displacement and strain, and lower early stiffness. They did not establish which change came first. One possible sequence runs from smaller fibrils through reduced stiffness to altered load sharing, local strain concentration and repeated microdamage. Only the first two features were measured. The study cannot quantify human injury risk.

## How the versions differ

| Evidence | Research Square v1 | iScience 2025 |
|---|---|---|
| Cohort | 197 unrelated participants, 65 carriers. The paper prints 32.8%, while 65/197 rounds to 33.0%. | 200 retained, 67 carriers (33.5%) |
| Variant accounting | 48 cohort variants plus familial G226D marked N/A in S4. The text reports 76 occurrences. Numeric S4 counts sum to 77. | The same 49 identities in S1, with 2 alleles recorded for G226D and 79 total. |
| Association | Authors report nominal enrichment in 11/15 genes and a cluster test p = 2.28 × 10⁻¹⁴. | The KLK15 burden result concerns six variants. These tests address different questions. |
| Mechanism | Mouse tendon and valve phenotypes in Fig 2. | Adds binding, tail protein partition and serum cytokine evidence. These later results are excluded from the v1 graph. |

These are versions of the same research project. Counting them as independent replication would overstate the evidence. The three other family screening candidates (POTEJ V1002M and FRG2C D9N and L210M) failed the segregation criterion and are excluded from the KLK pathways.

## Interpreting the cardiac results

The main text describes valve dysfunction in 5/6 mutant mice and prolapse in 4/5 of those affected. Figure 2I's legend gives 5/6 with prolapse. Both accounts are retained. Histology showed degeneration in 3/4 mutant versus 0/4 control mice. The proposed progression to regurgitation below is an inference. The aortic diameter comparison (Fig 2K, p = 0.0532) remains inconclusive and has no downstream edges.

## Five-step atlas

The v1 schema has 275 paths across depths 1–5, including 62 fifth-order paths. Every path beyond step 1 includes an untested link. Order denotes distance along one proposed route. It does not establish timing. A neutral allele could end a route immediately. Gene-level substrate references supply context only. No human clinical outcome is predicted.

### Familial G226D mapped to the G224D/+ mouse

Step 1 is measured in mice. The species mapping counts as zero steps. Each subsequent arrow is hypothetical, even when both endpoints were measured.

Variant | 1 | 2 | 3 | 4 | 5 | Context
---|---|---|---|---|---|---
KLK15 c.677G>A | Lower toe modulus | Altered load sharing | Local strain concentration | Repeated microdamage | Tendon injury susceptibility | V Fig 2E, V Fig 2 and Discussion
KLK15 c.677G>A | Myxomatous valves | Impaired leaflet support | Mitral valve prolapse | Incomplete leaflet closure | Mitral regurgitation | V Fig 2J, V Fig 2
KLK15 c.677G>A | Smaller Achilles fibrils | Lower toe modulus | Altered load sharing | Local strain concentration | Repeated microdamage | V Fig 2G, V Fig 2E–H, V Fig 2 and Discussion

### Cohort variants in Figure S4

Step 1 is a sequence annotation. Steps 2–5 are possible changes of unknown direction. Shared substrates permit multiple candidate routes.

Variant | 1 | 2 | 3 | 4 | 5 | Context
---|---|---|---|---|---|---
KLK1 c.59dupC | KLK1 p.Ile21fs | KLK1 effective protease activity | LMW kininogen cleavage | Local kinin availability | Kinin receptor signaling | R
KLK1 c.755A>T | KLK1 p.Lys252Met | KLK1 effective protease activity | LMW kininogen cleavage | Local kinin availability | Kinin receptor signaling | R
KLK2 c.277A>C | KLK2 p.Ser93Arg | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK2 c.277A>C | KLK2 p.Ser93Arg | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK2 c.419G>A | KLK2 p.Gly140Asp | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK2 c.419G>A | KLK2 p.Gly140Asp | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK2 c.667+1G>T | KLK2 Splice Donor | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK2 c.667+1G>T | KLK2 Splice Donor | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK2 c.764A>C | KLK2 p.Asp255Ala | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK2 c.764A>C | KLK2 p.Asp255Ala | KLK2 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK3 c.116A>T | KLK3 p.Gln39Leu | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK3 c.116A>T | KLK3 p.Gln39Leu | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK3 c.373C>T | KLK3 p.Arg125Cys | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK3 c.373C>T | KLK3 p.Arg125Cys | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK3 c.391G>A | KLK3 p.Glu131Lys | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK3 c.391G>A | KLK3 p.Glu131Lys | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK3 c.601C>T | KLK3 p.Arg201Cys | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK3 c.601C>T | KLK3 p.Arg201Cys | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK3 c.629C>G | KLK3 p.Ser210Trp | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | R, R + F, F
KLK3 c.629C>G | KLK3 p.Ser210Trp | KLK3 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | R, R + F
KLK4 c.476G>A | KLK4 p.Gly159Asp | KLK4 effective protease activity | Pro-urokinase processing | Local urokinase activity | Plasmin generation | R
KLK4 c.697G>A | KLK4 p.Val233Met | KLK4 effective protease activity | Pro-urokinase processing | Local urokinase activity | Plasmin generation | R
KLK5 c.163G>A | KLK5 p.Gly55Arg | KLK5 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK5 c.514A>G | KLK5 p.Ile172Val | KLK5 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK5 c.571G>C | KLK5 p.Gly191Arg | KLK5 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK5 c.664C>T | KLK5 p.Pro222Ser | KLK5 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK6 c.32T>C | KLK6 p.Ile11Thr | KLK6 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK6 c.701C>T | KLK6 p.Thr234Met | KLK6 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK7 c.109G>A | KLK7 p.Ala37Thr | KLK7 effective protease activity | Corneodesmosin cleavage | Corneocyte cohesion | Epidermal shedding | R
KLK7 c.172G>A | KLK7 p.Val58Ile | KLK7 effective protease activity | Corneodesmosin cleavage | Corneocyte cohesion | Epidermal shedding | R
KLK7 c.287C>T | KLK7 p.Ser96Leu | KLK7 effective protease activity | Corneodesmosin cleavage | Corneocyte cohesion | Epidermal shedding | R
KLK7 c.458C>T | KLK7 p.Thr153Met | KLK7 effective protease activity | Corneodesmosin cleavage | Corneocyte cohesion | Epidermal shedding | R
KLK8 c.122G>T | KLK8 p.Cys41Phe | KLK8 effective protease activity | Type IV collagen cleavage | Basement membrane integrity | Cell anchorage | R
KLK10 c.328C>T | KLK10 p.Arg110Cys | KLK10 extracellular function | Endothelial inflammatory signaling | Adhesion molecule expression | Monocyte adhesion | E
KLK10 c.538C>T | KLK10 p.Arg180Trp | KLK10 extracellular function | Endothelial inflammatory signaling | Adhesion molecule expression | Monocyte adhesion | E
KLK10 c.590G>C | KLK10 p.Ser197Thr | KLK10 extracellular function | Endothelial inflammatory signaling | Adhesion molecule expression | Monocyte adhesion | E
KLK10 c.637A>G | KLK10 p.Met213Val | KLK10 extracellular function | Endothelial inflammatory signaling | Adhesion molecule expression | Monocyte adhesion | E
KLK11 c.475C>G | KLK11 p.His159Asp | KLK11 effective protease activity | Pro-KLK14 processing | Active KLK14 availability | KLK14 substrate turnover | A
KLK12 c.42G>A | KLK12 p.Trp14* | KLK12 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | F, R + F
KLK12 c.42G>A | KLK12 p.Trp14* | KLK12 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | F, R + F, R
KLK12 c.259C>T | KLK12 p.Arg87Trp | KLK12 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Endothelial migration | F, R + F
KLK12 c.259C>T | KLK12 p.Arg87Trp | KLK12 effective protease activity | Fibronectin cleavage | Fibronectin scaffold continuity | Matrix-dependent cell adhesion | F, R + F, R
KLK13 c.52+1G>A | KLK13 Splice Donor | KLK13 effective protease activity | Plasminogen processing | Local plasmin activity | Fibrin turnover | R
KLK13 c.289+1G>C | KLK13 Splice Donor/Missense | KLK13 effective protease activity | Plasminogen processing | Local plasmin activity | Fibrin turnover | R
KLK13 c.416A>C | KLK13 p.Tyr139Ser | KLK13 effective protease activity | Plasminogen processing | Local plasmin activity | Fibrin turnover | R
KLK13 c.646-5C>G | KLK13 Splice Region | KLK13 effective protease activity | Plasminogen processing | Local plasmin activity | Fibrin turnover | R
KLK13 c.715T>C | KLK13 p.Cys239Arg | KLK13 effective protease activity | Plasminogen processing | Local plasmin activity | Fibrin turnover | R
KLK13 c.827C>T | KLK13 p.Pro276Leu | KLK13 effective protease activity | Plasminogen processing | Local plasmin activity | Fibrin turnover | R
KLK14 c.77T>C | KLK14 p.Ile26Thr | KLK14 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK14 c.277C>T | KLK14 p.Arg93Cys | KLK14 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK14 c.364C>T | KLK14 p.Arg122Trp | KLK14 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK14 c.577C>T | KLK14 p.Pro193Ser | KLK14 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK14 c.608A>G | KLK14 p.Asp203Gly | KLK14 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK14 c.670C>T | KLK14 p.Arg224Cys | KLK14 effective protease activity | Type I collagen cleavage | Interstitial collagen turnover | Matrix load transfer | R
KLK15 c.52G>A | KLK15 p.Asp18Asn | KLK15 extracellular availability | Local KLK15 substrate processing | Extracellular protein turnover | Matrix organization | V Discussion
KLK15 c.98A>G | KLK15 p.Gln33Arg | KLK15 extracellular availability | Local KLK15 substrate processing | Extracellular protein turnover | Matrix organization | V Discussion
KLK15 c.198-5C>T | KLK15 Splice Region | KLK15 extracellular availability | Local KLK15 substrate processing | Extracellular protein turnover | Matrix organization | V Discussion
KLK15 c.266C>T | KLK15 p.Thr89Met | KLK15 extracellular availability | Local KLK15 substrate processing | Extracellular protein turnover | Matrix organization | V Discussion
KLK15 c.466delA | KLK15 p.Ser156fs | KLK15 extracellular availability | Local KLK15 substrate processing | Extracellular protein turnover | Matrix organization | V Discussion

## Query and references

Run [graph.sql](graph.sql) then [preprint.sql](preprint.sql) in a fresh database. Both schemas already exist in Neon database `heds`. The v1 view reuses matched variant identities and counts, with the family count explicitly missing. Use S4 for preprint-specific scores and transcripts.

```sql
SELECT depth, trail, evidence, sources FROM v1.paths
WHERE variant = 'KLK15 c.677G>A' ORDER BY depth, trail;
SELECT * FROM v1.edges WHERE evidence = 'measurement';
```

V denotes the linked preprint. References to V identify the starting observations or discussion motivating a hypothesis. They do not imply that the authors demonstrated each downstream step.

- [R · KLK specificity and candidate substrates table](https://pmc.ncbi.nlm.nih.gov/articles/PMC5543873/)
- [E · KLK10 endothelial inflammation](https://pubmed.ncbi.nlm.nih.gov/35014606/)
- [A · KLK activation profiles](https://pubmed.ncbi.nlm.nih.gov/17823117/)
- [F · KLK12 fibronectin remodeling](https://pubmed.ncbi.nlm.nih.gov/29679011/)
