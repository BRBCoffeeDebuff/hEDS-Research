# Evidence, boundaries and data model

## Reviewing symptom evidence

This targeted literature review adds human evidence after hypothesis generation. The review is neither a systematic search nor a meta-analysis. The [data](data/symptom-studies.json) retain each study’s sample, recruitment limits, original outcome, result, location and relevance. The study review uses separately reported hEDS groups. Older definitions, preprints, pilot samples and conference abstracts are identified where applicable. Descriptive findings can disagree across settings. A combined scale, an objective measure or a correlated diagnosis is tagged related when it cannot isolate the specified experience. No percentages from mixed HSD and hEDS groups enter the symptom estimates. Cohort tags indicate known or possible overlap. Neither study counts nor counts of responses measure independent replication.

The original clinical degree is preserved in each experience. The review coverage is direct, related or gap. The combined comparison in review.degree takes a direct clinical description or a directly measured symptom first, then a related measure, and otherwise remains unmatched. It never upgrades the evidence for a proposed gene or a causal edge. Diagnostic criteria, comorbid diagnoses and symptom reports retain distinct roles.

[Evaluation questions](data/evaluation.psv) classify what can be checked on each route. The classes describe the kind of evidence a physician can obtain. They do not rate test accuracy or rank history below a laboratory test. Each endpoint has the clinical indication, test or examination, possible interpretation, limits and a clinical source. KLK15 assessments are in [their own file](data/klk-assessments.json). Others are part of the gene investigations.

[Medication examples](data/medications.json) require an indication, clinical prerequisites, measured patient outcome, comparator, safety considerations and limits. Reviews, professional guidelines and randomized trials concern the named diagnosis. An off-label example requires clinical judgment. A small exploratory report can be retained separately as context even when the evidence is inadequate to include it as a treatment option. Drug response cannot serve as a diagnostic test. All examples omit doses. No coverage means that the curated set contains no selected example for this route. It cannot establish that a symptom is untreatable.

The builder resolves every clinical question against the original route and symptom together. PostgreSQL views in [clinical_views.sql](clinical_views.sql) expose symptom_findings, clinical_assessment and condition_medication. clinical_errors feeds the release checks. Run the following queries after a fresh build.

```sql
SELECT measure,fit,result,population,limits,url,location FROM heds_graph.symptom_findings WHERE symptom='Blurred vision';
SELECT path,method,question,checks FROM heds_graph.clinical_assessment WHERE symptom='Palpitations';
SELECT condition,drug,design,outcome,boundary,caution FROM heds_graph.condition_medication WHERE symptom='Constipation';
```

## Independent investigations

Each review starts with what a human study actually measured. Variant segregation, a small case series, a preliminary deletion association, regional association and genetically predicted expression answer different questions. Check the [genetic register](reports/candidates.md) for the study, identifier, assignment limits, population and competing explanations. Read article and preprint versions of one study as one source of evidence. The SLC39A13, MADD and PSMC3 leads share a linked signal. A record under review cannot supply an endpoint.

The five additional [investigations](data/investigations) begin with an explicit assumption between the genetic observation and a biological change. Layer 1 describes a local molecular function. Layer 2 describes how a dependent activity might change. Layer 3 describes the physiological consequence in a tissue or system. Each layer contains a plain-language account, technical claim, evidence code and local source keys. Transfers across variants, genotypes, species, tissues or diseases need their own qualification. A confirmed local process never upgrades the complete route. Routes can end with a contradiction or an unresolved transfer. A potential experience is a separate E projection after layer 3.

C means general physiology, D means evidence from another setting, E means a hypothesis, and U marks an unresolved step. The original KLK15 A and B study labels are explained below. In the guide, G identifies the genetic starting observation, including a predicted expression signal. No code implies a probability. Citations on hypotheses support the underlying observations. They do not prove the proposed transfer.

### Convergence and symptoms

[Comparison groups](data/groups.psv) list a stable ID, relationship, title, member routes, rationale and clinical distinction. Mechanism denotes a shared activity. Physiology indicates a common process that could be reached in different ways. Counterpoint records a divergent direction or competing observation. These comparisons cannot be walked as causal edges. Symptom-only pairs are computed separately when no shared process has been assigned. New experience names and clinical comparisons live in [experiences.json](data/experiences.json). The builder collects all endpoints before joining the hEDS reference set. A missing match is limited to the sources reviewed. The original clinical report covers the KLK15 subset. Use [all symptoms](reports/all-symptoms.md) for the combined comparison.

The route-specific timing questions are baseline, trigger, amplification, duration, recovery, recurrence and counterevidence, in that order. The original [KLK15 timing file](data/klk-time.psv) holds the route ID and six questions. The builder adds a conservative duration statement by process. New routes include all seven. The builder marks explicit uncertainty phrases U and treats the other timing proposals as E. These labels are descriptive. A genetic observation alone cannot account for transitions into or out of an episode. Background studies provide context for each route. The series contains no patient timelines.

### Reuse and validation

`graph.json` schema 2 stores the original KLK15 tables and statistics alongside `atlas` and `atlasStats`. The contents of `atlas.json` equal the atlas field. KLK15 stage IDs resolve against the original topic and event tables. Other routes carry their own stage objects and use gene-local citations. For changes, edit source files, rebuild, run the regression tests, inspect rejected transfers and verify each study and clinical assessment before release. Structural tests cannot validate a clinical hypothesis. [atlas.sql](atlas.sql) supplies the additional PostgreSQL views in the fresh rebuild.

```sql
SELECT * FROM heds_graph.atlas_errors;
SELECT gene, path, layer, title, events FROM heds_graph.investigation_step
WHERE path='tnxb-tnxmeal' ORDER BY layer;
SELECT * FROM heds_graph.time_course WHERE path='tnxb-tnxmeal';
SELECT gene,path,projection FROM heds_graph.investigation_symptom
WHERE symptom='Joint giving way' ORDER BY gene;
SELECT * FROM heds_graph.process_member WHERE process='restraint';
```

The rest of this document describes the preserved KLK15 subgraph. Its original counts and rules apply within that investigation.

## Original KLK15 research question

For **NM_017509.3(KLK15):c.677G>A, p.Gly226Asp, rs113529853**, which direct observations and molecular functions could propagate through three layers of physiological activity, and how do the resulting candidate experiences compare with clinical descriptions of hEDS? G226D is the only seed in the original KLK15 tables. Other genes appear only as downstream context, partners, regulators or comparisons.

### Study extraction

* [Research Square v1](https://www.researchsquare.com/article/rs-4547888/v1) anchors the project. The [journal article](https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/) and [supplement](https://pmc-oa-opendata.s3.amazonaws.com/PMC12424230.1/mmc1.pdf) update the same project. These versions differ in cohort descriptions (197 unrelated in v1, 200 in the journal analysis) and some counts. They contribute one study family. Table S1 provides transcript and allele identity. No enrichment result for the broader family of kallikreins is treated as evidence for this allele individually.
* The pedigrees support human co-segregation, with age and classification limitations. The experimental analog is heterozygous mouse Klk15 G224D/+. Two fewer amino acids in the mouse ortholog account for the position. Neither the family data nor a mouse phenotype determines penetrance, necessity or sufficiency in people. The [clinical reference](https://www.ncbi.nlm.nih.gov/books/NBK1279/) describes clinical diagnosis.
* Figure 2 and S2 locate transcripts. Figure 3A uses processed human KLK15 and a dermal fibroblast library. The 23 entries reproduce the paper’s screen ranks and clone counts as printed. Their A–D ranks are independent of our evidence codes. FN1 and LOX also co-precipitate in the reported assays. A complex may be indirect. A shared location, a binding signal, substrate cleavage, catalytic effect and allele-dependent difference require separate evidence.
* Figures 4–5 and S5–S7 distinguish ultrastructure, low-load mechanics, organ function and tail protein fractionation. A lower toe modulus does not establish lower maximum force. Fibrils sampled within one animal are not independent animals. Valve histology, leaflet displacement and hemodynamically significant regurgitation are different observations. In Figure 5, even the individual LOX fraction changes are inconclusive. Neither the ratio discrepancy nor the suggested dominant-negative mechanism is resolved here.
* Figure S8 reports mean signal intensities for 9 mutant and 7 control mice across 111 analytes. Ratios shown are mutant/control rounded to three decimals. IL-2 is below detection in the mutant samples. An array signal is not an absolute concentration. The smallest displayed p value, .01154, exceeds a simple Bonferroni threshold of .05/111 ≈ .00045. This sensitivity check motivates an exploratory label. Serum abundance alone cannot identify tissue secretion, consumption, receptor occupancy, paired cytokine abundance or disease. No panel hit is treated as a replicated biomarker.
* Literature selection used targeted searches of primary papers and physiological reviews by target, tissue, downstream mediator and counterexample, with PubMed and PMC identifiers where available. This is a bounded narrative synthesis. It does not include a preregistered search, systematic risk-of-bias appraisal or independent replication of the assays. Some references support background or a competing mechanism within a topic. They do not support every conditional extrapolation.

## How to read a route

The starting record describes a variant association, mouse observation, or contextual experiment. Layer 1 asks what the relevant molecule or tissue does. Layer 2 asks which activities depend on it and how they work. Layer 3 asks how each chosen activity changes a cell, tissue or interacting system. Each layer contains multiple ordered statements. An observation or counterexample in that sequence is supporting context, and the arrows indicate reading order. A transfer to a new species, cell population, disease model, perturbation magnitude or exposure duration requires an assumption. Each third-layer route begins with an explicit E gate. All full paths are hypothetical, including when their final step has strong local evidence.

| Code | Local interpretation |
| --- | --- |
| A | Human observation in G226D families. Segregation alone cannot establish a biochemical mechanism. |
| B | Observation in the corresponding mouse model. Includes null results and uncertain estimates. |
| C | General physiological process, applicable only if its prerequisites are present. |
| D | Different setting, such as biochemical assay, cells, other human disease, intervention, simulation or animal model. |
| E | Untested transfer, directional assumption, possible human consequence or symptom. |
| U | A necessary fact is unresolved. Look for an explicit conditional fork or stop. |

Grades describe provenance, never a numerical probability. Direction is in the claim and conditional premise. Sources attach to each event via its topic, to each starting observation directly and to each comparison or crosslink directly. The local source set gives the evidence context for the sequence. Symptom edges inherit the final topic’s background sources and always carry E. A crosslink is a comparison between complete routes. Its endpoint IDs identify the two routes, even if the common mechanism occurs earlier. It is excluded from recursive traversal to prevent false recombination. An intra-route feedback link refers to the stated recurring process.

**Boundary decisions.** A native contact must at least be plausible or explicitly modeled as conditional. Eight intracellular or compartment-uncertain screen hits stop pending evidence. PREP, CTSB and TARS use only potentially accessible pools. The additional propeptide results distinguish short fusion substrate cleavage from activation of intact protein, particularly pro-KLK8, 12 and 14. The endocrine, immune and neural projections do not establish new illnesses. Evidence from LOXL1 or other paralogs cannot substitute for LOX. The intestinal fibrosis branch requires an independent inflammatory lesion and does not explain functional bowel symptoms.

## Independent clinical comparison

Only after all biological topics have a three-layer path does the build read the clinical comparison. It consolidates identical experience labels while retaining every branch explanation, trigger and alternative. Related but distinct experiences remain separate. Signs visible to a person, such as a scar or bruise, are included. A physiologic change can remain symptom-free.

* [GeneReviews](https://www.ncbi.nlm.nih.gov/books/NBK1279/) provides the clinical framework. The [Ehlers-Danlos Society publication update](https://www.ehlers-danlos.com/the-road-to-2026-publication-timeline-update/) advises continuing the 2017 criteria pending revised hEDS publication. The index abbreviates adult criteria and does not calculate eligibility.
* [CO](https://pmc.ncbi.nlm.nih.gov/articles/PMC11630848/) uses the hEDS column of supplementary tables S3, S5, S7, S9, S11 and S13. Other groups are excluded. [AU](https://pubmed.ncbi.nlm.nih.gov/40843452/) concerns a selected hEDS autonomic referral population. Findings can reflect referral, self-report and diagnostic selection. Neither clinical source stratifies these experiences by G226D.
* Match means equivalent symptom language, including ordinary synonyms. Related indicates a broader term, different trigger or a clinical construct requiring additional evidence. Unmatched means no counterpart selected here. For overall counts an equivalent symptom takes precedence over a partial relationship. Retain clinical-only items and possible symptoms without an overlap. Objective measures can inform interpretation but cannot serve as proof of the route.
* Shared sources and assumptions prevent treating route counts as independent evidence. For example vascular support and clot architecture are different explanations for bruising. Two collagen VI chain hits share a network. Multiple consequences of a single valve leak share one prerequisite. LOX gain and loss hypotheses are alternatives. No probabilities are aggregated.
* For the next expansion, resolve the local activity and tissue transfer gates first, then address the queued questions per branch. Add newly implied experiences only after completing that round of physiology. Re-evaluate matches, absences and counterevidence using the then-current diagnostic reference.

## Data and checks

The pipe-delimited source files have no headers. [build.py](build.py) is the field specification. Topics use parent IDs. The separator `>` divides ordered statements prefixed by evidence code. In paths the final field holds `experience~reason` pairs separated by slashes or a dash for none. The exporter separates those fields and serializes the same tables in JSON and SQL.

The `heds_graph` schema contains source, anchor, topic, event, path, endpoint, crosslink, clinical and comparison tables. Views expose node, edge, last_event, route_edges, symptom_inventory, clinical_overlay and evidence_gap. Reconstruct a route using its anchor, l1, l2 and id, followed by endpoint rows. Each event inherits its topic’s refs. Clinical rows remain outside biological traversal.

```sql
SELECT r.layer, r.grade, r.claim, r.refs
FROM heds_graph.route_edges r
LEFT JOIN heds_graph.event ev ON ev.id = r.dst
WHERE r.path = 'fibrin'
ORDER BY r.layer, ev.seq NULLS LAST;

SELECT e.symptom, p.id, p.assumption, e.mechanism, p.alternative
FROM heds_graph.endpoint e JOIN heds_graph.path p ON p.id = e.path
WHERE e.symptom = 'Palpitations';

SELECT * FROM heds_graph.clinical_overlay WHERE symptom = 'Joint pain';
```

[checks.sql](checks.sql) verifies reachability without crosslinks, layer coverage, source and node integrity, clinical overlap, and removal of the superseded schemas. This release has 850 reachable nodes and 907 edges, including 30 comparison or feedback links. There are 65 symptom projections for 37 normalized experiences. None of the 120 routes is graded as a proven causal pathway. The 228 source records include versioned reports, supplements and clinical reference material. They are not a count of independent studies.
