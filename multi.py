"""Compile route-scoped investigations. The legacy KLK15 tables remain intact."""
import json,re
from pathlib import Path
from collections import Counter,defaultdict
from urllib.parse import urlparse
ROOT=Path(__file__).resolve().parent
def load(name):return json.loads((ROOT/'data'/name).read_text())
def compact(o):return json.dumps(o,ensure_ascii=False,separators=(',',':'))
def write(path,s):(ROOT/path).write_text(s.strip()+'\n')
def req(ok,label):
    if not ok:raise ValueError(label)
def fields(r,keys):
    for k in keys.split():req(isinstance(r.get(k),str) and r[k].strip(),(k,str(r)[:75]))
def safe(url):return urlparse(url).scheme=='https' and urlparse(url).hostname and not any(x in url for x in '<>" ')
def source(r):
    fields(r,'title url')
    req(safe(r['url']),r)
def refs(a,S):
    req(isinstance(a,list) and a and set(a)<=S.keys(),a)
def pairs(name,n):
    for row in (ROOT/'data'/name).read_text().splitlines():
        p=row.split('|')
        req(len(p)==n and all(p),row)
        yield p
TIME=['Baseline','Trigger','Amplification','Duration','Recovery','Recurrence','Counterevidence']
SEEDS=['TNXB','MIA3','SLC39A13','CFDP1','KCP']
DESC={
'KLK15':('Protein processing and tissue organization','A genetic change tracked with hEDS in two families. A similar change in mice affected some connective tissues. Symptoms cannot establish who carries it.','Family observation'),
'TNXB':('Tissue support and nerve signals','A small comparison raised a question about a genetic marker. Researchers have yet to show what that marker does to the protein. Mice lacking it are a much larger change.','Preliminary deletion association'),
'MIA3':('Moving collagen out of cells','A mother and daughter shared a change in the instructions for TANGO1. This protein helps move collagen. How this particular change affects transport is unknown.','One reported family'),
'SLC39A13':('Preparing collagen inside cells','This gene helps move metals inside cells. Several nearby genes could explain the same genetic signal. The common change highlighted by researchers may have little effect.','Uncertain gene assignment'),
'CFDP1':('Regulating how cells use DNA','Genetic data point to higher predicted activity of this gene. We do not know which instructions change in an affected tissue or whether this gene drives the association.','Predicted expression · uncertain assignment'),
'KCP':('Balancing signals during repair','Two people in a small study shared a change that might shorten this protein. Its effect on repair in people remains unknown.','Small sequencing study')}
def duration(k):
    if k in 'pooling guard gait synapse heat balance oxygen forward pressure tone kinin nasal glutamate'.split():
        return 'An effect could track the provoking activity or exposure. No verified onset or recovery interval in carriers.'
    if k in 'wound repair contract injury axon closure il4scar satellite il4muscle vegf adam ocular'.split():
        return 'The relevant interval is tissue repair. Its length and any delay attributable to G226D are unknown.'
    if k in 'histone polarity diameter amnion skeletal muscle bone diaphragm'.split():
        return 'An isolated observation cannot establish a reversible episode or its length.'
    return 'No carrier-specific time course is established. Persistence of the proposed change is unknown.'
def build(t):
    registry=load('candidates.json')
    g,r,groups={},{},{}
    C={x['gene']:x for x in registry['candidates']}
    req(len(C)==9,'candidate inventory')
    for x in registry['studies'].values():
        source(x)
        if 'supplement' in x:source(x['supplement'])
    for x in C.values():
        fields(x,'gene label kind signal genetics limits study next')
        req(x['study'] in registry['studies'] and x['priority'] in (1,2,3),x)
    a={'study':registry['studies'],'candidate':C,'gene':g,'route':r,'group':groups}
    sources={x['id']:x for x in t['source']}
    base={x['id']:x for x in t['topic']}
    anchors={x['id']:x for x in t['anchor']}
    kt={p[0]:p[1:] for p in pairs('klk-time.psv',7)}
    g['KLK15']=dict(gene='KLK15',label='p.Gly226Asp · rs113529853',kind='Family sequencing and corresponding mouse allele',signal='klk-g226d',genetics=anchors['family']['observation'],limits=anchors['family']['limits'],refs=['J','S','V'],sources={k:sources[k] for k in ['J','S','V']})
    for p in t['path']:
        k=p['id']
        ts=[base[x] for x in [p['l1'],p['l2'],k]]
        tt=kt.pop(k)
        tt.insert(3,duration(k))
        r[k]=dict(id=k,gene='KLK15',title=ts[2]['label'],system=p['system'],tissue=p['tissue'],assumption=p['assumption'],alternative=p['alternative'],stages=[q['id'] for q in ts],time=tt,timeRefs=list(dict.fromkeys(anchors[p['anchor']]['refs']+[j for q in ts for j in q['refs']])),endpoints=[dict(symptom=x['symptom'],detail=x['mechanism']) for x in t['endpoint'] if x['path']==k])
    req(not kt,'surplus time entries')
    for gene in SEEDS:
        v=load('investigations/'+gene+'.json')
        rows=v.pop('routes')
        req(v['gene']==gene and rows,gene)
        g[gene]=v
        for q in rows:
            key=gene.lower()+'-'+q['id']
            req(key not in r and re.fullmatch('[a-z0-9-]+',key),key)
            q.update(id=key,gene=gene)
            q['timeRefs']=list(dict.fromkeys(v['refs']+[s for e in q['stages'] for s in e['refs']]))
            r[key]=q
    for key,v in g.items():
        v['focus'],v['plain'],v['badge']=DESC[key]
        fields(v,'gene label kind signal genetics limits')
        refs(v['refs'],v['sources'])
        for s in v['sources'].values():source(s)
    req(g['SLC39A13']['signal']==C['MADD']['signal']==C['PSMC3']['signal'],'linked locus')
    for k,q in r.items():
        fields(q,'system tissue assumption alternative title')
        req(len(q['time'])==7 and all(isinstance(s,str) and s.strip() for s in q['time']),k)
        req(len(q['stages'])==3,k)
        q['status']='Hypothetical' if q['endpoints'] else 'No symptom assigned'
        q['timeStatus']=['U' if re.search(r'unknown|unresolved|unproven|no (verified|carrier|recurrence|episodic|recurring)|not (been )?established|cannot be inferred|cannot establish',s,re.I) else 'E' for s in q['time']]
        req(len({e['symptom'] for e in q['endpoints']})==len(q['endpoints']),k)
        if q['gene']=='KLK15':
            refs(q['timeRefs'],sources)
            continue
        for stage in q['stages']:
            fields(stage,'title plain detail grade')
            req(stage['grade'] in ['C','D','E','U'],k)
            refs(stage['refs'],g[q['gene']]['sources'])
        for e in q['endpoints']:
            fields(e,'symptom plain detail')
            fields(e['check'],'test when measures limits source url')
            req(safe(e['check']['url']),k)
    for key,kind,title,ids,why,check in pairs('groups.psv',6):
        members=ids.split()
        req(key not in groups and len(set(members))>1 and set(members)<=r.keys(),(key,set(members)-r.keys()))
        req(kind in ('mechanism','physiology','counterpoint'),key)
        groups[key]=dict(id=key,kind=kind,title=title,members=members,why=why,check=check)
    # Assemble the symptom index only after all independent routes and their boundaries exist.
    experiences=load('experiences.json')
    inventory=defaultdict(list)
    for k,p in r.items():
        for e in p['endpoints']:inventory[e['symptom']].append(k)
    prev={e['symptom'] for e in t['endpoint']}
    for name in sorted(prev):
        experiences[name]={'overlay':[[x['clinical'],x['degree']] for x in t['comparison'] if x['symptom']==name]}
    req(set(experiences)==set(inventory),set(experiences)^set(inventory))
    for name,row in experiences.items():
        if name not in prev:fields(row,'title id plain prompt')
        req(all(c in {x['id'] for x in t['clinical']} and d in ('match','related') for c,d in row['overlay']),name)
        row['paths']=inventory[name]
        row['degree']='match' if any(x[1]=='match' for x in row['overlay']) else 'related' if row['overlay'] else 'none'
    a['experience']=experiences
    a['signal']={}
    for gene,v in {**g,**C}.items():a['signal'].setdefault(v['signal'],[]).append(gene)
    from clinical_review import compile_review
    return compile_review(a)
def render(a,t,stats):
    write('atlas.json',compact(a))
    print('Investigations',len(a['gene']),'Routes',len(a['route']),'Symptoms',len(a['experience']),'Projections',sum(len(x['paths']) for x in a['experience'].values()),Counter(x['degree'] for x in a['experience'].values()))
    docs(a,t)
    from clinical_review import report
    report(a)
    graph={'schema':2,'tables':t,'grades':json.loads(Path('graph.json').read_text())['grades'],'stats':stats,'atlas':a}
    graph['atlasStats']={k:len(d) for k,d in a.items()}
    graph['atlasStats']['projections']=sum(len(x['paths']) for x in a['experience'].values())
    write('graph.json',compact(graph))
    html=Path('template.html').read_text().replace('__DATA__',compact(graph).replace('</','<\\/'))
    write('explorer.html',html.replace('__BROWSE__',Path('browse.html').read_text()))
    sql=Path('rebuild.sql').read_text().rstrip().removesuffix('COMMIT;')
    sql+=Path('atlas.sql').read_text().replace('CREATE VIEW heds_graph.atlas_errors AS',Path('clinical_views.sql').read_text()+'\nCREATE VIEW heds_graph.atlas_errors AS')
    for k,items in a.items():
        for i,x in items.items():
            body=compact(x)
            req('$item$' not in body and "'" not in k,k)
            sql+="\nINSERT INTO heds_graph.research_record VALUES ('%s','%s',$item$%s$item$::jsonb);"%(k,i.replace("'","''"),body)
    write('rebuild.sql',sql+'\nCOMMIT;')
def docs(a,t):
    def save(name,lines):write('reports/'+name+'.md','\n\n'.join(lines))
    def link(x):return '['+x['title'].replace('[','(').replace(']',')')+']('+x['url']+')'
    def cites(g,ids):return ' · '.join(link(g['sources'][k]) for k in ids)
    def pathlink(k):
        r=a['route'][k]
        return '['+r['gene']+' · '+r['title']+']('+(('cascades' if r['gene']=='KLK15' else r['gene'])+'.md#'+k)+')'
    def routegroups(k):return [g['title'] for g in a['group'].values() if k in g['members']]
    warning='Each complete causal explanation remains hypothetical. A local result in a different tissue, genotype or species cannot resolve an earlier missing step.'
    actors={**a['gene'],**a['candidate']}
    rows=['# Genetic evidence register',warning,'The original KLK15 investigation and five first-pass investigations have physiological routes. Nine candidates have evidence records only. Priority 1 means a more direct comparison with existing processes, 2 requires regulatory clarification and 3 requires stronger assignment or tissue evidence. These priorities do not rank medical risk.']
    for k,g in actors.items():
        rows.extend(['## '+k+' · '+g['kind'],'**'+g['label']+'**',g['genetics'],g['limits'],'Shared observation or locus · '+', '.join(a['signal'][g['signal']])])
        if k in a['candidate']:
            study=a['study'][g['study']]
            rows.extend([link(study)+(' · '+link(study['supplement']) if 'supplement' in study else '')+' · '+study['context'],'Priority '+str(g['priority'])+' · '+g['next']])
        else:
            rows.append(cites(g,g['refs']))
            lines=['# '+k+' · '+g['focus'],warning,g['plain'],g['genetics'],g['limits'],rows[-1]]
            for i,r in a['route'].items():
                if r['gene']!=k:continue
                lines+=['<a id="'+i+'"></a>\n\n## '+r['title'],r['system']+' · '+r['tissue'],'**Necessary assumption** — '+r['assumption']]
                if k=='KLK15':lines+=['[Original events and sources](cascades.md#'+i+')']
                else:
                    for j,s in enumerate(r['stages'],1):
                        lines += ['### '+str(j)+' · '+s['title'],s['plain'],s['grade']+' · '+s['detail'],cites(g,s['refs'])]
                lines+=['**Boundary** — '+r['alternative'],'[Seven time questions](time.md#'+i+')']
                if routegroups(i):lines+=['[Compare processes](convergence.md) · '+' / '.join(routegroups(i))]
                if not r['endpoints']:lines+=['No symptom is assigned to this branch.']
                for e in r['endpoints']:
                    lines+=['### Possible experience · '+e['symptom'],'E · '+e['detail']]
                    if 'check' in e:
                        c=e['check']
                        lines+=[e['plain'],'**Clinical assessment** — '+c['test'],c['when'],c['measures'],c['limits'],'['+c['source']+']('+c['url']+')']
            save(k,lines)
    save('candidates',rows)
    rows=['# Timing and counterevidence','E marks a proposed scenario or counterprediction. U marks an unresolved interval or mechanism. Background references describe the physiology. They cannot establish a clinical cycle. No course is attributed to an individual.']
    S={x['id']:x for x in t['source']}
    for k,r in a['route'].items():
        g=a['gene'][r['gene']]
        refs=r['timeRefs']
        rows+=['<a id="'+k+'"></a>\n\n## '+pathlink(k), '\n'.join('- **'+field+'** · '+grade+' · '+text for field,grade,text in zip(TIME,r['timeStatus'],r['time'])), 'Background · '+(' · '.join('['+x+']('+S[x]['url']+')' for x in refs) if r['gene']=='KLK15' else cites(g,refs))]
    save('time',rows)
    rows=['# Shared processes, competing evidence and symptom overlap',warning,'These are comparison links. A reader cannot join them into a new causal path.']
    for group in a['group'].values():
        rows+=['## '+group['title'],group['kind'].capitalize()+' · '+group['why'],group['check'],'\n'.join('- '+pathlink(k) for k in group['members'])]
    rows+=['## Competing genetic explanations']+[' · '.join(v)+' share a signal or family. Count that evidence once.' for v in a['signal'].values() if len(v)>1]
    rows+=['## Symptom overlap without an assigned common process']
    from itertools import combinations
    for name,x in a['experience'].items():
        pairs_=[pathlink(m)+' / '+pathlink(n) for m,n in combinations(x['paths'],2) if not any({m,n}<=set(g['members']) for g in a['group'].values() if g['kind']!='counterpoint')]
        if pairs_:rows+=[name+'\n\n'+'\n'.join('- '+s for s in pairs_)]
    save('convergence',rows)
    rows=['# All projected experiences','Direct match, related language and no match refer only to the [selected hEDS reference set](clinical.md). Each projection is hypothetical.']
    for name,x in sorted(a['experience'].items()):
        rows+=['## '+name,'Combined reference · '+x['review']['degree']+' · [Human studies](human-evidence.md) · Original reference · '+x['degree'],'\n'.join('- '+pathlink(k) for k in x['paths'])]
        for cid,degree in x['overlay']:
            record=next(c for c in t['clinical'] if c['id']==cid)
            rows+=[degree+' · '+record['category']+' · '+record['label']+' · '+record['note']+' '+' '.join(link(S[y]) for y in record['refs'])]
    save('all-symptoms',rows)
