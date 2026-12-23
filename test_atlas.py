"""Offline release regression checks. Change totals when intentionally expanding the graph."""
from collections import Counter
from pathlib import Path
import copy,json,unittest,re
import multi

ROOT=Path(__file__).resolve().parent
graph=json.loads((ROOT/'graph.json').read_text())
atlas=graph['atlas']

class Atlas(unittest.TestCase):
    def test_exports(self):
        self.assertEqual(atlas, multi.build(graph['tables']))
        self.assertEqual(atlas,json.loads((ROOT/'atlas.json').read_text()))
        page=(ROOT/'explorer.html').read_text()
        self.assertIn(multi.compact(graph).replace('</','<\\/'),page)
        self.assertEqual(len(atlas['route']),159)
        self.assertEqual(len(atlas['candidate']),9)
        self.assertEqual(len(atlas['gene']),6)
        self.assertEqual(len(atlas['group']),20)
        self.assertEqual(sum(not p['endpoints'] for p in atlas['route'].values()),68)
        self.assertEqual(Counter(x['degree'] for x in atlas['experience'].values()),{'match':12,'related':15,'none':16})
    def test_inferences(self):
        self.assertEqual(set(atlas['signal']['chr11-linked']),{'SLC39A13','MADD','PSMC3'})
        self.assertFalse(atlas['route']['tnxb-tnxdelay']['endpoints'])
        self.assertEqual(atlas['experience']['Early satiation']['paths'],['tnxb-tnxmeal'])
        self.assertFalse(set(atlas['gene']) & {'SCN5A','SCN9A','GLP1'})
        projections=[]
        for k,p in atlas['route'].items():
            self.assertIn(p['gene'],atlas['gene'])
            self.assertEqual(len(p['time']),7)
            self.assertEqual(len(p['timeStatus']),7)
            self.assertEqual(len(p['stages']),3)
            self.assertEqual(p['status'],'Hypothetical' if p['endpoints'] else 'No symptom assigned')
            for e in p['endpoints']:
                projections.append((e['symptom'],k))
        self.assertEqual(len(projections),96)
        self.assertCountEqual(projections,[(s,k) for s,x in atlas['experience'].items() for k in x['paths']])
    def test_supplement(self):
        for gene in ('ITIH2','ADAM21','CD44'):
            self.assertIn('Segregation remains unresolved',atlas['candidate'][gene]['limits'])
        self.assertIn('rs942298286',atlas['candidate']['SEC23A']['label'])
        self.assertIn('rs559013736',atlas['gene']['KCP']['label'])
        self.assertIn('kcsupp',atlas['gene']['KCP']['refs'])
    def test_human_evidence(self):
        reviews=[x['review'] for x in atlas['experience'].values()]
        self.assertEqual(Counter(x['coverage'] for x in reviews),{'direct':18,'related':22,'gap':3})
        self.assertEqual(Counter(x['degree'] for x in reviews),{'match':19,'related':21,'none':3})
        seen=[q for x in reviews for q in x['observations']]
        self.assertEqual((len(seen),len({q['study'] for q in seen})),(110,31))
        self.assertEqual(sum(len(v['tests']) for v in reviews),96)
        for x in atlas['experience'].values():
            self.assertCountEqual(x['paths'],x['review']['tests'])
            for q in x['review']['tests'].values():
                self.assertTrue(q['checks'])
                for k in q['medications']:self.assertEqual(atlas['study'][k]['category'],'condition')
        self.assertEqual(atlas['experience']['Palpitations']['review']['tests']['pooling']['medications'],['beta'])
        self.assertEqual(atlas['experience']['Palpitations']['review']['tests']['forward']['medications'],[])
        self.assertEqual(atlas['experience']['Early satiation']['review']['coverage'],'related')
    def test_klk(self):
        original=graph['tables']
        self.assertEqual(len(original['path']),120)
        for row in original['path']:
            self.assertEqual(atlas['route'][row['id']]['stages'],[row['l1'],row['l2'],row['id']])
    def test_bad_edits(self):
        from unittest.mock import patch
        original=multi.load
        for name in ['time','stages','citation','check']:
            def bad(file):
                v=original(file)
                if file=='investigations/TNXB.json':
                    r=next(x for x in v['routes'] if x['endpoints'])
                    if name in ('time','stages'):r[name].pop()
                    if name=='citation':r['stages'][0]['refs']=['MISSING']
                    if name=='check':r['endpoints'][0]['check']['limits']=''
                return v
            with patch.object(multi,'load',bad),self.assertRaises(ValueError):multi.build(graph['tables'])
    def test_local_links(self):
        for path in ROOT.rglob('*.md'):
            for link in re.findall(r'\]\(([^\s)]+)\)',path.read_text()):
                if link.startswith(('http','#')):continue
                file,sep,anchor=link.partition('#')
                target=path.parent/file
                self.assertTrue(target.exists(),link)
                if sep:
                    raw=target.read_text()
                    self.assertTrue('id="'+anchor+'"' in raw or '\n## '+anchor+'\n' in raw or '\n## '+anchor.replace('-',' ')+'\n' in raw.lower(),link)
if __name__=='__main__': unittest.main()
