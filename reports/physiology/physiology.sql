-- Requires kg.variants and v1.variants. See README.md. Run once in a fresh schema.
BEGIN;
CREATE SCHEMA physiology;
CREATE TABLE physiology.sources(code text PRIMARY KEY,url text NOT NULL,description text NOT NULL);
CREATE TABLE physiology.alleles(variant_id text PRIMARY KEY REFERENCES kg.variants(id),gene text NOT NULL,consequence text NOT NULL,entry_status text CHECK(entry_status IN ('mouse_anchor','unknown')),reason text NOT NULL,source text DEFAULT 'S' REFERENCES physiology.sources);
CREATE TABLE physiology.states(label text PRIMARY KEY);
CREATE TABLE physiology.routes(route text PRIMARY KEY,scope text NOT NULL CHECK(scope='mouse_anchor'),gene text NOT NULL,variant_id text NOT NULL REFERENCES physiology.alleles,title text NOT NULL,tissue text NOT NULL,start_state text NOT NULL REFERENCES physiology.states,required_condition text NOT NULL,limitation text NOT NULL,CONSTRAINT modeled_variant_only CHECK(variant_id='KLK15 c.677G>A' AND gene='KLK15'));
CREATE TABLE physiology.steps(route text REFERENCES physiology.routes,position smallint CHECK(position>0),src text NOT NULL REFERENCES physiology.states,dst text NOT NULL REFERENCES physiology.states,change text NOT NULL CHECK(change IN ('up','down','change','symptom','sign')),evidence text NOT NULL CHECK(evidence IN ('mouse','experiment','association','hypothesis','simulation','physiology')),mechanism text NOT NULL,PRIMARY KEY(route,position),CHECK(src<>dst));
CREATE TABLE physiology.step_sources(route text,position smallint,code text REFERENCES physiology.sources,PRIMARY KEY(route,position,code),FOREIGN KEY(route,position) REFERENCES physiology.steps);
CREATE TABLE physiology.feedback(route text PRIMARY KEY REFERENCES physiology.routes,from_position smallint,to_position smallint CHECK(to_position>=0 AND to_position<=from_position),kind text NOT NULL CHECK(kind IN ('amplifying','balancing')),mechanism text NOT NULL,FOREIGN KEY(route,from_position) REFERENCES physiology.steps);
CREATE TABLE physiology.feedback_sources(route text REFERENCES physiology.feedback,code text REFERENCES physiology.sources,PRIMARY KEY(route,code));
INSERT INTO physiology.sources VALUES
('V','https://www.researchsquare.com/article/rs-4547888/v1','Gensemer et al. 2024, Figs 1–2. Familial segregation and mouse phenotypes'),
('S','https://assets-eu.researchsquare.com/files/rs-4547888/v1/e36a4b7a8896499c620a8f36.jpg','Preprint Figure S4. Variant identities only'),
('J','https://pmc.ncbi.nlm.nih.gov/articles/PMC12424230/','Gensemer et al. 2025, Figs 3–5. Later report from the same project'),
('T1','https://pubmed.ncbi.nlm.nih.gov/28545490/','Cyclic strain and glutamate enzyme transcripts in human plantaris cells'),
('T2','https://pubmed.ncbi.nlm.nih.gov/10639657/','Glutamate in painful human Achilles tendons, 4 cases and 5 controls'),
('T3','https://pubmed.ncbi.nlm.nih.gov/11354854/','Glutamate receptors on human Achilles nerves'),
('T4','https://pubmed.ncbi.nlm.nih.gov/19139865/','Experimental glutamate pain in human tibialis anterior tendon'),
('T5','https://pubmed.ncbi.nlm.nih.gov/28728791/','Simulation of Achilles compliance and calf energy use during walking'),
('T6','https://pubmed.ncbi.nlm.nih.gov/30089154/','Tendon stiffness and energy cost after running in trained runners'),
('M1','https://www.merckmanuals.com/professional/cardiovascular-disorders/valvular-disorders/mitral-regurgitation','Mitral regurgitation, clinical physiology and symptoms'),
('M2','https://pubmed.ncbi.nlm.nih.gov/29449412/','Exercise pressures in symptomatic and asymptomatic primary mitral regurgitation'),
('M3','https://www.escardio.org/communities/councils/cardiology-practice/scientific-documents-and-publications/ejournal/volume-16/Mitral-regurgitation-a-rapidly-growing-epidemic-How-to-accurately-assess-its-severity-by-the-latest-imaging-modalities/','European Society of Cardiology review of valve remodeling and leak progression');
INSERT INTO physiology.alleles VALUES
('KLK1 c.755A>T','KLK1','p.Lys252Met','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK1 c.59dupC','KLK1','p.Ile21fs','unknown','A shortened product or RNA decay is plausible. Total tissue activity and compensation are unknown.','S'),
('KLK2 c.277A>C','KLK2','p.Ser93Arg','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK2 c.419G>A','KLK2','p.Gly140Asp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK2 c.667+1G>T','KLK2','Splice Donor','unknown','Splicing, isoform usage and residual active protein are unknown.','S'),
('KLK2 c.764A>C','KLK2','p.Asp255Ala','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK3 c.116A>T','KLK3','p.Gln39Leu','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK3 c.373C>T','KLK3','p.Arg125Cys','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK3 c.391G>A','KLK3','p.Glu131Lys','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK3 c.601C>T','KLK3','p.Arg201Cys','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK3 c.629C>G','KLK3','p.Ser210Trp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK4 c.697G>A','KLK4','p.Val233Met','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK4 c.476G>A','KLK4','p.Gly159Asp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK5 c.664C>T','KLK5','p.Pro222Ser','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK5 c.571G>C','KLK5','p.Gly191Arg','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK5 c.514A>G','KLK5','p.Ile172Val','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK5 c.163G>A','KLK5','p.Gly55Arg','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK6 c.701C>T','KLK6','p.Thr234Met','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK6 c.32T>C','KLK6','p.Ile11Thr','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK7 c.458C>T','KLK7','p.Thr153Met','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK7 c.287C>T','KLK7','p.Ser96Leu','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK7 c.172G>A','KLK7','p.Val58Ile','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK7 c.109G>A','KLK7','p.Ala37Thr','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK8 c.122G>T','KLK8','p.Cys41Phe','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK10 c.637A>G','KLK10','p.Met213Val','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK10 c.590G>C','KLK10','p.Ser197Thr','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK10 c.538C>T','KLK10','p.Arg180Trp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK10 c.328C>T','KLK10','p.Arg110Cys','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK11 c.475C>G','KLK11','p.His159Asp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK12 c.259C>T','KLK12','p.Arg87Trp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK12 c.42G>A','KLK12','p.Trp14*','unknown','A shortened product or RNA decay is plausible. Total tissue activity and compensation are unknown.','S'),
('KLK13 c.827C>T','KLK13','p.Pro276Leu','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK13 c.715T>C','KLK13','p.Cys239Arg','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK13 c.646-5C>G','KLK13','Splice Region','unknown','Splicing, isoform usage and residual active protein are unknown.','S'),
('KLK13 c.416A>C','KLK13','p.Tyr139Ser','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK13 c.289+1G>C','KLK13','Splice Donor/Missense','unknown','Splicing, isoform usage and residual active protein are unknown.','S'),
('KLK13 c.52+1G>A','KLK13','Splice Donor','unknown','Splicing, isoform usage and residual active protein are unknown.','S'),
('KLK14 c.670C>T','KLK14','p.Arg224Cys','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK14 c.608A>G','KLK14','p.Asp203Gly','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK14 c.577C>T','KLK14','p.Pro193Ser','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK14 c.364C>T','KLK14','p.Arg122Trp','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK14 c.277C>T','KLK14','p.Arg93Cys','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK14 c.77T>C','KLK14','p.Ile26Thr','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown.','S'),
('KLK15 c.677G>A','KLK15','p.Gly226Asp','mouse_anchor','Only allele modeled in the paper. Mouse tissue findings do not establish a symptom in human carriers.','S'),
('KLK15 c.466delA','KLK15','p.Ser156fs','unknown','A shortened product or RNA decay is plausible. Total tissue activity and compensation are unknown. Do not transfer the G226D phenotype.','S'),
('KLK15 c.266C>T','KLK15','p.Thr89Met','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown. Do not transfer the G226D phenotype.','S'),
('KLK15 c.198-5C>T','KLK15','Splice Region','unknown','Splicing, isoform usage and residual active protein are unknown. Do not transfer the G226D phenotype.','S'),
('KLK15 c.98A>G','KLK15','p.Gln33Arg','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown. Do not transfer the G226D phenotype.','S'),
('KLK15 c.52G>A','KLK15','p.Asp18Asn','unknown','A substitution can be neutral. Its effect on active protein concentration, localization and substrate processing is unknown. Do not transfer the G226D phenotype.','S');
INSERT INTO physiology.states VALUES
('KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+'),
('Achilles tendon stiffness falls early in loading'),
('Repeated strain on tendon cells rises'),
('Cells increase transcripts for glutamate production'),
('More glutamate reaches nearby nerve endings'),
('Pain signaling from tendon nerves increases'),
('Pain at the back of the ankle during loading'),
('The tendon stretches farther during a step'),
('Calf muscle fibers work at shorter lengths'),
('Calf muscle activation rises to maintain push-off'),
('The calf uses more energy per stride'),
('Calves tire sooner on sustained walks'),
('Mitral leaflets prolapse'),
('The leaflets lose enough contact to leave a gap'),
('Blood flows backward into the left atrium'),
('Left atrial pressure rises during exercise'),
('Pressure backs up into the lung circulation'),
('Shortness of breath on exertion'),
('More KLK15 is recovered in the insoluble tail fraction'),
('Less active LOX reaches tendon collagen'),
('Fewer mature collagen cross-links form'),
('Collagen fibrils grow less in diameter');
INSERT INTO physiology.routes VALUES
('achilles','mouse_anchor','KLK15','KLK15 c.677G>A','Pain when loading the Achilles tendon','Tendon and sensory nerves','KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','Repeated loading must expose local tendon cells to more strain. Measurements in excised mouse tissue cannot establish that in a person.','Compare local strain during matched activity with pain in carriers and controls. Normal local strain weakens step 2, even if resting flexibility differs.'),
('effort','mouse_anchor','KLK15','KLK15 c.677G>A','Calf fatigue during repeated push-off','Muscle and tendon','KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','The change must extend into the loads of walking and move the muscle beyond its most efficient operating range. More elastic storage can sometimes help.','A normal energy cost at matched speed despite greater tendon motion would argue against the proposed compensation.'),
('valve','mouse_anchor','KLK15','KLK15 c.677G>A','Breathlessness during exertion','Mitral valve and lungs','KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','This route requires significant valve leakage and elevated filling pressures. Many people with prolapse have neither.','Without significant regurgitation, the pressure pathway stops. The mouse study reported preserved global cardiac function.'),
('matrix','mouse_anchor','KLK15','KLK15 c.677G>A','Where the molecular explanation stops','Tail tissue and tendon','KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','The 2025 publication adds a possible mechanism. The preprint alone does not establish this route.','A normal level of active matrix-bound LOX and normal mature cross-links in tendon would undermine the proposed explanation.');
INSERT INTO physiology.steps VALUES
('achilles',1,'KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','Achilles tendon stiffness falls early in loading','down','mouse','The mutant tendon stretched more before reaching its steeper loading range. Its early stress–strain slope was lower in 8 mutant versus 9 control mice. The molecular cause remains open.'),
('achilles',2,'Achilles tendon stiffness falls early in loading','Repeated strain on tendon cells rises','up','hypothesis','A more compliant matrix can stretch farther at the same low stress. Local fibers may instead redistribute the stretch and protect cells. The whole-tendon test cannot distinguish these outcomes.'),
('achilles',3,'Repeated strain on tendon cells rises','Cells increase transcripts for glutamate production','up','experiment','Cyclic stretch raised GLS and GOT1 messenger RNA in human plantaris tendon cells. This is a different tendon, and more RNA need not mean more active enzyme.'),
('achilles',4,'Cells increase transcripts for glutamate production','More glutamate reaches nearby nerve endings','up','hypothesis','Production and release would have to exceed local clearance. Microdialysis found more extracellular glutamate in painful Achilles tendons, but did not show its source or which came first.'),
('achilles',5,'More glutamate reaches nearby nerve endings','Pain signaling from tendon nerves increases','up','hypothesis','Glutamate could excite receptor-bearing fibers. Human Achilles nerves carry NMDA receptors and a high-dose glutamate injection into a different tendon elicited pain. Neither study established this mechanism during walking.'),
('achilles',6,'Pain signaling from tendon nerves increases','Pain at the back of the ankle during loading','symptom','hypothesis','If the brain interprets the extra input as painful, walking uphill or pushing off could hurt. Pain alone cannot identify glutamate, a tendon injury or a KLK variant.'),
('effort',1,'KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','Achilles tendon stiffness falls early in loading','down','mouse','The mutant tendon had a lower toe modulus. Overall tendon dimensions were similar. This does not measure the stiffness of a human tendon during a stride.'),
('effort',2,'Achilles tendon stiffness falls early in loading','The tendon stretches farther during a step','up','hypothesis','For a given force, lower effective stiffness allows more extension if the change persists through stance. Higher transition strain was observed in the mouse test, not during gait.'),
('effort',3,'The tendon stretches farther during a step','Calf muscle fibers work at shorter lengths','down','simulation','For the same total muscle–tendon length, extra tendon stretch leaves less length for muscle fibers. A walking simulation reproduced this effect.'),
('effort',4,'Calf muscle fibers work at shorter lengths','Calf muscle activation rises to maintain push-off','up','hypothesis','If the shorter fibers produce less force per active fiber, recruiting additional fibers could preserve ankle torque. Changing stride can reduce that demand.'),
('effort',5,'Calf muscle activation rises to maintain push-off','The calf uses more energy per stride','up','simulation','Extra activation and shortening can cost more energy. Simulations found an optimum, and trained runners showed higher estimated calf energy costs after prolonged running. Neither study tested these variants.'),
('effort',6,'The calf uses more energy per stride','Calves tire sooner on sustained walks','symptom','hypothesis','If available energy and recovery cannot meet the higher cost, local effort may feel greater at the same pace. This does not explain generalized fatigue.'),
('valve',1,'KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','Mitral leaflets prolapse','change','mouse','The leaflets bowed back toward the atrium during contraction. The text reports prolapse in 4 of 5 mutants with valve dysfunction, the caption reports 5 of 6 mutants. The counts are inconsistent.'),
('valve',2,'Mitral leaflets prolapse','The leaflets lose enough contact to leave a gap','down','hypothesis','Prolapse can pull the leaflet edges apart, but they can still meet and seal. The degree of leakage needed for this route was not established in the model.'),
('valve',3,'The leaflets lose enough contact to leave a gap','Blood flows backward into the left atrium','up','physiology','During contraction, higher ventricular pressure drives blood through a persistent gap. This is mitral regurgitation. A small jet need not affect pressure.'),
('valve',4,'Blood flows backward into the left atrium','Left atrial pressure rises during exercise','up','physiology','The atrium receives extra blood with each beat. A flexible atrium can buffer it until inflow exceeds its capacity, especially during exertion.'),
('valve',5,'Left atrial pressure rises during exercise','Pressure backs up into the lung circulation','up','physiology','Pulmonary veins drain into the left atrium. Elevated atrial pressure can raise pulmonary venous and capillary pressures and make lung expansion harder.'),
('valve',6,'Pressure backs up into the lung circulation','Shortness of breath on exertion','symptom','association','In people with significant primary regurgitation, symptomatic patients had higher congestion pressures. The study did not select participants by KLK genotype.'),
('matrix',1,'KLK15 p.Gly226Asp modeled by mouse Klk15 G224D/+','More KLK15 is recovered in the insoluble tail fraction','up','mouse','Figure 5 in the later study found more insoluble KLK15. Binding studies implicated lysyl oxidase (LOX), an enzyme involved in collagen cross-linking. They did not show a change in cleavage.'),
('matrix',2,'More KLK15 is recovered in the insoluble tail fraction','Less active LOX reaches tendon collagen','down','hypothesis','One possibility is that altered protein partitioning limits LOX access to collagen. The paper disagrees internally about the direction of the LOX shift in tail tissue. Tendon activity was not measured.'),
('matrix',3,'Less active LOX reaches tendon collagen','Fewer mature collagen cross-links form','down','hypothesis','Less local LOX activity could reduce the chemical bonds connecting collagen if other enzymes do not compensate. The study did not count these bonds.'),
('matrix',4,'Fewer mature collagen cross-links form','Collagen fibrils grow less in diameter','down','hypothesis','Altered matrix maturation could restrict lateral growth. The measured averages were 84 versus 101 nm in mutant and control tendons. That difference does not identify its cause.'),
('matrix',5,'Collagen fibrils grow less in diameter','Achilles tendon stiffness falls early in loading','down','hypothesis','Changed fibril structure could alter how load is shared. Fiber alignment and crimp could also change early stiffness. This measured endpoint is the starting observation for the pain and effort routes.');
INSERT INTO physiology.step_sources VALUES
('achilles',1,'V'),
('achilles',1,'J'),
('achilles',2,'V'),
('achilles',2,'T1'),
('achilles',3,'T1'),
('achilles',4,'T1'),
('achilles',4,'T2'),
('achilles',5,'T3'),
('achilles',5,'T4'),
('achilles',6,'T2'),
('achilles',6,'T4'),
('effort',1,'V'),
('effort',1,'J'),
('effort',2,'V'),
('effort',2,'T5'),
('effort',3,'T5'),
('effort',4,'T5'),
('effort',4,'T6'),
('effort',5,'T5'),
('effort',5,'T6'),
('effort',6,'T5'),
('effort',6,'T6'),
('valve',1,'V'),
('valve',1,'J'),
('valve',2,'M1'),
('valve',2,'V'),
('valve',3,'M1'),
('valve',4,'M1'),
('valve',4,'M2'),
('valve',5,'M1'),
('valve',5,'M2'),
('valve',6,'M2'),
('matrix',1,'J'),
('matrix',2,'J'),
('matrix',3,'J'),
('matrix',4,'V'),
('matrix',4,'J'),
('matrix',5,'V'),
('matrix',5,'J');
INSERT INTO physiology.feedback VALUES
('valve',3,3,'amplifying','A substantial chronic leak adds ventricular volume. Dilation can pull the valve apparatus out of alignment, allowing a larger leak on later beats. This progression is possible, not inevitable.');
INSERT INTO physiology.feedback_sources VALUES
('valve','M3');
CREATE VIEW physiology.cascades AS
SELECT r.scope,r.gene,r.variant_id,r.title,r.tissue,s.*,
 CASE WHEN change NOT IN ('sign','symptom') THEN position END AS effect_order,
 r.required_condition,r.limitation,c.citations
FROM physiology.routes r JOIN physiology.steps s USING(route)
JOIN (SELECT route,position,array_agg(code ORDER BY code) citations FROM physiology.step_sources GROUP BY route,position) c USING(route,position);
CREATE VIEW physiology.outcomes AS
SELECT route,scope,gene,variant_id,title,change AS outcome_type,dst AS possible_outcome,position-1 AS preceding_effects,required_condition,limitation,false AS human_variant_causality_established
FROM physiology.cascades WHERE change IN ('symptom','sign');
CREATE VIEW physiology.variant_review AS
SELECT a.*,COALESCE((SELECT array_agg(r.route ORDER BY r.route) FROM physiology.routes r WHERE r.variant_id=a.variant_id),ARRAY[]::text[]) AS model_routes,
ARRAY[]::text[] AS gene_context_only
FROM physiology.alleles a;
CREATE VIEW physiology.feedback_edges AS
SELECT f.route,s.dst AS src,CASE WHEN f.to_position=0 THEN r.start_state ELSE t.dst END AS dst,f.kind,f.mechanism,
(SELECT array_agg(code ORDER BY code) FROM physiology.feedback_sources c WHERE c.route=f.route) AS citations
FROM physiology.feedback f JOIN physiology.routes r USING(route)
JOIN physiology.steps s ON s.route=f.route AND s.position=f.from_position
LEFT JOIN physiology.steps t ON t.route=f.route AND t.position=f.to_position;
SELECT scope,count(distinct route) routes,count(*) transitions,count(*) filter(where effect_order=5) fifth_effects,count(*) filter(where change='symptom') symptom_routes,count(*) filter(where change='sign') sign_routes FROM physiology.cascades GROUP BY scope ORDER BY scope;
WITH check_steps AS (
SELECT s.*,r.start_state,lag(dst) OVER w AS prev,lag(position) OVER w AS prev_pos,lead(position) OVER w AS next_pos
FROM physiology.steps s JOIN physiology.routes r USING(route) WINDOW w AS (PARTITION BY route ORDER BY position)
)
SELECT count(*) AS n,
count(*) FILTER(WHERE src<>coalesce(prev,start_state) OR position<>coalesce(prev_pos,0)+1 OR (change IN ('symptom','sign') AND next_pos IS NOT NULL)) AS broken,
(SELECT count(*) FROM physiology.cascades) AS cited,
(SELECT count(*) FROM physiology.feedback_edges WHERE dst IS NOT NULL) AS loops,
(SELECT count(*) FROM physiology.variant_review) AS variants,
(SELECT count(*) FROM physiology.variant_review WHERE cardinality(model_routes)>0) AS modeled,
(SELECT count(distinct gene) FROM physiology.routes) AS genes,
(SELECT count(*) FROM physiology.sources) AS sources,
(SELECT count(*) FROM physiology.states) AS states,
(SELECT count(*) FROM physiology.outcomes WHERE human_variant_causality_established) AS proven,
(SELECT count(*) FROM v1.variants v FULL JOIN physiology.alleles a ON a.variant_id=v.id WHERE v.id IS NULL OR a.variant_id IS NULL OR a.gene<>v.gene OR a.consequence<>v.consequence) AS mismatches FROM check_steps;
COMMIT;
