import json, subprocess
d = json.loads(subprocess.check_output(["gh","api","repos/Unjuno/japan-tax-law-lean/pulls/1064"], text=True, encoding="utf-8"))
print("PR1064", d["state"], "merged", d["merged"], "mergeable", d.get("mergeable"), d.get("mergeable_state"))
c = json.loads(subprocess.check_output(["gh","api","repos/Unjuno/japan-tax-law-lean/commits/%s/check-runs"%d["head"]["sha"]], text=True, encoding="utf-8"))
for r in c.get("check_runs", []):
    print("  ", r["name"], r["status"], r.get("conclusion"))
