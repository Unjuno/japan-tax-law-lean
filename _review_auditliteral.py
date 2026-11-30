import sys
sys.stdout.reconfigure(encoding='utf-8')
sys.path.insert(0, 'scripts/ci')
import transcription_audit as ta

allchecks = list(ta.checks())
print('TOTAL CHECKS', len(allchecks))
names = [c[0] for c in allchecks]
print('UNIQUE NAMES', len(set(names)) == len(names), 'distinct', len(set(names)), 'total', len(names))

needles = {
 'a99f': '前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。',
 '81b9': '前各項に定めるもののほか、物納財産の収納又は過誤納額の還付に関する手続に関し必要な事項は、政令で定める。',
}
for name, law_id, kind, title, lits in allchecks:
    if 'InheritanceTaxArt42NecessaryMattersDelegation' in name or 'InheritanceTaxArt43CollectionRefundMattersDelegation' in name:
        print('=' * 70)
        print('NAME', repr(name))
        print('law_id', law_id, 'kind', kind, 'title', title)
        for lit in lits:
            print('LITERAL DECODED', lit)
            print('HEX', ' '.join('U+%04X' % ord(c) for c in lit))
            for k, n in needles.items():
                if lit == n:
                    print('EXACT MATCH NEEDLE', k)
