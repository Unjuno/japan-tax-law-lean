import json, sys, hashlib

sys.stdout.reconfigure(encoding='utf-8')
q = json.load(open('build/task_queue.json', encoding='utf-8'))
print("TOP TYPE", type(q))
if isinstance(q, dict):
    print("KEYS", list(q.keys()))
    items = q.get('items') or q.get('tasks') or q.get('queue') or []
else:
    items = q
print("N ITEMS", len(items))

targets = {
    "a99f2c8d38b8b341c18a1d33686b6e1a04c1988b50ec61c439f910a9a47cdaf9",
    "81b90419fb5bc2d27b48284faa82073c515d3fe4296e9139ddf60042ec673ae7",
}
for it in items:
    iid = it.get('id') or ''
    if any(iid.endswith(t) or iid == ('NORM|' + t) for t in targets):
        print("=" * 80)
        print("ID", iid)
        for key in ('text','norm_fragment','source_path','source_file','source_sha256','law_id','kind','kinds','unhandled_conditions','dependencies','article','paragraph','scope','legal_review'):
            v = it.get(key)
            print(key, "=", repr(v))
        txt = it.get('text','')
        print("TEXT CODEPOINTS:")
        print(" ".join("U+%04X:%s" % (ord(c), c) for c in txt))
