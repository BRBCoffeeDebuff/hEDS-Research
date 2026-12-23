SET LOCAL search_path TO heds_graph,pg_catalog;
SELECT (SELECT count(*) FROM node) nodes,(SELECT count(*) FROM edge) edges,
(SELECT count(*) FROM path) paths,(SELECT count(DISTINCT system) FROM path) systems,
(SELECT count(*) FROM source) sources,(SELECT count(*) FROM symptom_inventory) symptoms,
(SELECT count(*) FROM clinical) clinical,(SELECT count(*) FROM comparison) comparison;
SELECT count(*) AS missing_nodes FROM edge e LEFT JOIN node a ON a.id=e.src LEFT JOIN node b ON b.id=e.dst WHERE a.id IS NULL OR b.id IS NULL;
SELECT count(*) AS missing_references FROM
 (SELECT unnest(refs) id FROM edge UNION SELECT unnest(refs) id FROM clinical) x LEFT JOIN source USING(id) WHERE source.id IS NULL;
SELECT count(*) AS broken_paths FROM
 (SELECT path FROM route_edges GROUP BY path HAVING count(DISTINCT layer)<>4 OR count(*) FILTER (WHERE src='G226D')<>1 OR bool_or(status<>'Hypothetical') OR NOT bool_or(grade='E')) t;
WITH RECURSIVE walk(id) AS (SELECT 'G226D'::text UNION SELECT e.dst FROM walk w JOIN edge e ON e.src=w.id WHERE e.relation NOT IN ('Feedback','Counterpoint','Convergence')) SELECT count(*) reachable FROM walk;
SELECT count(*) FILTER (WHERE matches>0) equivalent,count(*) FILTER (WHERE matches=0 AND related>0) related,count(*) FILTER (WHERE matches=0 AND related=0) unmatched FROM symptom_inventory;
SELECT kind, count(*) FROM anchor GROUP BY kind ORDER BY kind;
SELECT category, count(*) FROM clinical GROUP BY category ORDER BY category;
SELECT count(*) AS retired_schemas FROM pg_namespace WHERE nspname IN ('kg','v1','physiology');
SELECT * FROM heds_graph.atlas_errors;
SELECT gene,count(*) AS routes,count(*) FILTER(WHERE status='No symptom assigned') AS stops FROM heds_graph.investigation_path GROUP BY gene;
SELECT count(*) AS projections,count(DISTINCT symptom) AS symptoms FROM heds_graph.investigation_symptom;
SELECT signal,array_agg(gene ORDER BY gene) AS competing_genes FROM heds_graph.investigation GROUP BY signal HAVING count(*)>1;
SELECT fit,count(*) observations,count(DISTINCT symptom) experiences FROM heds_graph.symptom_findings GROUP BY fit;
SELECT count(*) tests_by_endpoint FROM heds_graph.clinical_assessment;
SELECT count(DISTINCT evidence_key) condition_examples FROM heds_graph.condition_medication;
