import json, sys
sys.stdout.reconfigure(encoding='utf-8')
inv = json.loads(open('data/INVENTORY.json', encoding='utf-8').read())
law = next(l for l in inv['laws'] if l['law_id'] == '325AC0000000073')
for k in ('law_id','official_title','law_title','law_type','law_kind','current_revision','raw_snapshot','inventory_snapshot_date','laws_total'):
    print(k, '=', json.dumps(law.get(k), ensure_ascii=False) if k != 'laws_total' else inv.get(k))
