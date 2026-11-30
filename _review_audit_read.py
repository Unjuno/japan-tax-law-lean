import sys
sys.stdout.reconfigure(encoding='utf-8')
lines = open('_review_audit.out', encoding='utf-8', errors='replace').read().splitlines()
passes = [l for l in lines if l.startswith('PASS ')]
fails = [l for l in lines if l.startswith('FAIL')]
summary = [l for l in lines if 'transcription audit:' in l]
print('PASS count', len(passes))
print('FAIL count', len(fails))
for l in summary: print('SUMMARY', l)
for l in fails[:20]: print('FAIL', l)
# show the two target checks
for l in lines:
    if 'InheritanceTaxArt42NecessaryMattersDelegation' in l or 'InheritanceTaxArt43CollectionRefundMattersDelegation' in l:
        print('TARGET', l)
