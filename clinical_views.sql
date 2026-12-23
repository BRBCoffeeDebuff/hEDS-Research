CREATE VIEW heds_graph.symptom_findings AS
 SELECT r.id AS symptom,x.n AS ordinal,x.row->>'fit' AS fit,x.row->>'measure' AS measure,x.row->>'result' AS result,
 x.row->>'scope' AS scope,x.row->>'location' AS location,s.id AS study,s.body->>'title' AS title,s.body->>'url' AS url,
 s.body->>'population' AS population,s.body->>'limits' AS limits,s.body->>'cohort' AS cohort
 FROM heds_graph.research_record r CROSS JOIN LATERAL jsonb_array_elements(r.body->'review'->'observations') WITH ORDINALITY x(row,n)
 LEFT JOIN heds_graph.research_record s ON s.kind='study' AND s.id=x.row->>'study' AND s.body->>'category'='human'
 WHERE r.kind='experience';
CREATE VIEW heds_graph.clinical_assessment AS
 SELECT r.id AS symptom,x.key AS path,x.value->>'kind' AS method,x.value->>'question' AS question,x.value->'checks' AS checks,x.value->'medications' AS medications
 FROM heds_graph.research_record r CROSS JOIN LATERAL jsonb_each(r.body->'review'->'tests') x WHERE r.kind='experience';
CREATE VIEW heds_graph.condition_medication AS
 SELECT c.symptom,c.path,k.id AS evidence_key,s.body->>'condition' AS condition,s.body->>'gate' AS indication,
 s.body->>'drug' AS drug,s.body->>'evidence' AS design,s.body->>'outcome' AS outcome,
 s.body->>'limit' AS boundary,s.body->>'caution' AS caution,s.body->'sources' AS sources
 FROM heds_graph.clinical_assessment c CROSS JOIN LATERAL jsonb_array_elements_text(c.medications) k(id)
 LEFT JOIN heds_graph.research_record s ON s.kind='study' AND s.id=k.id AND s.body->>'category'='condition';
CREATE VIEW heds_graph.clinical_errors AS
 SELECT id,'missing or inconsistent symptom review'::text AS issue FROM heds_graph.research_record r LEFT JOIN LATERAL (SELECT r.body->'review' AS v) a ON true
 WHERE kind='experience' AND (a.v IS NULL OR jsonb_typeof(a.v->'observations') IS DISTINCT FROM 'array'
 OR a.v->>'coverage' IS DISTINCT FROM CASE WHEN EXISTS (SELECT FROM heds_graph.symptom_findings f WHERE f.symptom=r.id AND f.fit='direct') THEN 'direct'
 WHEN jsonb_array_length(a.v->'observations')>0 THEN 'related' ELSE 'gap' END
 OR (a.v->>'coverage'<>'direct' AND nullif(trim(a.v->>'gap'),'') IS NULL)
 OR a.v->>'degree' IS DISTINCT FROM CASE WHEN a.v->>'coverage'='direct' OR r.body->>'degree'='match' THEN 'match'
 WHEN a.v->>'coverage'='related' OR r.body->>'degree'='related' THEN 'related' ELSE 'none' END
 OR (a.v ? 'drugContext' AND (nullif(trim(a.v->'drugContext'->>'note'),'') IS NULL OR coalesce(a.v->'drugContext'->>'url','') NOT LIKE 'https://%')))
 UNION ALL SELECT symptom,'invalid human evidence or citation' FROM heds_graph.symptom_findings
 WHERE coalesce(fit,'') NOT IN ('direct','related') OR coalesce(url,'') NOT LIKE 'https://%' OR EXISTS
 (SELECT FROM unnest(ARRAY[study,measure,result,scope,location,title,population,limits,cohort]) val WHERE nullif(trim(val),'') IS NULL)
 UNION ALL SELECT coalesce(e.path,c.path),'assessment or endpoint missing' FROM heds_graph.investigation_symptom e FULL JOIN heds_graph.clinical_assessment c USING(path,symptom)
 WHERE e.path IS NULL OR c.path IS NULL OR nullif(trim(c.method),'') IS NULL OR nullif(trim(c.question),'') IS NULL
 OR coalesce(jsonb_array_length(c.checks),0)=0 OR jsonb_typeof(c.medications) IS DISTINCT FROM 'array'
 OR (e.gene<>'KLK15' AND c.checks IS DISTINCT FROM jsonb_build_array(e.clinical_check))
 OR EXISTS(SELECT FROM jsonb_array_elements(c.checks) z WHERE coalesce(z->>'url','') NOT LIKE 'https://%'
 OR EXISTS(SELECT FROM unnest(ARRAY['test','source','when','measures','limits']) f WHERE nullif(trim(z->>f),'') IS NULL))
 UNION ALL SELECT path,'medication evidence or safety boundary missing' FROM heds_graph.condition_medication
 WHERE EXISTS(SELECT FROM unnest(ARRAY[condition,indication,drug,design,outcome,boundary,caution]) val WHERE nullif(trim(val),'') IS NULL)
 OR coalesce(jsonb_array_length(sources),0)=0 OR EXISTS(SELECT FROM jsonb_array_elements(sources) x
 WHERE coalesce(x->>'url','') NOT LIKE 'https://%' OR nullif(trim(x->>'title'),'') IS NULL);
