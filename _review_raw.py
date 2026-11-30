import json, sys, hashlib

sys.stdout.reconfigure(encoding='utf-8')
path = 'data/raw/325AC0000000073_20260401_506AC0000000008.law.json'
raw = open(path, 'rb').read()
print('RAW SHA256', hashlib.sha256(raw).hexdigest())
print('EXPECTED  ', 'c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7')
data = json.loads(raw.decode('utf-8'))

needles = {
 'a99f': '前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。',
 '81b9': '前各項に定めるもののほか、物納財産の収納又は過誤納額の還付に関する手続に関し必要な事項は、政令で定める。',
}

# count occurrences of needle in raw text
rawtext = raw.decode('utf-8')
for k, n in needles.items():
    print(k, 'raw str count =', rawtext.count(n))

# tag walk: find all paths whose node text == needle
results = {k: [] for k in needles}
def walk(node, path):
    if isinstance(node, dict):
        # record path if any string value matches
        for kk, vv in node.items():
            if isinstance(vv, str):
                for key, n in needles.items():
                    if vv == n:
                        results[key].append(path)
            walk(vv, path)
    elif isinstance(node, list):
        for i, vv in enumerate(node):
            walk(vv, path + '[%d]' % i)
walk(data, '')
for k, paths in results.items():
    print('=' * 60)
    print(k, 'MATCH PATHS count', len(paths))
    for p in paths:
        print('  ', p)
