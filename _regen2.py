import subprocess, sys
R='.'
STEPS=[
 [sys.executable,'scripts/ci/task_queue.py'],
 [sys.executable,'scripts/ci/sweep_gate.py'],
 [sys.executable,'scripts/law_audit/phase_e/cross_law.py'],
 [sys.executable,'scripts/ci/l7_ledger.py','--write'],
 [sys.executable,'scripts/ci/blocked_ledger.py'],
 [sys.executable,'scripts/ci/coverage_ledger.py'],
]
for a in STEPS:
    r=subprocess.run(a,cwd=R,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    out=r.stdout.decode('utf-8','replace').strip().splitlines()
    print('STEP',a[1].split('/')[-1],'rc',r.returncode,(' | '.join(out[-2:])[:200] if out else ''),flush=True)
print('DONE2')
