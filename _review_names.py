import sys
from collections import Counter
sys.stdout.reconfigure(encoding='utf-8')
sys.path.insert(0, 'scripts/ci')
import transcription_audit as ta
names = [c[0] for c in ta.checks()]
cnt = Counter(names)
dups = {n: c for n, c in cnt.items() if c > 1}
print('TOTAL duplicated unique names', len(dups), 'extra occurrences', sum(c-1 for c in dups.values()))
for n, c in list(dups.items())[:40]:
    print(c, n)
for target in ('InheritanceTaxArt42NecessaryMattersDelegation', 'InheritanceTaxArt43CollectionRefundMattersDelegation'):
    hits = [n for n in names if target in n]
    print(target, 'count', len(hits), hits)
