import json, sys
sys.stdout.reconfigure(encoding='utf-8')
q = json.load(open('build/task_queue.json', encoding='utf-8'))
for it in q['tasks']:
    if it.get('id') in ('NORM|a99f2c8d38b8b341c18a1d33686b6e1a04c1988b50ec61c439f910a9a47cdaf9','NORM|81b90419fb5bc2d27b48284faa82073c515d3fe4296e9139ddf60042ec673ae7'):
        print('=' * 70)
        for k in ('id','status','status_errors','legal_review','completion_claim','evidence','blockers','artifacts','kind','unhandled_conditions','dependencies','scope'):
            print(k, '=', json.dumps(it.get(k), ensure_ascii=False, default=str))
