# Where the KLK15 evidence leads

**[Read the requested June 2024 Research Square v1 report and five-step atlas](preprint.md)**. The analysis below covers the later journal publication.

[Five-step atlas](atlas.md) · [All 49 variants](variants.tsv) · [Postgres graph](graph.sql)

The strongest lead is **KLK15 c.677G>A (p.Gly226Asp, rs113529853)**. Gensemer and colleagues found that it tracked with hEDS in two families. Mice carrying the equivalent substitution had smaller Achilles collagen fibrils and more compliant tendons at low strain. The missing link is whether altered distribution of lysyl oxidase (LOX) actually changes collagen cross-linking in those tendons.

The analysis uses the peer-reviewed [iScience paper](https://doi.org/10.1016/j.isci.2025.113343) identified from the repository's KLK15 description. Table S1 yields 49 distinct variants in 14 KLK genes, 79 alleles and, according to the article, 67 carriers among 200 retained participants. Figure 1D refers to 198 individuals. We use the Table S1 cohort and preserve reported allele counts. The reported KLK15 burden comparison against gnomAD (p = 5.5 × 10⁻⁵) combines six variants. It cannot assign risk to any one of them.

## What the experiments resolve

| Finding | Interpretation and limit |
|---|---|
| KLK15 interacted with fibronectin and LOX in binding assays (Fig 3). | This places KLK15 near proteins involved in matrix assembly. The assays establish neither cleavage nor a variant-specific change in binding. |
| Tail tissue showed more insoluble KLK15 and altered LOX distribution (Fig 5, 5 mutant and 3 control mice). | The Results describe a lower soluble-to-insoluble LOX ratio while the Discussion describes depletion of insoluble LOX. The graph leaves the direction open. Tail fractions cannot establish tendon enzyme activity. |
| Achilles fibrils averaged 84 versus 101 nm (Fig 4G). Toe modulus fell and transition strain and displacement rose (Fig 4A–E). | The modulus measures stiffness early in loading. Fibrils came from 6 mutant and 5 control animals, with thousands of measurements nested within them. Mechanical testing used 8 versus 9 mice. These findings do not measure human rupture risk. |
| Mitral prolapse occurred in 5/6 versus 0/5 mice. Valve degeneration occurred in 3/4 versus 0/4 (Fig 4I–J). | Overall cardiac function showed no detected difference. Small samples and separate assays limit conclusions about how one finding leads to another. |
| Eleven serum signals were lower in the mutant group, including undetectable IL-2 (Fig S8, 9 versus 7 mice). | The panel screened 111 analytes. The methods report no multiple-comparison correction. Treat this as exploratory. A serum measurement cannot establish the timing or direction of a tissue response. |

## Reading a five-step path

For the human G226D allele, the graph maps to the heterozygous mouse G224D model without counting the species mapping as an effect.

1. **Measured** — LOX distribution differs in mouse tail fractions.
2. **Proposed** — A similar change affects LOX availability in Achilles tendon.
3. **Proposed** — Collagen cross-link formation changes.
4. **Measured endpoint, proposed link** — Fibrils are narrower. The study did not establish that cross-linking explains this.
5. **Measured endpoint, proposed link** — Early stiffness is lower. Other features of the matrix could also explain it.

The same outcome can occur at several depths. A direct genotype comparison and a proposed intermediate mechanism answer different questions. Immune changes could precede matrix changes, follow them, or occur independently.

## What would distinguish the explanations

- **Matrix pathway** — Compare local LOX activity and mature collagen cross-links with fibril size and mechanics in the same tissue. Preserved cross-linking would weaken the proposed route.
- **Valve pathway** — Determine whether leaflet matrix changes precede prolapse. A tail measurement alone gives little information about leaflet support.
- **Immune pathway** — Replicate the panel with multiplicity control and longitudinal sampling. Compare circulating changes with local tissue findings before inferring a repair mechanism.
- **Other variants** — Establish transcript and protein consequences first, particularly for splice, stop and frameshift annotations. For missense changes, normal secretion and substrate activity would weaken many proposed paths. Independent carrier cohorts are needed to assess clinical relevance.

The study provides no validated diagnostic test, penetrance estimate or treatment recommendation. A negative KLK15 result does not exclude hEDS.

## Querying the graph

In database `heds`, schema `kg`, 184 nodes and 187 edges yield 342 paths of one to five steps. All 76 fifth-order paths contain hypotheses. The 48 other variants enter through Table S1 annotations and use gene-level context only. Different genes can share endpoints such as fibronectin cleavage. The atlas includes all resulting combinations. No path probability or ranking is implied.

```sql
-- Direct observations, family association and binding evidence
SELECT src, dst, evidence, context, source, note FROM kg.edges
WHERE evidence IN ('measurement','association','interaction');

-- Follow the model from the recurrent allele
SELECT depth, trail, evidence, sources FROM kg.paths
WHERE variant = 'KLK15 c.677G>A' AND depth = 5 ORDER BY trail;

-- Check coverage and uncertainty
SELECT depth, count(DISTINCT variant), count(*),
       count(*) FILTER (WHERE hypothetical) AS with_hypothesis
FROM kg.paths GROUP BY depth ORDER BY depth;
```

The SQL snapshot creates a fresh kg schema in an empty Postgres database. The variant table preserves published hg19 positions, transcript versions, gnomAD v2.1.1 exome frequencies and CADD v1.7. Missing values are null. Prediction labels use underscores. These are paper annotations without independent clinical reclassification.

## Sources

- [P · Gensemer et al. iScience 2025, 113343](https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/)
- [S1 · Supplement Table S1 and Fig S8](https://pmc.ncbi.nlm.nih.gov/articles/instance/12424230/bin/mmc1.pdf)
- [R · KLK specificity and candidate substrates table](https://pmc.ncbi.nlm.nih.gov/articles/PMC5543873/)
- [E · KLK10 endothelial inflammation](https://pubmed.ncbi.nlm.nih.gov/35014606/)
- [A · KLK activation profiles](https://pubmed.ncbi.nlm.nih.gov/17823117/)
- [F · KLK12 fibronectin remodeling](https://pubmed.ncbi.nlm.nih.gov/29679011/)

Variant facts extracted from Table S1 of Gensemer et al. (2025), [article license CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/). Whitespace and field labels were normalized. All proposed paths are interpretive additions.
