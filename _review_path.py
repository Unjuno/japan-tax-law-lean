import json, sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
sys.path.insert(0, 'scripts/ci')
import normative_core as core
import task_queue as tq

REPO = Path('.').resolve()
INV = json.loads(Path('data/INVENTORY.json').read_text(encoding='utf-8'))
law = next(l for l in INV['laws'] if l['law_id'] == '325AC0000000073')
snap = law['raw_snapshot']['source_file']
data = json.loads(Path(snap).read_bytes())
lft = data.get('law_full_text', data)

needles = {
 'a99f': '前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。',
 '81b9': '前各項に定めるもののほか、物納財産の収納又は過誤納額の還付に関する手続に関し必要な事項は、政令で定める。',
}
expected = {
 'a99f': 'LawBody[3]/MainProvision/MainProvision[5]/Article:42/Article#42/Paragraph#33/ParagraphSentence/Sentence#1',
 '81b9': 'LawBody[3]/MainProvision/MainProvision[5]/Article:43/Article#43/Paragraph#7/ParagraphSentence/Sentence#1',
}

target_articles = {'a99f': '42', '81b9': '43'}
found = {k: [] for k in needles}
for outer_path, article_node in tq.iter_articles(lft):
    anum = str((article_node.get('attr') or {}).get('Num', ''))
    for key, want in target_articles.items():
        if anum == want:
            hist = str((law.get('current_revision') or {}).get('law_revision_id', ''))
            enf = str((law.get('current_revision') or {}).get('enforcement_date') or (law.get('current_revision') or {}).get('amendment_enforcement_date') or '')
            res = core.decompose_article(article_node, '325AC0000000073', hist, anum, enf, core.build_law_index(INV['laws']), outer_path=outer_path, enforcement_index=core.build_enforcement_index(INV['laws']))
            for u in res['units']:
                if u['text'] == needles[key]:
                    found[key].append((u['source_path'], u['id'], outer_path))

for k in needles:
    print('=' * 70)
    print(k, 'expected', expected[k])
    print('matches', len(found[k]))
    for sp, iid, op in found[k]:
        print('  source_path', sp)
        print('  id', iid)
        print('  outer_path', op)
        print('  MATCH_EXPECTED', sp == expected[k])
