# From a KLK variant to a possible symptom

[Read the 21 routes](routes.md) · [Look up a variant](variants.md) · [Download the interactive explorer](https://github.com/BRBCoffeeDebuff/hEDS-Research/raw/refs/heads/main/reports/physiology/explorer.html) · [SQL](physiology.sql)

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
| [Itching](routes.md#itch) | If skin KLK5 is overactive, receptor signaling can induce TSLP release and excite itch-sensitive nerves. Scratching may injure the skin and induce more TSLP. | The S4 variants have no established direction of effect. This is a conditional example of feedback. |
| [Full after a few bites](routes.md#accommodation) | The upper stomach relaxes too little, leaving less space at low pressure. A small meal can feel large. | This can occur with normal emptying. No causal link to a KLK variant was found. |

A route can also stop before any symptom. The later [journal paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/) measured protein distribution in mouse tail tissue. It did not measure active lysyl oxidase in tendon. The [matrix hypothesis](routes.md#matrix) shows the missing steps. The journal report and preprint share a research project and are not independent replications.

## The bile example has two separate signals

- [Compensation](routes.md#bile) — If fewer bile acids enter ileal cells, FXR activation and FGF19 release can fall. This removes some inhibition of the liver enzyme CYP7A1, allowing synthesis to rise if the liver can respond. Restored bile acid return then restrains production again.
- [Fullness after eating](routes.md#fullness) — Exposure to certain bile acids can stimulate GLP-1. Higher GLP-1 can slow stomach emptying in experiments. Reduced production alone does not establish higher GLP-1. [Less interest in the next meal](routes.md#appetite) is a separate sensation from [getting full during a meal](routes.md#accommodation).

These four digestive routes illustrate physiology. Neither KLK paper demonstrates an allele-to-bile-to-GLP-1 chain. [A motility study](https://pubmed.ncbi.nlm.nih.gov/39745483/) found similar delayed emptying rates in symptomatic patients with and without HSD/hEDS.

## How to read the graph

The earlier [v1 atlas](../klk15/preprint.md) counted graph edges, including sequence annotations. Here an order is a **change in function, signaling or tissue behavior**. The initiating variant, mouse mapping, hypothetical starting condition and final experience receive no effect number. Feedback is recorded separately. A measured outcome may sit downstream of a hypothetical link. A citation can support a premise without proving the arrow.

| Starting point | Routes | How to interpret them |
|---|---:|---|
| Specific mouse model | 4 | Three start from preprint measurements. One starts from the later journal paper. Each requires further assumptions. |
| Conditional gene activity | 13 | Each starts by assuming an increase or decrease in a particular tissue. These are examples of gene function across other settings. No S4 allele is assigned that change. |
| Digestive comparison | 4 | Independent physiology with no KLK link. |

All [49 Figure S4 entries](variants.md) are accounted for. Only G226D had a matching mouse model. None has an established end-to-end human symptom mechanism here. An undetermined effect can be neutral or opposite to the example. The atlas is a targeted literature synthesis, not a systematic review or a diagnostic tool. The 100 transitions are route occurrences, including shared steps. Four return paths describe possible feedback. Counts do not measure risk or confidence.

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

-- Check which links depend on assumed activity
SELECT * FROM physiology.variant_review WHERE gene = 'KLK15';
SELECT * FROM physiology.feedback_edges;
SELECT * FROM physiology.sources ORDER BY code;
```

Keep the route identifier when traversing the graph. An identical endpoint can occur in different tissues, species or experiments. Joining all paths at a shared label can manufacture a causal sequence.
