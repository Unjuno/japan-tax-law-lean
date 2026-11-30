import json, os, sys
sys.stdout.reconfigure(encoding='utf-8')

q = json.load(open('build/task_queue.json', encoding='utf-8'))
by_id = {t.get('id',''): t for t in q['tasks']}
U42 = 'NORM|a99f2c8d38b8b341c18a1d33686b6e1a04c1988b50ec61c439f910a9a47cdaf9'
U43 = 'NORM|81b90419fb5bc2d27b48284faa82073c515d3fe4296e9139ddf60042ec673ae7'
needles = {U42: by_id[U42]['text'], U43: by_id[U43]['text']}

files42 = [
 'JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegation.lean',
 'JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegationSpec.lean',
 'JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegationTests.lean',
 'docs/UNIT_InheritanceTaxArt42NecessaryMattersDelegation.md',
 'docs/ADVERSARIAL_InheritanceTaxArt42NecessaryMattersDelegation.md',
]
files43 = [
 'JapanTaxLaw/InheritanceTaxArt43CollectionRefundMattersDelegation.lean',
 'JapanTaxLaw/InheritanceTaxArt43CollectionRefundMattersDelegationSpec.lean',
 'JapanTaxLaw/InheritanceTaxArt43CollectionRefundMattersDelegationTests.lean',
 'docs/UNIT_InheritanceTaxArt43CollectionRefundMattersDelegation.md',
 'docs/ADVERSARIAL_InheritanceTaxArt43CollectionRefundMattersDelegation.md',
]
near = [
 '前各項に定めるもののほか、物糾に関する手続その他物糾に関し必要な事項は、政令で定める。',
 '前各項に定めるもののほか、物納財産の収納又は過誤納額の返付に関する手続に関し必要な事項は、政令で定める。',
]
for uid, files in ((U42, files42), (U43, files43)):
    print('UNIT', uid)
    for f in files:
        exists = os.path.isfile(f)
        txt = open(f, encoding='utf-8').read()
        print('  ', f, 'EXISTS', exists, 'needle', txt.count(needles[uid]), 'DRAFT', 'DRAFT' in txt, 'near-miss', any(v in txt for v in near))
print('ALL UNIT ARTIFACTS EXIST', all(os.path.isfile(f) for f in files42 + files43))
