-- Requires graph.sql. Research Square DOI 10.21203/rs.3.rs-4547888/v1
BEGIN;
CREATE SCHEMA v1;
CREATE TABLE v1.sources AS SELECT * FROM kg.sources WHERE code IN ('R','E','A','F');
INSERT INTO v1.sources VALUES ('V','https://www.researchsquare.com/article/rs-4547888/v1','Gensemer et al. June 2024 preprint'),('S4','https://assets-eu.researchsquare.com/files/rs-4547888/v1/e36a4b7a8896499c620a8f36.jpg','Figure S4, GRCh37.p13');
CREATE VIEW v1.variants AS SELECT id,hg19,gene,ref,alt,coding,consequence,case when id='KLK15 c.677G>A' then 'families' else 'cohort' end as ascertainment,case when id<>'KLK15 c.677G>A' then allele_count end as s4_count FROM kg.variants;
CREATE TABLE v1.edges AS SELECT src,dst,relation,evidence,
CASE WHEN source='S1' THEN 'S4' WHEN evidence='mapping' THEN 'V Methods' WHEN evidence='association' THEN 'V Fig 1' WHEN source LIKE 'P Fig 4%' THEN replace(source,'P Fig 4','V Fig 2') WHEN source LIKE 'P %' THEN 'V Fig 2' ELSE source END AS source,context,
CASE WHEN dst='Mitral valve prolapse' THEN 'Text reports 4/5 of dysfunctional valves, caption reports 5/6 mice. Controls 0/5.' WHEN evidence='annotation' THEN 'Figure S4' ELSE note END AS note
FROM kg.edges WHERE (evidence IN ('annotation','mapping','association') OR (evidence='measurement' AND context IN ('tendon','mitral and aortic','echocardiography','heart')) OR (evidence='hypothesis' AND context IN ('mechanical hypothesis','untested human allele','candidate pathway') AND source <> 'P Fig 3'));
INSERT INTO v1.edges VALUES
('mouse','Aortic diameter comparison','observed_in_model','measurement','V Fig 2K','aorta','18 mutants vs 15 controls, p=0.0532. Inconclusive.'),
('Myxomatous valves','Impaired leaflet support','could_contribute_to','hypothesis','V Fig 2','valve','Mediation untested'),
('Impaired leaflet support','Mitral valve prolapse','could_contribute_to','hypothesis','V Fig 2','valve','Mediation untested'),
('Mitral valve prolapse','Incomplete leaflet closure','could_contribute_to','hypothesis','V Fig 2','valve','Prolapse need not compromise closure'),
('Incomplete leaflet closure','Mitral regurgitation','could_contribute_to','hypothesis','V Fig 2','valve','Potential outcome only'),
('KLK15 extracellular availability','Local KLK15 substrate processing','may_change','hypothesis','V Discussion','candidate pathway','Substrate unknown'),
('Local KLK15 substrate processing','Extracellular protein turnover','may_change','hypothesis','V Discussion','candidate pathway','Direction unknown'),
('Extracellular protein turnover','Matrix organization','may_change','hypothesis','V Discussion','candidate pathway','Tissue effect unknown');
INSERT INTO v1.edges VALUES ('Smaller Achilles fibrils','Lower toe modulus','could_contribute_to','hypothesis','V Fig 2E–H','tendon','Both measured, mediation untested');
CREATE VIEW v1.nodes AS SELECT id,coalesce(label,id) AS label,coalesce(kind,'effect') AS kind FROM (SELECT src id FROM v1.edges UNION SELECT dst FROM v1.edges) e LEFT JOIN kg.nodes USING(id);
CREATE VIEW v1.paths AS
WITH RECURSIVE walk(variant,endpoint,depth,trail,evidence,sources,hypothetical) AS (
 SELECT id,id,0,ARRAY[id],ARRAY[]::text[],ARRAY[]::text[],false FROM v1.variants
 UNION ALL
 SELECT w.variant,e.dst,w.depth+(e.evidence<>'mapping')::int,w.trail||e.dst,w.evidence||e.evidence,w.sources||e.source,w.hypothetical OR e.evidence='hypothesis'
 FROM walk w JOIN v1.edges e ON e.src=w.endpoint
 WHERE w.depth<5 AND NOT e.dst=ANY(w.trail)
) SELECT * FROM walk WHERE depth>0;
SELECT depth,count(*) AS paths,count(distinct variant) AS variants,count(*) filter(where not hypothetical) as direct FROM v1.paths group by depth order by depth;
COMMIT;
