import json, sys

sys.stdout.reconfigure(encoding='utf-8')
path = 'data/raw/325AC0000000073_20260401_506AC0000000008.law.json'
data = json.load(open(path, encoding='utf-8'))
lft = data['law_full_text']
print('law_full_text type', type(lft))
if isinstance(lft, dict):
    print('keys', list(lft.keys()))
    for k, v in lft.items():
        print(k, type(v), (len(v) if hasattr(v,'__len__') else ''))

needles = {
 'a99f': '前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。',
 '81b9': '前各項に定めるもののほか、物納財産の収納又は過誤納額の還付に関する手続に関し必要な事項は、政令で定める。',
}

def find_exact(node, needle, path=''):
    hits = []
    if isinstance(node, dict):
        for k, v in node.items():
            np = path + '/' + str(k)
            if isinstance(v, str) and v == needle:
                hits.append((np, v))
            hits += find_exact(v, needle, np)
    elif isinstance(node, list):
        for i, v in enumerate(node):
            hits += find_exact(v, needle, path + '/' + str(i))
    return hits

for key, n in needles.items():
    print('=' * 70)
    print(key)
    for p, v in find_exact(lft, n):
        print('  PATH', p)
