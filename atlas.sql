CREATE TABLE heds_graph.research_record(
 kind text CHECK(kind IN ('study','candidate','gene','route','group','experience','signal')),
 id text, body jsonb NOT NULL, PRIMARY KEY(kind,id)
);
CREATE VIEW heds_graph.atlas AS
 SELECT jsonb_object_agg(kind,items) AS document FROM
 (SELECT kind,jsonb_object_agg(id,body) AS items FROM heds_graph.research_record GROUP BY kind) s;
CREATE VIEW heds_graph.investigation AS
 SELECT id AS gene,kind,body->>'signal' AS signal,body->>'label' AS label,body->>'genetics' AS evidence,body->>'limits' AS limits,body->'refs' AS refs
 FROM heds_graph.research_record WHERE kind IN ('gene','candidate');
CREATE VIEW heds_graph.investigation_path AS
 SELECT id,body->>'gene' AS gene,body->>'title' AS title,body->>'system' AS system,body->>'tissue' AS tissue,
 body->>'assumption' AS assumption,body->>'alternative' AS alternative,body->>'status' AS status,body->'stages' AS stages,body->'endpoints' AS endpoints,
 body->'time' AS timing,body->'timeStatus' AS time_status,body->'timeRefs' AS time_refs FROM heds_graph.research_record WHERE kind='route';
CREATE VIEW heds_graph.investigation_step AS
 SELECT p.id AS path,p.gene,n AS layer,coalesce(x.step->>'title',t.label) AS title,
 coalesce(x.step->'refs',to_jsonb(t.refs)) AS refs,
 CASE WHEN p.gene='KLK15' THEN (SELECT jsonb_agg(to_jsonb(e) ORDER BY seq) FROM heds_graph.event e WHERE e.topic=t.id)
 ELSE jsonb_build_array(x.step) END AS events
 FROM heds_graph.investigation_path p CROSS JOIN LATERAL jsonb_array_elements(p.stages) WITH ORDINALITY x(step,n)
 LEFT JOIN heds_graph.topic t ON p.gene='KLK15' AND t.id=x.step#>>'{}';
CREATE VIEW heds_graph.time_course AS
 SELECT id AS path,gene,timing->>0 AS baseline,timing->>1 AS trigger,timing->>2 AS amplification,timing->>3 AS duration,
 timing->>4 AS recovery,timing->>5 AS recurrence,timing->>6 AS counterevidence,time_status,time_refs FROM heds_graph.investigation_path;
CREATE VIEW heds_graph.investigation_symptom AS
 SELECT p.gene,p.id AS path,e->>'symptom' AS symptom,e->>'detail' AS projection,e->'check' AS clinical_check,'E'::text AS grade
 FROM heds_graph.investigation_path p CROSS JOIN LATERAL jsonb_array_elements(p.endpoints) e;
CREATE VIEW heds_graph.process_member AS
 SELECT r.id AS process,r.body->>'kind' AS relation,r.body->>'title' AS title,m.path,p.gene,r.body->>'why' AS rationale,r.body->>'check' AS distinction
 FROM heds_graph.research_record r CROSS JOIN LATERAL jsonb_array_elements_text(r.body->'members') m(path)
 LEFT JOIN heds_graph.investigation_path p ON p.id=m.path WHERE r.kind='group';
CREATE VIEW heds_graph.atlas_errors AS
 SELECT id,'incomplete investigation' AS issue FROM heds_graph.investigation_path p
 WHERE NOT EXISTS(SELECT FROM heds_graph.investigation i WHERE i.gene=p.gene AND i.kind='gene')
 OR coalesce(jsonb_array_length(stages),0)<>3 OR coalesce(jsonb_array_length(timing),0)<>7
 OR coalesce(jsonb_array_length(time_status),0)<>7 OR coalesce(jsonb_array_length(time_refs),0)=0
 OR coalesce(length(trim(assumption)),0)=0 OR coalesce(length(trim(alternative)),0)=0
 OR EXISTS(SELECT FROM jsonb_array_elements_text(timing) val WHERE coalesce(trim(val),'')='')
 OR EXISTS(SELECT FROM jsonb_array_elements_text(time_status) st WHERE st NOT IN ('U','E'))
 OR status IS DISTINCT FROM CASE WHEN jsonb_array_length(endpoints)=0 THEN 'No symptom assigned' ELSE 'Hypothetical' END
 UNION ALL SELECT p.id,'missing original path' FROM heds_graph.path p WHERE NOT EXISTS(SELECT FROM heds_graph.investigation_path q WHERE p.id=q.id AND q.gene='KLK15' AND q.stages=jsonb_build_array(p.l1,p.l2,p.id))
 UNION ALL SELECT m.process,'unresolved comparison member' FROM heds_graph.process_member m WHERE gene IS NULL
 UNION ALL SELECT i.gene,'missing or misassigned signal' FROM heds_graph.investigation i WHERE NOT EXISTS
 (SELECT FROM heds_graph.research_record r WHERE r.kind='signal' AND r.id=i.signal AND r.body ? i.gene)
 UNION ALL SELECT p.path,'invalid evidence' FROM heds_graph.investigation_step p
 WHERE coalesce(jsonb_array_length(p.refs),0)=0 OR p.events IS NULL OR EXISTS
 (SELECT FROM jsonb_array_elements_text(p.refs) x(ref)
 WHERE (p.gene='KLK15' AND NOT EXISTS (SELECT FROM heds_graph.source s WHERE s.id=x.ref))
 OR (p.gene<>'KLK15' AND NOT EXISTS (SELECT FROM heds_graph.research_record r WHERE r.kind='gene' AND r.id=p.gene AND r.body->'sources'->x.ref->>'url' LIKE 'https://%')))
 UNION ALL SELECT e.path,'missing clinical assessment or symptom' FROM heds_graph.investigation_symptom e
 WHERE (e.gene<>'KLK15' AND (coalesce(e.clinical_check->>'url','') NOT LIKE 'https://%' OR NOT(e.clinical_check ?& array['test','when','measures','limits','source'])))
 OR NOT EXISTS(SELECT FROM heds_graph.research_record s WHERE s.kind='experience' AND s.id=e.symptom AND s.body->'paths' ? e.path)
 UNION ALL SELECT s.id,'missing projection' FROM heds_graph.research_record s CROSS JOIN LATERAL jsonb_array_elements_text(s.body->'paths') z(p)
 WHERE s.kind='experience' AND NOT EXISTS(SELECT FROM heds_graph.investigation_symptom e WHERE e.symptom=s.id AND e.path=z.p)
 UNION ALL SELECT 'chr11','signal double counting' WHERE (SELECT count(*) FROM heds_graph.investigation WHERE gene IN ('SLC39A13','MADD','PSMC3') AND signal='chr11-linked')<>3
 UNION ALL SELECT 'initial','missing investigation' WHERE (SELECT count(*) FROM heds_graph.investigation WHERE kind='gene' AND gene IN ('KLK15','TNXB','SLC39A13','MIA3','KCP','CFDP1'))<>6
 UNION ALL SELECT r.id,'missing genetic evidence' FROM heds_graph.research_record r
 WHERE r.kind IN ('candidate','gene') AND (
   EXISTS(SELECT FROM unnest(ARRAY['gene','label','genetics','limits','kind','signal']) f WHERE nullif(trim(r.body->>f),'') IS NULL)
   OR r.body->>'gene' IS DISTINCT FROM r.id
   OR (r.kind='candidate' AND NOT EXISTS(SELECT FROM heds_graph.research_record study WHERE study.kind='study' AND study.id=r.body->>'study' AND study.body->>'url' LIKE 'https://%'))
   OR (r.kind='gene' AND (coalesce(jsonb_array_length(r.body->'refs'),0)=0 OR EXISTS
     (SELECT FROM jsonb_array_elements_text(r.body->'refs') s(k) WHERE coalesce(r.body->'sources'->s.k->>'url','') NOT LIKE 'https://%'))))
 UNION ALL SELECT r.id,'missing evidence or explanation' FROM heds_graph.research_record r WHERE r.kind='route' AND (
   r.id IS DISTINCT FROM r.body->>'id' OR EXISTS(SELECT FROM unnest(ARRAY['title','system','tissue']) f WHERE nullif(trim(r.body->>f),'') IS NULL)
   OR EXISTS(SELECT FROM jsonb_array_elements_text(r.body->'timeRefs') s(k) WHERE
    (r.body->>'gene'='KLK15' AND NOT EXISTS(SELECT FROM heds_graph.source WHERE id=s.k)) OR
    (r.body->>'gene'<>'KLK15' AND NOT EXISTS(SELECT FROM heds_graph.research_record g WHERE g.kind='gene' AND g.id=r.body->>'gene' AND g.body->'sources'->s.k->>'url' LIKE 'https://%')))
   OR (r.body->>'gene'<>'KLK15' AND (EXISTS(SELECT FROM jsonb_array_elements(r.body->'stages') t
    WHERE coalesce(t->>'grade','') NOT IN ('D','C','E','U') OR EXISTS(SELECT FROM unnest(ARRAY['title','detail','plain']) f WHERE nullif(trim(t->>f),'') IS NULL))
    OR EXISTS(SELECT FROM jsonb_array_elements(r.body->'endpoints') e WHERE
     nullif(trim(e->>'plain'),'') IS NULL OR nullif(trim(e->>'detail'),'') IS NULL
     OR EXISTS(SELECT FROM unnest(ARRAY['test','source','when','limits','measures']) f WHERE nullif(trim(e->'check'->>f),'') IS NULL)))))
 UNION ALL SELECT r.id,'invalid comparison' FROM heds_graph.research_record r WHERE r.kind='group' AND
   (coalesce(jsonb_array_length(r.body->'members'),0)<2 OR EXISTS(SELECT FROM unnest(ARRAY['title','why','check']) f WHERE nullif(trim(r.body->>f),'') IS NULL))
 UNION ALL SELECT r.id,'invalid experience or clinical overlay' FROM heds_graph.research_record r WHERE r.kind='experience' AND (
   coalesce(jsonb_array_length(r.body->'paths'),0)=0 OR r.body->>'degree' IS DISTINCT FROM
    CASE WHEN EXISTS(SELECT FROM jsonb_array_elements(r.body->'overlay') o WHERE o->>1='match') THEN 'match'
    WHEN jsonb_array_length(r.body->'overlay')>0 THEN 'related' ELSE 'none' END
   OR EXISTS(SELECT FROM jsonb_array_elements(r.body->'overlay') o WHERE NOT EXISTS(SELECT FROM heds_graph.clinical c WHERE c.id=o->>0) OR o->>1 NOT IN ('related','match')))
 UNION ALL SELECT id,issue FROM heds_graph.clinical_errors;
