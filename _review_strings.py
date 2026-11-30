import sys
sys.stdout.reconfigure(encoding='utf-8')

needles = {
 'a99f': '前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。',
 '81b9': '前各項に定めるもののほか、物納財産の収納又は過誤納額の還付に関する手続に関し必要な事項は、政令で定める。',
}
files = [
 'JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegation.lean',
 'JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegationSpec.lean',
 'JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegationTests.lean',
 'docs/UNIT_InheritanceTaxArt42NecessaryMattersDelegation.md',
 'docs/ADVERSARIAL_InheritanceTaxArt42NecessaryMattersDelegation.md',
 'JapanTaxLaw/InheritanceTaxArt43CollectionRefundMattersDelegation.lean',
 'JapanTaxLaw/InheritanceTaxArt43CollectionRefundMattersDelegationSpec.lean',
 'JapanTaxLaw/InheritanceTaxArt43CollectionRefundMattersDelegationTests.lean',
 'docs/UNIT_InheritanceTaxArt43CollectionRefundMattersDelegation.md',
 'docs/ADVERSARIAL_InheritanceTaxArt43CollectionRefundMattersDelegation.md',
]
# near-miss variants
variants = {
 'MIS_糾_42': '前各項に定めるもののほか、物糾に関する手続その他物糾に関し必要な事項は、政令で定める。',
 'MIS_返_43': '前各項に定めるもののほか、物納財産の収納又は過誤納額の返付に関する手続に関し必要な事項は、政令で定める。',
}
for f in files:
    txt = open(f, encoding='utf-8').read()
    print(f)
    for k, n in needles.items():
        if n in txt:
            idx = txt.index(n)
            print('  ', k, 'FOUND count', txt.count(n), 'at char', idx)
    # show any lines containing 物 or 過誤 or 政令 for manual codepoint review
    for ln, line in enumerate(txt.splitlines(), 1):
        if ('物' in line or '過誤' in line or '返付' in line or '還付' in line) and '「' in line:
            print('    L%d %s' % (ln, line.strip()))
    for vname, v in variants.items():
        if v in txt:
            print('  !! NEAR-MISS', vname, 'present')
