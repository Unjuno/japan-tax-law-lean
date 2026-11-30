import sys, os
sys.stdout.reconfigure(encoding='utf-8')
lines = open('JapanTaxLaw.lean', encoding='utf-8').read().splitlines()
names = [
 'JapanTaxLaw.InheritanceTaxArt42NecessaryMattersDelegation',
 'JapanTaxLaw.InheritanceTaxArt42NecessaryMattersDelegationSpec',
 'JapanTaxLaw.InheritanceTaxArt42NecessaryMattersDelegationTests',
 'JapanTaxLaw.InheritanceTaxArt43CollectionRefundMattersDelegation',
 'JapanTaxLaw.InheritanceTaxArt43CollectionRefundMattersDelegationSpec',
 'JapanTaxLaw.InheritanceTaxArt43CollectionRefundMattersDelegationTests',
]
for n in names:
    print(n, 'EXACT IMPORT COUNT', sum(1 for l in lines if l.strip() == 'import ' + n))
print('UPPERCASE adversarial docs present:')
for f in os.listdir('docs'):
    if 'ADVERSARIAL_INHERITANCETAXART4' in f:
        print('  ', f)
