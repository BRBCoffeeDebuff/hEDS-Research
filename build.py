"""Run with Python 3.10+. No third-party dependencies."""
from pathlib import Path
from collections import Counter,defaultdict
import json,os
os.chdir(Path(__file__).resolve().parent)
def read(k):
    return [line.split('|') for line in Path('data/'+k+'.psv').read_text().splitlines() if line]
def write(file,s):
    Path(file).write_text(s.rstrip()+'\n')
def js(o):
    return json.dumps(o,ensure_ascii=False,separators=(',',':'))
T=defaultdict(list)
def add(table,fields,*values):
    assert len(fields.split())==len(values)
    r=dict(zip(fields.split(),values))
    T[table].append(r)
    return r
def keyed(name):
    d={r['id']:r for r in T[name]}
    assert len(d)==len(T[name]),name
    return d
for row in read('sources'):
    add('source','id url title',*row)
S=keyed('source')
def refs(r):
    assert r and set(r.split())<=S.keys(),r
    return r.split()
def anchor(i,g,l,c,o,b,r,k,d):
    add('anchor','id grade label setting observation limits refs kind details',i,g,l,c,o,b,refs(r),k,d)
for i,g,l,c,o,b,r in read('anchors'):
    anchor(i,g,l,c,o,b,r,{'A':'family observation','B':'mouse observation','D':'context'}[g],{})
assert len(read('screen'))==23 and len(read('serum'))==11
for i,score,n,m,note in read('screen'):
    anchor(i,'D',i+' • interaction screen','Processed human KLK15 bait × human dermal fibroblast cDNA, Fig 3A',
           f'Screen score {score}, {n} clones ({m} unique). '+note,
           'No G226D comparison. A yeast hit alone cannot establish native contact, cleavage or a physiological change.',
           'J','interaction',dict(score=score,clones=int(n),unique=int(m)))
for i,fold,p in read('serum'):
    obs='Undetected in mutants with a control signal' if i=='IL-2' else f'Mutant/control mean pixel intensity ≈ {fold}'
    anchor(i,'B',i+' • serum','Mouse serum, Fig S8, nine mutant vs seven control',f'{obs}, nominal p={p}.',
        'Exploratory panel of 111 analytes. No multiplicity-adjusted support established. Signal does not measure active ligand in tissue or distinguish production, uptake and clearance.',
        'J S','serum',dict(fold=fold,nominal_p=p))
A=keyed('anchor')
B={}
events=defaultdict(list)
def topic(i,parent,l,r,steps):
    layer=B[parent]['layer']+1 if parent in B else 1
    assert (layer>1 or parent in A) and 1<=layer<=3 and i not in B and i not in A,i
    B[i]=add('topic','id parent layer label refs',i,parent,layer,l,refs(r))
    for n,x in enumerate(steps.split('>'),1):
        assert x[0] in 'ABCDEU' and x[1]==' ',(i,x)
        events[i].append(add('event','id topic seq grade claim',f'{i}.{n}',i,n,x[0],x[2:]))
    assert len(events[i])>=2
for row in read('topics'):
    topic(*row)
for i,parent,system,tissue,label,gate,steps,r,alt,nxt,sym in read('paths'):
    topic(i,parent,label,r,'E '+gate+'>'+steps)
    first=B[parent]['parent']
    a=B[first]['parent']
    assert a in A and B[i]['layer']==3
    add('path','id anchor l1 l2 system tissue assumption alternative next_question status',
        i,a,first,parent,system,tissue,gate,alt,nxt,'Hypothetical')
    if sym!='-':
        for s in sym.split('/'):
            sign,why=s.split('~')
            add('endpoint','path symptom mechanism',i,sign,why)
P=keyed('path')
assert set(B)=={p[k] for p in P.values() for k in ('id','l1','l2')}
assert len(keyed('event'))==sum(map(len,events.values()))
stops=A.keys()-{p['anchor'] for p in P.values()}
assert stops==set('family expression REV3L CYC1 GTPBP6 PRRC2C SEC23IP SEC24D SP100 UBR2'.split()),stops
for k,a,b,g,claim,r in read('links'):
    assert a in P and b in P
    add('crosslink','kind src dst grade claim refs',k,a,b,g,claim,refs(r))
# Finish all biological layers before reading the clinical comparison.
outcomes=defaultdict(dict)
symptoms=defaultdict(list)
matches=defaultdict(list)
for e in T['endpoint']:
    symptoms[e['symptom']].append(e['path'])
    outcomes[e['path']][e['symptom']]=e['mechanism']
assert all(len(b)==len(set(b)) for b in symptoms.values())
for n,(c,l,r,note,bindings) in enumerate(read('clinical'),1):
    cid=f'h{n:02}'
    record=add('clinical','id category label refs note',cid,c,l,refs(r),note)
    if bindings!='-':
        for pair in bindings.split('/'):
            degree,names=pair.split('=')
            for s in names.split(','):
                assert s in symptoms and degree in ('match','related'),s
                add('comparison','clinical symptom degree',cid,s,degree)
                matches[s].append((degree,record))
def degree(s):
    return 'Match' if any(d=='match' for d,c in matches[s]) else 'Related' if matches[s] else 'Unmatched'
grades={'A':'Human family observation','B':'Corresponding mouse allele','C':'General physiology','D':'Other model or context','E':'Untested bridge or projection','U':'Unresolved'}
systems=sorted(set(p['system'] for p in P.values()))
stats={k:len(v) for k,v in T.items()}
stats.update(systems=len(systems),symptoms=len(symptoms),layers=dict(Counter(t['layer'] for t in B.values())),overlap=dict(Counter(degree(s) for s in symptoms)),stops=len(stops))
stats['nodes']=1+len(A)+stats['event']+len(symptoms)
stats['edges']=len(A)+stats['event']+stats['endpoint']+stats['crosslink']
print(js(stats))
payload=js(dict(tables=T,grades=grades,stats=stats))
write('graph.json',payload)
sql=['BEGIN;',Path('schema.sql').read_text().strip()]
for name,rows in T.items():
    for i in range(0,len(rows),100):
        body=js(rows[i:i+100])
        assert '$payload$' not in body
        sql.append(f'INSERT INTO {name} SELECT * FROM jsonb_populate_recordset(NULL::{name},$payload$'+body+'$payload$::jsonb);')
sql.append('COMMIT;')
write('rebuild.sql','\n'.join(sql))
if Path('template.html').exists():
    write('explorer.html',Path('template.html').read_text().replace('__DATA__',payload.replace('</','<\\/')))
def cite(ids):
    return ' '.join('[{}]({})'.format(k,S[k]['url']) for k in ids)
def rep(file,lines):
    Path('reports').mkdir(exist_ok=True)
    write('reports/'+file+'.md','\n\n'.join(lines))
def table(header,rows):
    return '\n'.join([' | '.join(header),' | '.join(['---']*len(header))]+[' | '.join(str(x).replace('|','/').replace('\n',' ') for x in row) for row in rows])
def link(i):
    return '[{}](cascades.md#{})'.format(B[i]['label'],i)
def steps(i):
    return '\n'.join(f"{e['seq']}. **{e['grade']}** · {e['claim']}" for e in events[i])+'\n\nLocal sources · '+cite(B[i]['refs'])
def anchor_text(a):
    return f"**{a['grade']} · {a['label']}** — {a['setting']}. {a['observation']}\n\n{a['limits']} "+cite(a['refs'])
def signs(i):
    return '\n'.join('- **E · '+s+'** — '+why for s,why in outcomes[i].items()) or 'No specific human symptom assigned.'
def context(p):
    return f"**{p['system']}** · {p['tissue']}\n\n**Assumption** — {p['assumption']}"
warning='Every full route is hypothetical. Grades apply to individual statements in their original setting. An E or U cannot be upgraded by later evidence. See [methods](../METHODS.md).'
rep('evidence',['# Starting evidence',warning]+['## '+a['id']+'\n\n'+anchor_text(a)+'\n\n'+('Context or stop. See [gaps](gaps.md).' if a['id'] in stops else 'Continues to '+', '.join(t['label'] for t in B.values() if t['parent']==a['id'])+'.') for a in A.values()])
for n in (1,2,3):
    lines=[f'# Layer {n} · '+['','Molecular and tissue roles','Downstream activities','Physiological consequences'][n],warning]
    for i,t in B.items():
        if t['layer']!=n:continue
        a=t['parent']
        lines += [f"## {t['label']} · {i}",anchor_text(A[a]) if n==1 else 'From **'+B[a]['label']+'**']
        if n==3:lines+=[context(P[i])]
        lines+=[steps(i)]
        if n<3:lines+=['Continues to '+', '.join(j['label'] for j in B.values() if j['parent']==i)+'.']
        else:lines += [P[i]['alternative'],signs(i),link(i)]
    rep('layer-'+str(n),lines)
lines=['# Complete routes from KLK15 p.Gly226Asp',warning,'[Browse by system](systems.md) · [Work backwards from symptoms](symptoms.md)']
for i,p in P.items():
    lines+=[f"## {i}",'### '+B[i]['label']+' · Hypothetical',context(p),anchor_text(A[p['anchor']])]
    for j in (p['l1'],p['l2'],i):
        lines+=['#### '+str(B[j]['layer'])+' · '+B[j]['label'],steps(j)]
    lines+=['**Alternative or constraint** — '+p['alternative'],signs(i),'**Next question** — '+p['next_question']]
rep('cascades',lines)
rep('systems',['# Systems and tissues',warning]+['## '+s+'\n\n'+table(['Tissue','Route','Possible experiences'],[(p['tissue'],link(i),', '.join(outcomes[i]) or '—') for i,p in P.items() if p['system']==s]) for s in systems])
rep('symptoms',['# Experiences and visible signs',warning,'Each experience is indexed once. Distinct routes may share a molecular assumption, a study or a downstream event. Counts are bookkeeping only.',
table(['Experience','Routes','Starting contexts','Clinical overlap'],[(s,len(b),len(set(P[i]['anchor'] for i in b)),degree(s)) for s,b in sorted(symptoms.items())])]+
['## '+s+'\n\n'+table(['Route','Trigger or required assumption','Possible explanation','Constraint'],[(link(i),P[i]['assumption'],outcomes[i][s],P[i]['alternative']) for i in b])+'\n\n'+('\n\n'.join(f"{d.title()} · {c['category']} · **{c['label']}**. {c['note']} "+cite(c['refs']) for d,c in matches[s]) or 'Unmatched in this reference set.') for s,b in sorted(symptoms.items())])
rep('clinical',['# hEDS reference overlay','The 2017 adult framework applies all three criteria. Criterion 2 requires two of A, B and C. Feature A requires five of twelve findings. This index cannot be used for diagnosis. '+cite(['GR','DATE']),
'Clinical reports were added after the physiological routes. CO uses only the hEDS group of 423 clinic attendees, with repeated questionnaire items counted once. Counts do not estimate population prevalence. AU is a selected autonomic referral cohort. A dash means no matching proposed symptom, including for objective findings.',
'**Match** means equivalent symptom language. **Related** retains important differences in context, timing or specificity. Neither validates a mechanism. Conditions are separate diagnoses and criteria may require examination.']+
['## '+c+'\n\n'+table(['Clinical reference','Scope','Experience and overlap','Source'],[(r['label'],r['note'],', '.join(x['symptom']+' ('+x['degree']+')' for x in T['comparison'] if x['clinical']==r['id']) or '—',cite(r['refs'])) for r in T['clinical'] if r['category']==c]) for c in ('Criterion','Reported','Associated','Finding')]+['## No counterpart in this reference set',', '.join(s for s in sorted(symptoms) if not matches[s])])
rep('connections',['# Feedback, convergence and competing directions',warning,'These links compare routes. They cannot be traversed as additional proven causes. A feedback link to the same route closes a loop within its events.']+['## '+k+'\n\n'+table(['From','To','Local evidence and interpretation','Source'],[(link(x['src']),link(x['dst']),x['grade']+' · '+x['claim'],cite(x['refs'])) for x in T['crosslink'] if x['kind']==k]) for k in ('Feedback','Convergence','Counterpoint')])
rep('gaps',['# Evidence gaps and layer four queue',warning,'## Context and blocked transfers',table(['Item','Boundary'],[(i,A[i]['observation']+' '+A[i]['limits']) for i in sorted(stops)]),'The pro-KLK4 and pro-KLK6 fusion substrates lacked measurable hydrolysis by KLK15 in Table 1. No downstream route was drawn from these results. '+cite(['p2838389']),'## Open questions by route',table(['Route','What could change the interpretation','Next evidence needed'],[(link(i),p['alternative'],p['next_question']) for i,p in P.items()])])
rep('sources',['# Source register','Numbers indicate PubMed records. A lowercase p before digits identifies PubMed Central full text. Descriptions may abbreviate titles. See the local source keys at each step.',table(['Key','Study or source'],[(k,'['+v['title'].replace('[','(').replace(']',')')+']('+v['url']+')') for k,v in S.items()])])

# The legacy tables are still the canonical KLK15 study. Add independent investigations.
import multi
multi.render(multi.build(T),T,stats)
