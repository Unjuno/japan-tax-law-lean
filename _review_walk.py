import json, sys

sys.stdout.reconfigure(encoding='utf-8')
path = 'data/raw/325AC0000000073_20260401_506AC0000000008.law.json'
data = json.load(open(path, encoding='utf-8'))
print('TOP keys', list(data.keys()) if isinstance(data, dict) else type(data))

needles = {
 'a99f': '前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。',
 '81b9': '前各項に定めるもののほか、物納財産の収納又は過誤納額の還付に関する手続に関し必要な事項は、政令で定める。',
}

# Try the 'law' style navigation used by audit script
def find_containing(node, needle, path=''):
    hits = []
    if isinstance(node, dict):
        for k, v in node.items():
            np = path + '/' + str(k)
            if isinstance(v, str) and needle in v:
                hits.append((np, v))
            hits += find_containing(v, needle, np)
    elif isinstance(node, list):
        for i, v in enumerate(node):
            hits += find_containing(v, needle, path + '/' + str(i))
    return hits

for key, n in needles.items():
    print('=' * 70)
    print(key)
    for p, v in find_containing(data, n):
        print('  PATH', p)
        print('  VAL ', repr(v))

# explore LawBody[3]
try:
    lb = data['LawBody']
    print('LawBody type', type(lb), 'len', len(lb) if hasattr(lb,'__len__') else '')
except Exception as e:
    print('no LawBody', e)
