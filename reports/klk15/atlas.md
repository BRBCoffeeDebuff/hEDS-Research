# Five-step paths for all 49 KLK variants

[Study interpretation](README.md) · [Variant table](variants.tsv) · [Rebuild the graph](graph.sql)

Every row is a **hypothesis**. Step 1 gives a sequence annotation or a mouse observation. Steps 2–5 describe possible changes if the previous step matters. Each could be neutral, reversed or tissue dependent. Shared endpoints generate alternative routes, so row counts carry no statistical weight. The references give pathway context, not evidence for a particular allele's effect. The five other KLK15 alleles have no demonstrated effect on LOX binding.

## Mouse observations as starting points

Variant | 1 | 2 | 3 | 4 | 5 | Context
---|---|---|---|---|---|---
KLK15 c.677G>A | CXCL10 lower | Chemotactic signaling | Altered leukocyte recruitment | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | EGF lower | Growth or metabolic signaling | Altered tissue cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | FGF21 lower | Growth or metabolic signaling | Altered tissue cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | G-CSF lower | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | GM-CSF lower | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | IL-2 undetected | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | IL-27 p28 lower | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | IL-4 lower | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | IL-5 lower | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | IL-6 lower | Immune cell signaling | Altered immune cell responses | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | LOX partition shift | Altered tendon LOX availability | Altered collagen cross-linking | Smaller Achilles fibrils | Lower toe modulus | P Methods, P Fig 5A–C, P Discussion
KLK15 c.677G>A | LOX partition shift | Altered valve matrix maturation | Myxomatous valves | Impaired leaflet support | Mitral valve prolapse | P Methods, P Fig 5A–C, P Discussion
KLK15 c.677G>A | Lower toe modulus | Altered load sharing | Local strain concentration | Repeated microdamage | Tendon injury susceptibility | P Methods, P Fig 4E, P Fig 4 and Discussion
KLK15 c.677G>A | MIP3α lower | Chemotactic signaling | Altered leukocyte recruitment | Altered repair environment | Changed matrix remodeling | P Methods, P Fig S8, P Discussion
KLK15 c.677G>A | More insoluble KLK15 | LOX partition shift | Altered tendon LOX availability | Altered collagen cross-linking | Smaller Achilles fibrils | P Methods, P Fig 5D–F, P Discussion
KLK15 c.677G>A | More insoluble KLK15 | LOX partition shift | Altered valve matrix maturation | Myxomatous valves | Impaired leaflet support | P Methods, P Fig 5D–F, P Discussion
KLK15 c.677G>A | Smaller Achilles fibrils | Lower toe modulus | Altered load sharing | Local strain concentration | Repeated microdamage | P Methods, P Fig 4G, P Discussion, P Fig 4 and Discussion

## Sequence annotations as starting points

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
KLK15 c.52G>A | KLK15 p.Asp18Asn | KLK15 extracellular availability | KLK15 association with LOX | LOX partitioning in matrix | Collagen cross-link formation | P Fig 3
KLK15 c.98A>G | KLK15 p.Gln33Arg | KLK15 extracellular availability | KLK15 association with LOX | LOX partitioning in matrix | Collagen cross-link formation | P Fig 3
KLK15 c.198-5C>T | KLK15 Splice Region | KLK15 extracellular availability | KLK15 association with LOX | LOX partitioning in matrix | Collagen cross-link formation | P Fig 3
KLK15 c.266C>T | KLK15 p.Thr89Met | KLK15 extracellular availability | KLK15 association with LOX | LOX partitioning in matrix | Collagen cross-link formation | P Fig 3
KLK15 c.466delA | KLK15 p.Ser156fs | KLK15 extracellular availability | KLK15 association with LOX | LOX partitioning in matrix | Collagen cross-link formation | P Fig 3

## Sources

- [P · Gensemer et al. iScience 2025, 113343](https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/)
- [S1 · Supplement Table S1 and Fig S8](https://pmc.ncbi.nlm.nih.gov/articles/instance/12424230/bin/mmc1.pdf)
- [R · KLK specificity and candidate substrates table](https://pmc.ncbi.nlm.nih.gov/articles/PMC5543873/)
- [E · KLK10 endothelial inflammation](https://pubmed.ncbi.nlm.nih.gov/35014606/)
- [A · KLK activation profiles](https://pubmed.ncbi.nlm.nih.gov/17823117/)
- [F · KLK12 fibronectin remodeling](https://pubmed.ncbi.nlm.nih.gov/29679011/)
