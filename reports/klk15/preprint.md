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

These are versions of the same research project. Counting them as independent replication would overstate the evidence.

## Interpreting the cardiac results

The main text describes valve dysfunction in 5/6 mutant mice and prolapse in 4/5 of those affected. Figure 2I's legend gives 5/6 with prolapse. Both accounts are retained. Histology showed degeneration in 3/4 mutant versus 0/4 control mice. The proposed progression to regurgitation below is an inference. The aortic diameter comparison (Fig 2K, p = 0.0532) remains inconclusive and has no downstream edges.

## Variant-specific paths

The [physiology report](../physiology/README.md) explains causal alternatives and evidence limits. The preprint graph below retains 49 annotations, family segregation, measured phenotypes and only hypotheses rooted in the familial mouse model. Its 72 paths include the 49 sequence annotations. The three paths at depth five all depend on untested steps. The other 48 variants have no downstream path assigned.

### Familial G226D mapped to the G224D/+ mouse

Step 1 is measured in mice. The species mapping counts as zero steps. Each subsequent arrow is hypothetical, even when both endpoints were measured.

Variant | 1 | 2 | 3 | 4 | 5 | Context
---|---|---|---|---|---|---
KLK15 c.677G>A | Lower toe modulus | Altered load sharing | Local strain concentration | Repeated microdamage | Tendon injury susceptibility | V Fig 2E, V Fig 2 and Discussion
KLK15 c.677G>A | Myxomatous valves | Impaired leaflet support | Mitral valve prolapse | Incomplete leaflet closure | Mitral regurgitation | V Fig 2J, V Fig 2
KLK15 c.677G>A | Smaller Achilles fibrils | Lower toe modulus | Altered load sharing | Local strain concentration | Repeated microdamage | V Fig 2G, V Fig 2E–H, V Fig 2 and Discussion

## Query and references

Run [graph.sql](graph.sql) then [preprint.sql](preprint.sql) in a fresh database. Both schemas already exist in Neon database `heds`. The v1 view reuses matched variant identities and counts, with the family count explicitly missing. Use S4 for preprint-specific scores and transcripts.

```sql
SELECT depth, trail, evidence, sources FROM v1.paths
WHERE variant = 'KLK15 c.677G>A' ORDER BY depth, trail;
SELECT * FROM v1.study_edges WHERE evidence = 'measurement';
```

V denotes the linked preprint. References to V identify the starting observations or discussion motivating a hypothesis. They do not imply that the authors demonstrated each downstream step.
