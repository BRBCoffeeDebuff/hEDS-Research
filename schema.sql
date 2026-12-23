CREATE SCHEMA IF NOT EXISTS heds_graph;
SET LOCAL search_path TO heds_graph,pg_catalog;
CREATE TABLE source(id text PRIMARY KEY,url text NOT NULL,title text NOT NULL);
CREATE TABLE anchor(id text PRIMARY KEY,grade char CHECK(grade IN ('A','B','D')),label text,setting text,observation text,limits text,refs text[],kind text,details jsonb);
CREATE TABLE topic(id text PRIMARY KEY,parent text NOT NULL,layer smallint CHECK(layer BETWEEN 1 AND 3),label text,refs text[]);
CREATE TABLE event(id text PRIMARY KEY,topic text REFERENCES topic,seq smallint,grade char CHECK(grade IN ('A','B','C','D','E','U')),claim text,UNIQUE(topic,seq));
CREATE TABLE path(id text PRIMARY KEY REFERENCES topic,anchor text REFERENCES anchor,l1 text REFERENCES topic,l2 text REFERENCES topic,system text,tissue text,assumption text,alternative text,next_question text,status text CHECK(status='Hypothetical'));
CREATE TABLE endpoint(path text REFERENCES path,symptom text,mechanism text,PRIMARY KEY(path,symptom));
CREATE TABLE crosslink(kind text,src text REFERENCES path,dst text REFERENCES path,grade char,claim text,refs text[],PRIMARY KEY(kind,src,dst));
CREATE TABLE clinical(id text PRIMARY KEY,category text,label text,refs text[],note text);
CREATE TABLE comparison(clinical text REFERENCES clinical,symptom text,degree text CHECK(degree IN ('match','related')),PRIMARY KEY(clinical,symptom));
CREATE VIEW node AS
 SELECT 'G226D'::text id,'seed'::text kind,0 layer,'KLK15 p.Gly226Asp'::text label
 UNION ALL SELECT 'a.'||id,kind,0,label FROM anchor
 UNION ALL SELECT e.id,'event',t.layer,e.claim FROM event e JOIN topic t ON e.topic=t.id
 UNION ALL SELECT DISTINCT 's.'||symptom,'possible symptom',3,symptom FROM endpoint;
CREATE VIEW last_event AS SELECT DISTINCT ON (topic) topic,id FROM event ORDER BY topic,seq DESC;
CREATE VIEW edge AS
 SELECT 'G226D'::text src,'a.'||id dst,kind relation,grade,observation claim,refs,NULL::text scope FROM anchor
 UNION ALL SELECT CASE WHEN e.seq>1 THEN e.topic||'.'||(e.seq-1) WHEN t.layer=1 THEN 'a.'||t.parent ELSE p.id END,
 e.id,CASE e.grade WHEN 'E' THEN 'hypothesis' WHEN 'U' THEN 'unresolved' ELSE 'local evidence' END,e.grade,e.claim,t.refs,e.topic
 FROM event e JOIN topic t ON t.id=e.topic LEFT JOIN last_event p ON p.topic=t.parent
 UNION ALL SELECT z.id,'s.'||s.symptom,'possible symptom','E',s.mechanism,t.refs,s.path FROM endpoint s JOIN topic t ON t.id=s.path JOIN last_event z ON z.topic=s.path
 UNION ALL SELECT a.id,b.id,x.kind,x.grade,x.claim,x.refs,x.src FROM crosslink x JOIN last_event a ON a.topic=x.src JOIN last_event b ON b.topic=x.dst;
CREATE VIEW route_edges AS
 SELECT p.id path,p.status,n.layer,e.* FROM path p JOIN edge e ON
 (e.scope IN (p.l1,p.l2,p.id) OR e.dst='a.'||p.anchor) JOIN node n ON n.id=e.dst
 WHERE e.relation NOT IN ('Feedback','Convergence','Counterpoint');
CREATE VIEW symptom_inventory AS
 SELECT e.symptom,count(*) paths,count(DISTINCT p.anchor) anchors,array_agg(p.id ORDER BY p.id) branches,
 (SELECT count(*) FROM comparison c WHERE c.symptom=e.symptom AND c.degree='match') matches,
 (SELECT count(*) FROM comparison c WHERE c.symptom=e.symptom AND c.degree='related') related
 FROM endpoint e JOIN path p ON p.id=e.path GROUP BY e.symptom;
CREATE VIEW clinical_overlay AS
 SELECT a.symptom,a.branches,c.degree,b.category,b.label,b.note,b.refs FROM symptom_inventory a
 FULL JOIN comparison c ON c.symptom=a.symptom FULL JOIN clinical b ON c.clinical=b.id;
CREATE VIEW evidence_gap AS
 SELECT id,assumption,alternative,next_question FROM path
 UNION ALL SELECT a.id,a.observation,a.limits,'Resolve localization and allele dependence before extension.' FROM anchor a
 WHERE NOT EXISTS(SELECT 1 FROM path p WHERE p.anchor=a.id);
