# hEDS-Research

This project follows the KLK variants in [Gensemer et al., Research Square v1](https://www.researchsquare.com/article/rs-4547888/v1) and the [later journal article](https://doi.org/10.1016/j.isci.2025.113343). Both reports cover the same research project.

**KLK15 p.Gly226Asp (G226D)** tracked with hEDS in two families. The researchers modeled its equivalent in mice. The other 48 variants were observed in the cohort. Their individual effects remain unresolved.

## Research reports

- [From G226D to possible symptoms](reports/physiology/README.md) explains the physiological steps, evidence gaps and feedback. The [interactive explorer](reports/physiology/explorer.html) can also trace each pathway backward.
- [Four routes with sources](reports/physiology/routes.md) cover matrix changes, Achilles pain, calf fatigue and exertional breathlessness.
- [Variant lookup](reports/physiology/variants.md) covers all 49 entries in Figure S4.
- [Preprint and journal comparison](reports/klk15/preprint.md) records the cohort counts, mouse findings and differences between versions.

In Neon, use `physiology.cascades` for the numbered effects. The `study_edges`, `study_nodes` and `paths` views in `v1` and `kg` limit the preprint and journal graphs to the study evidence and hypotheses grounded in the tested variant. Earlier exploratory gene-level links in raw database tables are excluded from these views and the SQL snapshots.

No complete pathway here establishes which symptoms a person carrying this variant will experience.
