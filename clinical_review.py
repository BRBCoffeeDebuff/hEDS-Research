"""Link human studies and indication-specific treatment data after symptom rollup."""
from collections import Counter
from multi import fields,load,pairs,source,req,write
import copy
TYPES={'exam':'Clinical examination','measure':'Measurable function or sign','proxy':'Indirect evidence','history':'History and symptom pattern'}
WARN='No medication in this review has been shown to correct the complete proposed genetic pathway in hEDS. A response to a drug cannot identify a gene. Treatment decisions require a separate clinical diagnosis and individual safety review.'
def compile_review(a):
    data=load('symptom-studies.json')
    meds=load('medications.json')
    existing=load('klk-assessments.json')
    req(set(data['symptoms'])==set(a['experience']),'missing or extra symptom review')
    for key,study in data['studies'].items():
        req(key not in a['study'],key)
        fields(study,'population limits cohort')
        source(study)
        a['study'][key]=dict(study,category='human')
    evals={}
    for keys,mode,target in pairs('evaluation.psv',3):
        req(mode in TYPES,mode)
        for k in keys.split():
            req(k in a['route'] and k not in evals and a['route'][k]['endpoints'],k)
            evals[k]=dict(kind=TYPES[mode],question=target,medications=[])
    for key,item in meds.items():
        paths=item.pop('paths')
        req(key not in a['study'] and paths and item['sources'],key)
        fields(item,'drug condition gate evidence outcome limit caution')
        for ref in item['sources']:source(ref)
        a['study'][key]=dict(item,category='condition',title=item['drug'],url=item['sources'][0]['url'])
        for p in paths:
            req(p in evals and key not in evals[p]['medications'],p)
            evals[p]['medications'].append(key)
    for name,experience in a['experience'].items():
        v=data['symptoms'][name]
        for t in ['drugContext','exclusion']:
            if t in v:source(v[t])
        if 'drugContext' in v:fields(v['drugContext'],'note')
        seen=set()
        for row in v['observations']:
            fields(row,'measure result scope location study fit')
            req(row['fit'] in ('direct','related') and row['study'] in data['studies'],name)
            pair=(row['study'],row['measure'])
            req(pair not in seen,pair)
            seen.add(pair)
        direct=any(x['fit']=='direct' for x in v['observations'])
        if not direct:fields(v,'gap')
        v['coverage']='direct' if direct else 'related' if seen else 'gap'
        v['tests']={k:copy.deepcopy(evals[k]) for k in experience['paths']}
        if 'pooling' in v['tests']:
            allowed={'Palpitations':['beta'],'Lightheadedness on standing':['mid','beta'],'Near-fainting':['mid']}[name]
            req(set(allowed)<=set(v['tests']['pooling']['medications']),name)
            v['tests']['pooling']['medications']=allowed
        v['degree']='match' if direct or experience['degree']=='match' else 'related' if seen or experience['degree']=='related' else 'none'
        for k,t in v['tests'].items():
            p=a['route'][k]
            if p['gene']=='KLK15': t['checks']=existing[name][k]
            else: t['checks']=[next(ep['check'] for ep in p['endpoints'] if ep['symptom']==name)]
            req(t['checks'],k)
            for c in t['checks']:
                fields(c,'test when measures limits source url')
                source({'title':c['source'],'url':c['url']})
        experience['review']=v
    print('Study coverage',Counter(v['review']['coverage'] for v in a['experience'].values()),'combined reference',Counter(v['review']['degree'] for v in a['experience'].values()))
    return a
def report(a):
    studies=a['study']
    def link(s):return '['+s['title'].replace('[','(').replace(']',')')+']('+s['url']+')'
    intro='Each study describes a particular group. A reported symptom does not establish its frequency in all people with hEDS or the mechanism behind it. A related measure can be informative without measuring the symptom. Overlapping cohorts and repeated questions are never added together.'
    out=['# Human evidence by symptom',intro,'[Clinical assessments and medication evidence](evaluation.md) · [Clinical criteria and reference](clinical.md)']
    rx=['# Clinical assessment by pathway',WARN,'Follow the question to a clinical observation, measurement or indirect finding. Clinical examination and history can both guide care. A normal result only addresses what that assessment could detect at that time. The condition-specific studies below use different populations and endpoints. These are selected examples for clinician discussion, without dosing instructions.']
    for name,e in sorted(a['experience'].items()):
        v=e['review']
        studies_here={x['study'] for x in v['observations']}
        out+=['## '+name,'Study coverage · '+v['coverage']+' · '+str(len(studies_here))+' reports. Combined hEDS comparison · '+v['degree']+'.']
        if v['gap']:out.append(v['gap'])
        if v.get('exclusion'):out.append(link(v['exclusion']))
        for x in v['observations']:
            s=studies[x['study']]
            out+=['### '+x['fit'].capitalize()+' · '+x['measure'],x['result'],x['scope'],s['population']+' '+s['limits'],link(s)+' · '+x['location']+' · '+s['cohort']]
        rx+=['## '+name]
        if v.get('drugContext'):rx+=[v['drugContext']['note']+' '+link(v['drugContext'])]
        for k,t in v['tests'].items():
            p=a['route'][k]
            rx+=['### '+p['gene']+' · '+p['title'],t['kind']+' · '+t['question']]
            for c in t['checks']:
                rx+=['**'+c['test']+'** · '+c['when'],c['measures']+' '+c['limits'],'['+c['source']+']('+c['url']+')']
            if t['medications']:
                rx+=['Only for a separately assessed condition · '+', '.join('['+studies[i]['condition']+'](#drug-'+i+')' for i in t['medications'])]
            else:rx+=['No condition-specific medication example was selected for this route.']
    rx+=['## Condition-specific studies',WARN]
    for k,s in studies.items():
        if s.get('category')!='condition':continue
        rx+=['<a id="drug-'+k+'"></a>\n\n### '+s['condition']+' · '+s['drug'],s['gate'],s['evidence']+' · '+s['outcome'],s['limit'],s['caution'],' · '.join(link(t) for t in s['sources'])]
    write('reports/human-evidence.md','\n\n'.join(out))
    write('reports/evaluation.md','\n\n'.join(rx))
