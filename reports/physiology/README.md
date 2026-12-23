# From a KLK variant to a possible symptom

[Read the four G226D routes](routes.md) · [Look up a variant](variants.md) · [Download the interactive explorer](https://github.com/BRBCoffeeDebuff/hEDS-Research/raw/refs/heads/main/reports/physiology/explorer.html) · [SQL](physiology.sql)

**What could make walking hurt?** In the [2024 preprint](https://www.researchsquare.com/article/rs-4547888/v1), mice carrying the equivalent of human **KLK15 p.Gly226Asp** had Achilles tendons that stretched more easily early in loading. The authors did not measure pain signaling. The chain below asks what else would have to happen for that difference to be felt.

| Order | Proposed effect | Evidence and missing link |
|---|---|---|
| 1 | The tendon resists stretch less at low load. | [Mouse measurements, Fig 2](https://www.researchsquare.com/article/rs-4547888/v1). The biochemical reason remains open. |
| 2 | Repeated loading stretches local cells more. | A mechanical hypothesis. Fibers could redistribute the extra stretch instead. |
| 3 | Cells increase RNA for enzymes that make glutamate. | [Stretch experiment](https://pubmed.ncbi.nlm.nih.gov/28545490/) in cells from a different human tendon. |
| 4 | More glutamate reaches sensory nerve endings. | This requires release to exceed clearance. [Four painful Achilles tendons](https://pubmed.ncbi.nlm.nih.gov/10639657/) had more extracellular glutamate than five control tendons. Cause and effect are unresolved. |
| 5 | Nerves send stronger pain signals. | [Human Achilles nerves have glutamate receptors](https://pubmed.ncbi.nlm.nih.gov/11354854/). [Experimental exposure](https://pubmed.ncbi.nlm.nih.gov/19139865/) caused pain in another tendon. Natural exposure may be insufficient. |

**Possible experience** — Pain at the back of the ankle when pushing off. No study here established this sequence in a person carrying G226D. An early finding of normal local cell strain under comparable loads would weaken this particular explanation.

## Trace an experience backward

| Experience | What would need to happen | Key uncertainty |
|---|---|---|
| [Calves tire during a walk](routes.md#effort) | Calf muscles compensate for extra tendon stretch by recruiting more muscle fibers, raising the energy cost of each step. | Greater compliance can sometimes improve efficiency. |
| [Breathlessness on exertion](routes.md#valve) | Prolapsing valve leaflets fail to seal, a substantial leak raises left atrial pressure and that pressure reaches the lungs. | Prolapse can occur with an effective seal. A significant leak is essential to this explanation. |

A route can also stop before any symptom. The later [journal paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/) measured protein distribution in mouse tail tissue. It did not measure active lysyl oxidase in tendon. The [matrix hypothesis](routes.md#matrix) shows the missing steps. The journal report and preprint share a research project and are not independent replications.


## How to read the graph

Each numbered step is a proposed change in tissue function or signaling. The variant, species mapping, feedback and final symptom sit outside that count. A direct comparison between mutant and control mice can establish a difference without explaining how it arose.

All [49 variants in Figure S4](variants.md) are indexed. The authors reported that G226D tracked with hEDS in two families. They tested the equivalent G224D substitution in mice. The other 48 variants were observed in the cohort, and each stops at its sequence annotation. A gene-level association cannot identify which allele changes tissue function.

All four routes start from G226D model observations. Three start from findings in the preprint and the matrix route starts with a later measurement. They contain 20 numbered effects across routes, three possible symptom endpoints and one proposed valve feedback loop. Repeated effects are shared observations, not independent confirmations. No complete chain is established in people carrying the variant.

## Use the data

Open the downloaded HTML file locally. It works offline except for source links. Search for a symptom or choose a variant. The explorer shows what could interrupt a pathway and identifies experimental settings at each step.

In the Neon `heds` database, use the `physiology` schema. To reproduce it in a fresh database, run [graph.sql](../klk15/graph.sql), [preprint.sql](../klk15/preprint.sql) and then [physiology.sql](physiology.sql). The preprint schema is used for cross-checking.

```sql
-- Work backward from an experience, keeping incompatible routes separate
SELECT o.possible_outcome, c.scope, c.variant_id, c.route, c.effect_order,
       c.src, c.dst, c.mechanism, c.evidence, c.citations
FROM physiology.outcomes o JOIN physiology.cascades c USING (route)
WHERE o.possible_outcome ILIKE '%ankle%'
ORDER BY c.route, c.position DESC;

-- Check which alleles have a corresponding model
SELECT * FROM physiology.variant_review WHERE gene = 'KLK15';
SELECT * FROM physiology.feedback_edges;
SELECT * FROM physiology.sources ORDER BY code;
```

Keep the route identifier when traversing the graph. An identical endpoint can occur in different tissues, species or experiments. Joining all paths at a shared label can manufacture a causal sequence.
